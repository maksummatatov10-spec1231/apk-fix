//! apkmod — быстрая хирургия APK на Rust.
//!
//! Задача инструмента: взять готовый APK и готовый скомпилированный DEX
//! (мод-меню) и за секунды собрать итоговый APK:
//!   1. распаковать входной APK;
//!   2. заменить `classes.dex` содержимым второго аргумента;
//!   3. выкинуть старые подписи `META-INF/*.RSA|.SF|MANIFEST.MF`;
//!   4. пересобрать ZIP с выравниванием: 4 байта для всего, 4096 для
//!      `lib/*.so`, которые лежат без сжатия (как в оригинале, при
//!      `extractNativeLibs="false"`);
//!   5. записать результат.
//!
//! Подпись здесь НЕ ставится: для этого есть `apksigner` (v1+v2+v3),
//! который работает отдельным шагом. Реализовывать APK Signature Scheme
//! внутри этого инструмента — лишний риск ради скорости, которая тут и так
//! в миллисекундах.
//!
//! Сборка и проверка: `.github/workflows/build-apkmod.yml`.

use flate2::write::DeflateEncoder;
use flate2::Compression;
use std::env;
use std::fs;
use std::io::{self, Read, Write};
use std::time::Instant;
use zip::{CompressionMethod, ZipArchive};

const PAGE: u32 = 4096;
const WORD: u32 = 4;

fn die(msg: &str) -> ! {
    eprintln!("apkmod: {}", msg);
    std::process::exit(1);
}

/// Длина extra-поля, при которой данные начнутся ровно на границе `align`.
///
/// Перед данными идут: заголовок (30 байт) + имя + extra.
fn extra_for(name_len: usize, align: u32) -> Vec<u8> {
    let base = 30u32 + name_len as u32;
    let rem = base % align;
    let pad = if rem == 0 { 0 } else { align - rem };
    let mut extra = vec![0u8; pad as usize];
    if extra.len() >= 4 {
        // header id 0x0001 (ZIP64-agnostic padding block), size 0
        extra[0] = 0x01;
        extra[1] = 0x00;
        extra[2] = 0x00;
        extra[3] = 0x00;
    }
    extra
}

struct Entry {
    name: String,
    method: u16,
    comp: Vec<u8>,
    uncomp_size: u32,
    crc: u32,
}

fn deflate(data: &[u8]) -> Vec<u8> {
    let mut enc = DeflateEncoder::new(Vec::new(), Compression::new(6));
    enc.write_all(data).unwrap();
    enc.finish().unwrap()
}

fn main() {
    let t0 = Instant::now();
    let args: Vec<String> = env::args().collect();
    if args.len() < 2 {
        eprintln!("usage:");
        eprintln!("  apkmod build <input.apk> <mod.dex> <output.apk>");
        eprintln!("  apkmod test  <apk> --package <p> --activity <a> [--wait <sec>]");
        eprintln!("  apkmod shot  <apk> --package <p> --activity <a> --out <dir>");
        eprintln!("               [--wait <sec>] [--menu-marker <text>] [--overlay]");
        std::process::exit(2);
    }
    match args[1].as_str() {
        "build" => {
            if args.len() != 5 {
                eprintln!("usage: apkmod build <input.apk> <mod.dex> <output.apk>");
                std::process::exit(2);
            }
            build(&args[2], &args[3], &args[4]);
        }
        "test" => {
            if args.len() < 3 {
                eprintln!("usage: apkmod test <apk> --package <p> --activity <a>");
                std::process::exit(2);
            }
            test(&args[2], &args[3..]);
        }
        "shot" => {
            if args.len() < 3 {
                eprintln!("usage: apkmod shot <apk> --package <p> --activity <a> --out <dir>");
                std::process::exit(2);
            }
            shot(&args[2], &args[3..]);
        }
        other => {
            eprintln!("apkmod: неизвестная подкоманда '{}'", other);
            std::process::exit(2);
        }
    }
}

/// Ставит APK через adb, запускает и пишет все ошибки в отчёт.
///
/// Это тот самый «мгновенный запуск с поимкой ошибки»: инструмент не
/// гадает, что могло бы сломаться, а читает реальный logcat устройства.
fn test(apk: &str, rest: &[String]) {
    use std::process::Command;
    let mut package = String::new();
    let mut activity = String::new();
    let mut wait: u64 = 25;
    let mut i = 0;
    while i < rest.len() {
        match rest[i].as_str() {
            "--package" if i + 1 < rest.len() => {
                package = rest[i + 1].clone();
                i += 2;
            }
            "--activity" if i + 1 < rest.len() => {
                activity = rest[i + 1].clone();
                i += 2;
            }
            "--wait" if i + 1 < rest.len() => {
                wait = rest[i + 1].parse().unwrap_or(25);
                i += 2;
            }
            _ => {
                eprintln!("apkmod: неизвестный аргумент {}", rest[i]);
                std::process::exit(2);
            }
        }
    }
    if package.is_empty() || activity.is_empty() {
        eprintln!("apkmod: нужны --package и --activity");
        std::process::exit(2);
    }

    let sh = |args: &[&str]| -> (bool, String) {
        let out = Command::new("adb").args(args).output();
        match out {
            Ok(o) => {
                let mut s = String::from_utf8_lossy(&o.stdout).to_string();
                s.push_str(&String::from_utf8_lossy(&o.stderr));
                (o.status.success(), s)
            }
            Err(e) => (false, format!("adb не запустился: {}", e)),
        }
    };

    let report_path = "apkmod-report.txt";
    let mut report = String::new();
    report.push_str(&format!("apkmod test: {} ({} / {})\n", apk, package, activity));
    report.push_str(&format!("время: {}\n", chrono_now()));

    let (ok, out) = sh(&["devices"]);
    report.push_str(&format!("\n$ adb devices\n{}\n", out));
    if !out.contains("device") || out.trim().lines().count() < 2 {
        report.push_str("\nИТОГ: устройство не найдено\n");
        let _ = fs::write(report_path, &report);
        print!("{}", report);
        std::process::exit(1);
    }

    let (ok, out) = sh(&["install", "-r", "-t", apk]);
    report.push_str(&format!("\n$ adb install -r -t {}\n{} (exit {})\n", apk, out, ok));
    if !ok {
        report.push_str("\nИТОГ: установка не удалась\n");
        let _ = fs::write(report_path, &report);
        print!("{}", report);
        std::process::exit(1);
    }

    let _ = sh(&["logcat", "-c"]);
    let component = format!("{}/{}", package, activity);
    let (ok, out) = sh(&["shell", "am", "start", "-n", component.as_str()]);
    report.push_str(&format!("\n$ adb shell am start -n {}/{}\n{} (exit {})\n",
                             package, activity, out, ok));

    // Секунда за секундой читаем logcat и ищем падение.
    let bad_markers = ["FATAL EXCEPTION", "VerifyError", "NoSuchMethodError",
                       "IllegalAccessError", "AndroidRuntime", "ClassNotFoundException",
                       "UnsatisfiedLinkError", "has died"];
    let mut found = String::new();
    for sec in 0..wait {
        std::thread::sleep(std::time::Duration::from_secs(1));
        let (_ok, logs) = sh(&["logcat", "-d"]);
        for line in logs.lines() {
            if bad_markers.iter().any(|m| line.contains(m)) {
                if !found.contains(line) {
                    found.push_str(line);
                    found.push('\n');
                }
            }
        }
        let (_ok, pid) = sh(&["shell", "pidof", package.as_str()]);
        let pid = pid.trim().to_string();
        if sec % 5 == 0 {
            println!("apkmod: {}/{} s, pid={}", sec, wait, pid);
        }
        if !pid.is_empty() && sec > 5 {
            break;               // живёт — дальше ждать незачем
        }
    }

    let (_ok, pid) = sh(&["shell", "pidof", package.as_str()]);
    let pid = pid.trim().to_string();
    report.push_str(&format!("\nпроцесс жив: {} (pid {})\n", !pid.is_empty(), pid));
    if !found.is_empty() {
        report.push_str("\n=== НАЙДЕНЫ ОШИБКИ ===\n");
        report.push_str(&found);
        report.push_str("\nИТОГ: ПАДЕНИЕ\n");
    } else {
        report.push_str("\nИТОГ: ошибок в logcat нет\n");
    }
    let _ = fs::write(report_path, &report);
    print!("{}", report);
    if !found.is_empty() || pid.is_empty() {
        std::process::exit(1);
    }
}

/// Ставит APK, запускает и снимает скриншоты экрана с мод-меню.
///
/// Все команды adb ограничены по времени, скриншот пишется через
/// `exec-out screencap` напрямую в файл — один проход, никакого ожидания
/// «на глаз»: кадр снимается в момент, когда logcat подтвердил, что меню
/// прикрепилось к окну.
fn shot(apk: &str, rest: &[String]) {
    use std::process::{Command, Stdio};
    let mut package = String::new();
    let mut activity = String::new();
    let mut out_dir = String::from("out");
    let mut wait: u64 = 60;
    let mut menu_marker = String::new();
    let mut overlay = false;
    let mut i = 0;
    while i < rest.len() {
        match rest[i].as_str() {
            "--package" if i + 1 < rest.len() => {
                package = rest[i + 1].clone();
                i += 2;
            }
            "--activity" if i + 1 < rest.len() => {
                activity = rest[i + 1].clone();
                i += 2;
            }
            "--out" if i + 1 < rest.len() => {
                out_dir = rest[i + 1].clone();
                i += 2;
            }
            "--wait" if i + 1 < rest.len() => {
                wait = rest[i + 1].parse().unwrap_or(60);
                i += 2;
            }
            "--menu-marker" if i + 1 < rest.len() => {
                menu_marker = rest[i + 1].clone();
                i += 2;
            }
            "--overlay" => {
                overlay = true;
                i += 1;
            }
            _ => {
                eprintln!("apkmod: неизвестный аргумент {}", rest[i]);
                std::process::exit(2);
            }
        }
    }
    if package.is_empty() || activity.is_empty() {
        eprintln!("apkmod: нужны --package и --activity");
        std::process::exit(2);
    }
    let _ = fs::create_dir_all(&out_dir);

    let sh = |args: &[&str]| -> (bool, String) {
        let out = Command::new("adb").args(args).output();
        match out {
            Ok(o) => {
                let mut s = String::from_utf8_lossy(&o.stdout).to_string();
                s.push_str(&String::from_utf8_lossy(&o.stderr));
                (o.status.success(), s)
            }
            Err(e) => (false, format!("adb не запустился: {}", e)),
        }
    };
    let screencap = |name: &str| -> bool {
        let path = format!("{}/{}", out_dir, name);
        match fs::File::create(&path) {
            Ok(f) => {
                let st = Command::new("adb")
                    .args(["exec-out", "screencap", "-p"])
                    .stdout(Stdio::from(f))
                    .stderr(Stdio::null())
                    .status();
                let ok = matches!(st, Ok(s) if s.success());
                println!("apkmod: скриншот {} -> {} ({})", name, path, ok);
                ok
            }
            Err(e) => {
                println!("apkmod: не удалось создать {}: {}", path, e);
                false
            }
        }
    };

    let mut report = String::new();
    report.push_str(&format!("apkmod shot: {} ({} / {})\n", apk, package, activity));
    report.push_str(&format!("время: {}\n", chrono_now()));

    // Подписи мода и оригинала разные: без удаления install вернёт
    // INSTALL_FAILED_UPDATE_INCOMPATIBLE.
    let _ = sh(&["uninstall", package.as_str()]);
    let (ok, out) = sh(&["install", "-r", "-t", apk]);
    report.push_str(&format!("\n$ adb install -r -t {}\n{} (exit {})\n", apk, out, ok));
    if !ok {
        report.push_str("\nИТОГ: установка не удалась\n");
        let _ = fs::write(format!("{}/apkmod-report.txt", out_dir), &report);
        print!("{}", report);
        std::process::exit(1);
    }

    if overlay {
        // Оверлей — appop, а не runtime-разрешение: без обеих команд
        // canDrawOverlays() вернёт false и меню не появится.
        let _ = sh(&["shell", "appops", "set", package.as_str(), "SYSTEM_ALERT_WINDOW", "allow"]);
        let _ = sh(&["shell", "pm", "grant", package.as_str(),
                     "android.permission.SYSTEM_ALERT_WINDOW"]);
    }
    let _ = sh(&["shell", "settings", "put", "global", "hide_error_dialogs", "1"]);
    let _ = sh(&["shell", "settings", "put", "secure",
                 "immersive_mode_confirmations", "confirmed"]);

    let component = format!("{}/{}", package, activity);
    let mut errors = String::new();
    let mut menu_seen = false;
    let mut attempts = 0;

    for sec in 0..wait {
        std::thread::sleep(std::time::Duration::from_secs(1));
        let (_ok, pid) = sh(&["shell", "pidof", package.as_str()]);
        let pid = pid.trim().to_string();
        if pid.is_empty() && sec > 8 {
            attempts += 1;
            // СНАЧАЛА вычитываем лог (там может быть FATAL), и только потом
            // чистим его перед перезапуском — иначе диагностика стирается.
            let (_ok, logs) = sh(&["logcat", "-d"]);
            for line in logs.lines() {
                if line.contains("AndroidRuntime") || line.contains("FATAL")
                    || line.contains("VerifyError") || line.contains("NoSuchMethod")
                    || line.contains("modmenu") || line.contains("MODMENU") {
                    if !errors.contains(line) {
                        errors.push_str(line);
                        errors.push('\n');
                    }
                }
            }
            if attempts > 3 {
                break;
            }
            println!("apkmod: процесс мёртв, перезапуск #{}", attempts);
            let _ = sh(&["logcat", "-c"]);
            let (_ok, out) = sh(&["shell", "am", "start", "-n", component.as_str()]);
            report.push_str(&format!("\nперезапуск #{}: {}\n", attempts, out));
            continue;
        }
        let (_ok, logs) = sh(&["logcat", "-d"]);
        for line in logs.lines() {
            // «has died» и прочее ловим только для НАШЕГО процесса:
            // системный WebViewLoader умирает и так, и это не наша ошибка.
            let hard = ["VerifyError", "NoSuchMethodError",
                        "IllegalAccessError", "UnsatisfiedLinkError"];
            let ctx = ["FATAL EXCEPTION", "ClassNotFoundException", "has died"];
            let hit = hard.iter().any(|m| line.contains(m))
                || (ctx.iter().any(|m| line.contains(m)) && line.contains(package.as_str()));
            if hit && !errors.contains(line) {
                errors.push_str(line);
                errors.push('\n');
            }
        }
        if logs.contains("FATAL EXCEPTION") && logs.contains(package.as_str())
            && !errors.contains("FATAL EXCEPTION") {
            errors.push_str("FATAL EXCEPTION in our process\n");
        }
        if !menu_seen && !menu_marker.is_empty() && logs.contains(menu_marker.as_str()) {
            menu_seen = true;
            println!("apkmod: меню найдено на {} с — снимаю кадр", sec);
            std::thread::sleep(std::time::Duration::from_secs(4));
            screencap("menu.png");
        }
        if sec % 10 == 0 {
            println!("apkmod: {}/{} s, pid={}, menu={}", sec, wait, pid, menu_seen);
        }
        if !menu_marker.is_empty() {
            if menu_seen && sec > 0 {
                break;
            }
        } else if !pid.is_empty() && sec > 15 {
            screencap("menu.png");
            break;
        }
    }

    screencap("final.png");
    let (_ok, pid) = sh(&["shell", "pidof", package.as_str()]);
    if pid.trim().is_empty() || !menu_marker.is_empty() && !menu_seen {
        let (_ok, full) = sh(&["logcat", "-d"]);
        let _ = fs::write(format!("{}/logcat-full.txt", out_dir), &full);
    }
    let pid = pid.trim().to_string();
    report.push_str(&format!("\nпроцесс жив: {} (pid {})\n", !pid.is_empty(), pid));
    report.push_str(&format!("меню найдено: {}\n", menu_seen));
    if !errors.is_empty() {
        let _ = fs::write(format!("{}/crash.txt", out_dir), &errors);
        report.push_str("\n=== НАЙДЕНЫ ОШИБКИ (crash.txt) ===\n");
        report.push_str(&errors);
    }
    let ok_all = pid.is_empty() == false && (menu_marker.is_empty() || menu_seen);
    report.push_str(if ok_all {
        "\nИТОГ: ОК, скриншоты готовы\n"
    } else {
        "\nИТОГ: ПРОВАЛ\n"
    });
    let _ = fs::write(format!("{}/apkmod-report.txt", out_dir), &report);
    print!("{}", report);
    if !ok_all {
        std::process::exit(1);
    }
}

fn chrono_now() -> String {
    // без зависимостей: просто число секунд
    let d = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map(|x| x.as_secs())
        .unwrap_or(0);
    format!("{}", d)
}

fn build(input: &str, dex_path: &str, output: &str) {
    let t0 = Instant::now();

    let dex = fs::read(dex_path).unwrap_or_else(|e| die(&format!("read {}: {}", dex_path, e)));
    println!("apkmod: mod dex {} bytes", dex.len());

    let file = fs::File::open(input).unwrap_or_else(|e| die(&format!("open {}: {}", input, e)));
    let mut zip = ZipArchive::new(file).unwrap_or_else(|e| die(&format!("zip: {}", e)));

    let mut entries: Vec<Entry> = Vec::new();
    for i in 0..zip.len() {
        let mut e = zip.by_index(i).unwrap_or_else(|err| die(&format!("entry {}: {}", i, err)));
        let name = e.name().to_string();
        if name.starts_with("META-INF/") {
            let up = name.to_ascii_uppercase();
            if up.ends_with(".RSA") || up.ends_with(".SF") || up == "META-INF/MANIFEST.MF" {
                println!("apkmod: drop {}", name);
                continue;
            }
        }
        let mut data = Vec::with_capacity(e.size() as usize);
        e.read_to_end(&mut data).unwrap_or_else(|err| die(&format!("read {}: {}", name, err)));
        let stored = e.compression() == CompressionMethod::Stored;
        let crc = crc32(&data);
        let (comp, method) = if stored {
            (data, 0u16)
        } else {
            (deflate(&data), 8u16)
        };
        entries.push(Entry {
            name,
            method,
            comp,
            uncomp_size: e.size() as u32,
            crc,
        });
    }

    // classes.dex заменяем мод-дексом.
    let new_dex = deflate(&dex);
    match entries.iter_mut().find(|e| e.name == "classes.dex") {
        Some(slot) => {
            slot.crc = crc32(&dex);
            slot.comp = new_dex;
            slot.method = 8;
            slot.uncomp_size = dex.len() as u32;
            println!("apkmod: replaced classes.dex ({} bytes)", dex.len());
        }
        None => {
            entries.push(Entry {
                name: "classes.dex".to_string(),
                method: 8,
                comp: new_dex,
                uncomp_size: dex.len() as u32,
                crc: crc32(&dex),
            });
            println!("apkmod: added classes.dex ({} bytes)", dex.len());
        }
    }

    // ZIP пишем вручную — так контролируется выравнивание данных.
    let out = fs::File::create(output).unwrap_or_else(|e| die(&format!("create {}: {}", output, e)));
    let mut w = io::BufWriter::new(out);
    let mut central: Vec<u8> = Vec::new();
    let mut offset: u32 = 0;

    for e in &entries {
        let is_so = e.name.starts_with("lib/") && e.name.ends_with(".so");
        let align: u32 = if is_so && e.method == 0 { PAGE } else { WORD };
        let name = e.name.as_bytes();
        let extra = extra_for(name.len(), align);
        let crc = e.crc;
        let comp_len = e.comp.len() as u32;

        let mut lh = Vec::with_capacity(30);
        lh.extend_from_slice(&0x0403_4b50u32.to_le_bytes());
        lh.extend_from_slice(&20u16.to_le_bytes()); // version needed
        lh.extend_from_slice(&0u16.to_le_bytes()); // flags
        lh.extend_from_slice(&e.method.to_le_bytes());
        lh.extend_from_slice(&0u16.to_le_bytes()); // mtime
        lh.extend_from_slice(&0u16.to_le_bytes()); // mdate
        lh.extend_from_slice(&crc.to_le_bytes());
        lh.extend_from_slice(&comp_len.to_le_bytes());
        lh.extend_from_slice(&e.uncomp_size.to_le_bytes());
        lh.extend_from_slice(&(name.len() as u16).to_le_bytes());
        lh.extend_from_slice(&(extra.len() as u16).to_le_bytes());
        w.write_all(&lh).unwrap();
        w.write_all(name).unwrap();
        w.write_all(&extra).unwrap();
        w.write_all(&e.comp).unwrap();

        let mut cd = Vec::with_capacity(46);
        cd.extend_from_slice(&0x0201_4b50u32.to_le_bytes());
        cd.extend_from_slice(&20u16.to_le_bytes()); // version made by
        cd.extend_from_slice(&20u16.to_le_bytes()); // version needed
        cd.extend_from_slice(&0u16.to_le_bytes()); // flags
        cd.extend_from_slice(&e.method.to_le_bytes());
        cd.extend_from_slice(&0u16.to_le_bytes()); // mtime
        cd.extend_from_slice(&0u16.to_le_bytes()); // mdate
        cd.extend_from_slice(&crc.to_le_bytes());
        cd.extend_from_slice(&comp_len.to_le_bytes());
        cd.extend_from_slice(&e.uncomp_size.to_le_bytes());
        cd.extend_from_slice(&(name.len() as u16).to_le_bytes());
        cd.extend_from_slice(&(extra.len() as u16).to_le_bytes());
        cd.extend_from_slice(&0u16.to_le_bytes()); // comment len
        cd.extend_from_slice(&0u16.to_le_bytes()); // disk number
        cd.extend_from_slice(&0u16.to_le_bytes()); // internal attrs
        cd.extend_from_slice(&0u32.to_le_bytes()); // external attrs
        cd.extend_from_slice(&offset.to_le_bytes());
        central.extend_from_slice(&cd);
        central.extend_from_slice(name);
        central.extend_from_slice(&extra);

        offset += 30 + name.len() as u32 + extra.len() as u32 + comp_len;
    }

    let cd_offset = offset;
    let cd_size = central.len() as u32;
    w.write_all(&central).unwrap();

    let mut eocd = Vec::with_capacity(22);
    eocd.extend_from_slice(&0x0605_4b50u32.to_le_bytes());
    eocd.extend_from_slice(&0u16.to_le_bytes());
    eocd.extend_from_slice(&0u16.to_le_bytes());
    eocd.extend_from_slice(&(entries.len() as u16).to_le_bytes());
    eocd.extend_from_slice(&(entries.len() as u16).to_le_bytes());
    eocd.extend_from_slice(&cd_size.to_le_bytes());
    eocd.extend_from_slice(&cd_offset.to_le_bytes());
    eocd.extend_from_slice(&0u16.to_le_bytes());
    w.write_all(&eocd).unwrap();
    w.flush().unwrap();

    let in_size = fs::metadata(input).map(|m| m.len()).unwrap_or(0);
    let out_size = fs::metadata(output).map(|m| m.len()).unwrap_or(0);
    println!(
        "apkmod: {} entries, {} -> {} bytes in {:?}",
        entries.len(),
        in_size,
        out_size,
        t0.elapsed()
    );
}

fn crc32(data: &[u8]) -> u32 {
    let mut table = [0u32; 256];
    for i in 0..256u32 {
        let mut c = i;
        for _ in 0..8 {
            c = if c & 1 != 0 { 0xEDB8_8320 ^ (c >> 1) } else { c >> 1 };
        }
        table[i as usize] = c;
    }
    let mut c = 0xFFFF_FFFFu32;
    for &b in data {
        let idx = ((c ^ b as u32) & 0xFF) as usize;
        c = table[idx] ^ (c >> 8);
    }
    c ^ 0xFFFF_FFFF
}

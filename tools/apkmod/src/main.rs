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
    if args.len() != 4 {
        eprintln!("usage: apkmod <input.apk> <mod.dex> <output.apk>");
        std::process::exit(2);
    }
    let input = &args[1];
    let dex_path = &args[2];
    let output = &args[3];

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

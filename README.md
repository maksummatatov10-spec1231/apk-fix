# apk-fix

Репозиторий для работы с APK: диагностика, модификация (smali), пересборка и
переподпись. Всё тяжёлое (скачивание из Google Drive, декомпиляция, сборка)
делается в GitHub Actions, в репозиторий попадают только исходники и небольшие
отчёты.

## Инструменты

| Инструмент | Зачем | Где |
|---|---|---|
| `tools/apktool_2.4.1.jar` + `tools/apktool` | декодирование/сборка APK и smali | в репозитории |
| `tools/setup.sh` | установка JDK (jdk4py) и Python-библиотек в песочнице | в репозитории |
| `tools/fix_apk.py` | правка `minSdkVersion` + переподпись v2 | в репозитории |
| `tools/build_mod.py` | замена `classes.dex` в APK + переподпись v2 | в репозитории |
| `tools/make_mod.py` | генератор smali мод-меню Hello Zombie | в репозитории |
| `tools/check_smali.py` | проверка smali на регистры вне диапазона (VerifyError) | в репозитории |
| `tools/crash_reporter.py` | экран с текстом краша (диагностическая сборка) | в репозитории |
| `tools/verify_apk.sh` | zipalign + apksigner + aapt2 по готовому APK | в репозитории |
| `tools/decompile_classes.py` | Java-декомпиляция выбранных классов (androguard DAD) | в репозитории |
| `tools/report.sh` | публикация отчёта в репозиторий через Contents API | в репозитории |
| `tools/inspect_apk.py` | структурный отчёт по APK | в репозитории |
| `tools/fetch_drive.sh` | скачивание файла из Google Drive | в репозитории |

Локальная установка инструментов:

```sh
sh tools/setup.sh                       # JDK + androguard/pyaxmlparser/py7zr/cryptography
export PATH="$HOME/.local/bin:$PATH"    # java
tools/apktool --version                 # 2.4.1
```

Важно: `jdk4py` поставляет JRE без `javac`, поэтому все изменения кода —
это **smali** (см. `tools/make_mod.py`).

## Сборка мода Hello Zombie

```sh
tools/apktool d -f -r Hello-Zombie.apk -o /tmp/hz/apktool_out
python3 tools/make_mod.py --apktool-out /tmp/hz/apktool_out --work /tmp/hz/mod_out
python3 tools/check_smali.py --root /tmp/hz/mod_out --scoped   # гейт против VerifyError
tools/apktool b /tmp/hz/mod_out -o /tmp/hz/mod.apk
python3 tools/build_mod.py --input Hello-Zombie.apk --dex /tmp/hz/mod.apk \
    --output Hello-Zombie-mod-menu.apk --key-dir /tmp/hz/keys
python3 tools/patch_manifest.py --input Hello-Zombie-mod-menu.apk \
    --output work2.apk --permission android.permission.SYSTEM_ALERT_WINDOW \
    --service com.zyb.modmenu.ModMenuService
```

CI: `.github/workflows/build-hello-zombie-mod.yml` делает то же самое и
публикует релиз `v1.5.1-mod-menu`.

Меню — настоящий оверлей `WindowManager` (как в моде Brain It On), а не
`addContentView`: `ModMenuService.onCreate` создаёт `WindowManager$LayoutParams`
с типом `TYPE_APPLICATION_OVERLAY` (0x7f6) и вызывает `addView`. Панель
перетаскивается за заголовок (`ModMenu$2` двигает окно через
`updateViewLayout`). Разрешение `SYSTEM_ALERT_WINDOW` и объявление сервиса
вставляются в бинарный `AndroidManifest.xml` через `tools/patch_manifest.py`
(свой AXML-чанкер: пул строк + два start/end чанка). Smali-шаблоны меню —
в `tools/modmenu/`.

## Проекты

- `Brain-It-On.apk` — мод с minSdk 31 (релиз `v1.6.416-mod-minsdk31`).
  APK хранится в репозитории частями (`.apk-fetch/manifest.json`).
- `Hello-Zombie.apk` — мод-меню (релиз `v1.5.1-mod-menu`).
- `deltarune/` — отчёт по структуре Deltarune APK (582 МБ, H&D port,
  пакет `org.hndteam.deltarune` v2.0.4, GameMaker runner `libyoyo*.so`,
  игровая логика в `assets/data0..4.win`). APK в репозиторий не кладётся:
  он скачивается из Google Drive в CI.
  Разбор Java-слоя: `deltarune/java/`, самый интересный файл —
  `org_hndteam_deltarune_RunnerActivity.java` (onCreate: инициализация
  RunnerJNILib, `chapter` из Intent, `mYYPrefs` из `.ini` внутри APK,
  расширения через `Class.forName("org.hndteam.deltarune." + имя)`).

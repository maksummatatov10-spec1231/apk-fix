# План по разработке модов

## Инструменты

| Инструмент | Язык | Что делает | Скорость |
|---|---|---|---|
| `tools/apkmod` | Rust | распаковка APK, подмена `classes.dex`, пересборка ZIP с выравниванием | < 1 с на APK |
| `tools/make_mod.py` | Python | генерация smali мод-меню и патчи игровых классов | ~3 с |
| `tools/check_smali.py` | Python | проверка регистров в smali | ~1 с |
| `tools/check_dex_registers.py` | Python | та же проверка на скомпилированном DEX (ловит VerifyError) | ~20 с |
| `tools/crash_reporter.py` | Python | экран с текстом краша (диагностическая сборка) | < 1 с |
| `apktool 2.4.1` | Java | декодирование/сборка smali ↔ dex | ~30-60 с |
| `zipalign` + `apksigner` | Java | выравнивание и подпись v1/v2/v3 | ~5 с |
| `emulator-check.yml` | CI | установка и запуск на эмуляторе Android 12, скриншоты | ~20 мин |

## Порядок работы

1. **Собрать DEX мода** — `apktool d -r` оригинал, `make_mod.py`, `check_smali.py --scoped`.
2. **Скомпилировать** — `apktool b`, взять `classes.dex`.
3. **Вставить в APK** — `apkmod <orig.apk> <mod.dex> <out.apk>` (Rust, мгновенно).
4. **Подписать** — `zipalign -p 4` + `apksigner` v1/v2/v3.
5. **Проверить** — `apksigner verify`, `zipalign -c -p 4`, `check_dex_registers.py`.
6. **Проверить на устройстве** — эмулятор в CI: установка, запуск, скриншот
   главного меню и мод-меню, лог cat, файл краша.

## Hello Zombie (com.zyb.hello.zombie, v1.5.1)

Функции мод-меню (все на русском):

- [x] плавающее меню (панель перетаскивается, кнопка «МОД» возвращает панель)
- [x] «+10000» — прибавить 10000 монет
- [x] «Макс. монеты» — 9 999 999 монет
- [x] поле + «Установить монеты» — произвольное число
- [x] «Подсказки: вкл (бесплатно)» — подсказки без рекламы и без оплаты
- [x] «Реклама: выкл» — отключает баннеры, интерстишл и ривард-рекламу
- [x] «Все звёзды» — все уровни на 3 звезды
- [x] «Скрыть» — убрать панель

### Исправленные ошибки

1. `VerifyError: register index out of range (2 >= 2)` в `ModMenu.refresh()`:
   метод был объявлен с `.locals 2`, но использовал `v2`. Исправлено на
   `.locals 3`. Ловится `tools/check_smali.py` и
   `tools/check_dex_registers.py`.

2. `IllegalAccessError: Field 'com.zyb.modmenu.ModMenu.root' is inaccessible
   to class 'com.zyb.modmenu.ModMenu$3'` — внутренние классы обращались к
   `private`-полям внешнего. `javac` сгенерировал бы синтетические
   `access$xxx`, но smali писался руками, а Dalvik проверяет доступ строго.
   Исправлено: поля и хелперы `Crash` сделаны `public`. Ловится
   `tools/check_smali_access.py` (воспроизводит ошибку на намеренно
   заприваченном поле).

## Deltarune (org.hndteam.deltarune, v2.0.4)

- APK 582 МБ, один `classes.dex` (2481 класс), `libyoyo*.so` (GameMaker runner).
- Игровая логика — в `assets/data0..4.win` (байткод GameMaker), поэтому
  smali-правки ограничены слоем runner'а.
- Разбор Java-слоя: `deltarune/java/`, ключевой файл —
  `org_hndteam_deltarune_RunnerActivity.java`.
- Точки входа для мода: `RunnerActivity.onCreate`, `checkIsYoYoRunner`
  (выбор `data0..4.win` по `chapter` из Intent), `setupIniFile`
  (`mYYPrefs` из метаданных манифеста), `DemoRenderer.onSurfaceCreated`
  (вызов `RunnerJNILib.Startup`), `DemoGLSurfaceView`.
- Дальше: решить, что именно менять (русский язык уже есть в `assets/lang`,
  видео `vid/*_ru.mp4`), и слать `chapter` через Intent.

## Релизы

| Тег | Файл | Сборка |
|---|---|---|
| `v1.5.1-mod-menu` | `Hello-Zombie-mod-menu.apk` | Python-конвейер |
| `v1.5.1-mod-menu-rust` | `Hello-Zombie-mod-menu-rust.apk` | Rust `apkmod` |
| `v1.5.1-mod-menu-diag` | `Hello-Zombie-mod-menu-diag.apk` | + экран краша |
| `v1.6.416-mod-minsdk31` | `Brain-It-On-fixed.apk` | minSdk 31 |

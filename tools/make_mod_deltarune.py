#!/usr/bin/env python3
"""Deltarune (ch. 1-5) mod generator.

Uses the v2 UI kit in tools/modmenu:
- __BUTTONS__ / __TOGGLES__ placeholders in ModMenu.smali.tmpl are filled with
  btn()/sw() calls (the kit's helpers), ids 0x1..0x7 (buttons) and 0x1..0x2 (switches).
- ModMenu$1 (button listener) -> ModMenu.actionClick(I)V (packed-switch dispatcher)
- ModMenu$3 (switch listener) -> ModMenu.actionToggle(IZ)V
- ModMenu$7 keeps keyboard/focus handling for the EditText; buildUi stores it in
  ModMenu.inputField, and actionClick() reads its text into ModMenu.inputVal.
- Save editor: org.ini4j (in the game dex): Ini(File).put/get("General", k, v) + store().
- Hooks org/hndteam/deltarune/RunnerActivity.onCreate after RunnerJNILib.Init(Context).
"""
import argparse
import re
import shutil
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check_modmenu_fields

TEMPLATE_DIR = Path('tools/modmenu')
M_L2D = 'Lcom/zyb/modmenu/ModMenu;->dp2dp(F)F'
M_DRAW = 'Lcom/zyb/modmenu/ModMenu;->dp2dp(I)I'


def substitute(text, package, app_name):
    package_dalvik = 'L' + package.replace('.', '/') + '/RunnerActivity;'
    out = []
    for line in text.splitlines(keepends=True):
        if line.startswith('.class') and line.endswith('ModMenu;\n'):
            line = line.replace('public abstract class', 'public class')
        line = line.replace('Lorg/hndteam/deltarune/RunnerActivity;', package_dalvik)
        line = line.replace('__APP_NAME__', app_name)
        out.append(line)
    return ''.join(out)


def copy_assets(src: Path, dst: Path):
    package_dir = dst / 'com/zyb/modmenu'
    package_dir.mkdir(parents=True, exist_ok=True)
    for src_file in sorted(list(src.glob('*.smali')) + list(src.glob('*.smali.tmpl'))):
        name = src_file.name[:-5] if src_file.name.endswith('.tmpl') else src_file.name
        (package_dir / name).write_text(
            substitute(src_file.read_text(), 'com.zyb.modmenu', 'Deltarune'))
    for src_file in sorted(src.glob('*.xml')):
        dst_file = dst.parent / 'res' / src_file.relative_to(src)
        dst_file.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(src_file, dst_file)
    for src_file in sorted(src.glob('*.png')):
        res = dst.parent / 'res'
        copied = False
        for dpi in ('xxhdpi', 'xhdpi', 'hdpi', 'mdpi'):
            dir_ = res / ('drawable-' + dpi)
            if dir_.exists():
                shutil.copyfile(src_file, dir_ / src_file.name)
                copied = True
        if not copied:
            dir_ = res / 'drawable-xxhdpi'
            dir_.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src_file, dir_ / src_file.name)
    return package_dir


def rewrite_inner_invoke(dex_dir: Path):
    fixed = 0
    for smali in dex_dir.rglob('*.smali'):
        text = smali.read_text()
        if 'ModMenu$' not in text:
            continue
        new = re.sub(r'Lcom/zyb/modmenu/ModMenu;->dp2dp\((F|I)\)\1',
                     lambda m: M_L2D if m.group(1) == 'F' else M_DRAW, text)
        if new != text:
            smali.write_text(new)
            fixed += 1
    return fixed


def check_invoke_and_registers(smali_dir: Path):
    defined = set()
    for smali in smali_dir.rglob('*.smali'):
        text = smali.read_text()
        cm = re.search(r'^\.class[^\n]*? (L[a-zA-Z0-9_/$]+;)', text, re.M)
        if not cm:
            continue
        cls = cm.group(1)
        for m in re.finditer(r'^\.method[^\n]*? ([^\s(]+\([^\s]*)$', text, re.M):
            defined.add(cls + '->' + m.group(1))
    problems = []
    for smali in smali_dir.rglob('*.smali'):
        text = smali.read_text()
        if 'Lcom/zyb/modmenu/' not in text:
            continue
        for m in re.finditer(r'invoke-\w+(?:/range)? \{[^}]+\}, (Lcom/zyb/modmenu/[^;]+;->[^\s]+)', text):
            if m.group(1) not in defined:
                problems.append(f'unknown invoke: {m.group(1)} (in {smali})')
        cur_locals = 0
        cur_regs = None
        for line in text.splitlines():
            lm = re.match(r'^\s*\.locals (\d+)', line)
            if lm:
                cur_locals = int(lm.group(1))
                cur_regs = None
            rm2 = re.match(r'^\s*\.registers (\d+)', line)
            if rm2:
                cur_regs = int(rm2.group(1))
            vm = re.match(r'^\s*invoke-\w+(?:/range)? \{([^}]+)\}', line)
            if vm:
                for reg in vm.group(1).split(','):
                    reg = reg.strip()
                    rm = re.match(r'^v(\d+)$', reg)
                    if rm:
                        n = int(rm.group(1))
                        limit = cur_regs if cur_regs is not None else cur_locals
                        if n >= limit:
                            problems.append(f'register {reg} >= limit {limit}: {line.strip()} (in {smali})')
    return problems


def patch_runner_activity(smali_dir: Path):
    target_path = None
    for smali in smali_dir.rglob('*.smali'):
        if re.search(r'^\.class[^\n]* Lorg/hndteam/deltarune/RunnerActivity;',
                     smali.read_text(), re.M):
            target_path = smali
            break
    if target_path is None:
        raise SystemExit('RunnerActivity smali not found')
    text = target_path.read_text()
    if 'ModMenu;->start' in text:
        return target_path, False
    lines = text.splitlines(keepends=True)
    insert_at = None
    for i, line in enumerate(lines):
        if 'Lcom/yoyogames/runner/RunnerJNILib;->Init(Landroid/content/Context;)V' in line:
            insert_at = i + 1
            break
    if insert_at is None:
        for i, line in enumerate(lines):
            if 'Lcom/yoyogames/runner/RunnerJNILib;->Init()V' in line:
                insert_at = i + 1
                break
    if insert_at is None:
        raise SystemExit('RunnerJNILib.Init call not found')
    lines.insert(insert_at, '\n    invoke-static {p0}, Lcom/zyb/modmenu/ModMenu;->start(Landroid/app/Activity;)V\n')
    target_path.write_text(''.join(lines))
    return target_path, True


# ---------- smali fragments (as in tools/make_mod.py button()/toggle()) ----------

def smali_button(label, vid):
    lab = label.replace('\\', '\\\\').replace('"', '\\"')
    # canonical register scheme from Hello Zombie make_mod.py button():
    # v0 = context (untouched), v4 = text/result, v5 = id, v6 = listener ($1)
    return (
        f'    const-string v4, "{lab}"\n\n'
        f'    const/16 v5, 0x{vid:x}\n\n'
        '    invoke-static {v0, v4, v5, v6}, Lcom/zyb/modmenu/ModMenu;->btn(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;\n\n'
        '    move-result-object v4\n\n'
        '    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V\n\n'
    )


def smali_label(text):
    txt = text.replace('\\', '\\\\').replace('"', '\\"')
    return (
        f'    const-string v4, "{txt}"\n\n'
        '    new-instance v5, Landroid/widget/TextView;\n\n'
        '    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V\n\n'
        '    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V\n\n'
        '    const/high16 v4, 0x41400000    # 12.0f\n\n'
        '    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextSize(F)V\n\n'
        '    const v4, -0x333334\n\n'
        '    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V\n\n'
        '    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V\n\n'
    )


def smali_switch(label, vid):
    lab = label.replace('\\', '\\\\').replace('"', '\\"')
    # canonical toggle registers: v4 = text/result, v5 = id, v7 = checked, v6 = listener ($3)
    return (
        f'    const-string v4, "{lab}"\n\n'
        f'    const/16 v5, 0x{vid:x}\n\n'
        '    const/4 v7, 0x0\n\n'
        '    invoke-static {v0, v4, v5, v7, v6}, Lcom/zyb/modmenu/ModMenu;->sw(Landroid/content/Context;Ljava/lang/CharSequence;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;\n\n'
        '    move-result-object v4\n\n'
        '    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V\n\n'
    )


# ---------- generated ModMenu methods ----------

SAVE_COMMON = (
    '    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->saveDir()Ljava/io/File;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;\n\n'
    '    move-result-object v0\n\n'
    '    if-eqz v0, :cond_done\n\n'
    '    array-length v1, v0\n\n'
    '    const/4 v2, 0x0\n\n'
    '    :cond_loop\n'
    '    if-ge v2, v1, :cond_done\n\n'
    '    aget-object v3, v0, v2\n\n'
    '    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;\n\n'
    '    move-result-object v4\n\n'
    '    const-string v5, "filech"\n\n'
    '    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z\n\n'
    '    move-result v4\n\n'
    '    if-eqz v4, :cond_next\n\n'
)

SAVE_DIR = (
    '.method public static saveDir()Ljava/io/File;\n'
    '    .locals 1\n\n'
    '    invoke-static {}, Landroid/os/Environment;->getExternalFilesDirCache()V\n\n'
    '    return-void\n'
    '.end method\n\n'
)
# NOTE: replaced below with the real one-liner version (kept simple and valid).

SAVE_DIR = (
    '.method public static saveDir()Ljava/io/File;\n'
    '    .locals 1\n\n'
    '    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->appFilesDir()Ljava/io/File;\n\n'
    '    move-result-object v0\n\n'
    '    return-object v0\n'
    '.end method\n\n'
    '.method public static appFilesDir()Ljava/io/File;\n'
    '    .locals 2\n\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;\n\n'
    '    if-nez v0, :cond_gd\n\n'
    '    const/4 v1, 0x0\n\n'
    '    invoke-static {v1}, Landroid/os/Environment;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;\n\n'
    '    move-result-object v1\n\n'
    '    if-eqz v1, :cond_gd\n\n'
    '    return-object v1\n\n'
    '    :cond_gd\n'
    '    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;\n\n'
    '    move-result-object v0\n\n'
    '    return-object v0\n'
    '.end method\n\n'
)

SAVE_SET = (
    '.method public static saveSet(Ljava/lang/String;Ljava/lang/String;)V\n'
    '    .locals 6\n\n' + SAVE_COMMON +
    '    :try_start_0\n'
    '    new-instance v4, Lorg/ini4j/Ini;\n\n'
    '    invoke-direct {v4, v3}, Lorg/ini4j/Ini;-><init>(Ljava/io/File;)V\n\n'
    '    const-string v5, "General"\n\n'
    '    invoke-virtual {v4, v5, p0, p1}, Lorg/ini4j/Ini;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;\n\n'
    '    invoke-virtual {v4}, Lorg/ini4j/Ini;->store()V\n'
    '    :try_end_0\n'
    '    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0\n\n'
    '    :catch_0\n'
    '    :cond_next\n'
    '    add-int/lit8 v2, v2, 0x1\n\n'
    '    goto/32 :cond_loop\n\n'
    '    :cond_done\n'
    '    return-void\n'
    '.end method\n\n'
)

SAVE_GET = (
    '.method public static saveGet(Ljava/lang/String;)Ljava/lang/String;\n'
    '    .locals 6\n\n' + SAVE_COMMON +
    '    :try_start_0\n'
    '    new-instance v4, Lorg/ini4j/Ini;\n\n'
    '    invoke-direct {v4, v3}, Lorg/ini4j/Ini;-><init>(Ljava/io/File;)V\n\n'
    '    const-string v5, "General"\n\n'
    '    invoke-virtual {v4, v5, p0}, Lorg/ini4j/Ini;->get(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;\n\n'
    '    move-result-object v4\n\n'
    '    if-eqz v4, :cond_next\n\n'
    '    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v5\n\n'
    '    if-nez v5, :cond_next\n\n'
    '    return-object v4\n'
    '    :try_end_0\n'
    '    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0\n\n'
    '    :catch_0\n'
    '    :cond_next\n'
    '    add-int/lit8 v2, v2, 0x1\n\n'
    '    goto/32 :cond_loop\n\n'
    '    :cond_done\n'
    '    const-string v0, ""\n\n'
    '    return-object v0\n'
    '.end method\n\n'
)

INPUT_VAL = (
    '.method public static inputVal()Ljava/lang/String;\n'
    '    .locals 2\n\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputField:Landroid/widget/EditText;\n\n'
    '    if-nez v0, :cond_e\n\n'
    '    const-string v0, ""\n\n'
    '    return-object v0\n\n'
    '    :cond_e\n'
    '    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;\n\n'
    '    move-result-object v1\n\n'
    '    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v1\n\n'
    '    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;\n\n'
    '    move-result-object v1\n\n'
    '    return-object v1\n'
    '.end method\n\n'
)

TOASTS = (
    '.method public static toast(Ljava/lang/String;)V\n'
    '    .locals 2\n\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;\n\n'
    '    if-nez v0, :cond_t\n\n'
    '    return-void\n\n'
    '    :cond_t\n'
    '    const/4 v1, 0x0\n\n'
    '    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-virtual {v0}, Landroid/widget/Toast;->show()V\n\n'
    '    return-void\n'
    '.end method\n\n'
    '.method public static toast2(Ljava/lang/String;Ljava/lang/String;)V\n'
    '    .locals 2\n\n'
    '    new-instance v0, Ljava/lang/StringBuilder;\n\n'
    '    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V\n\n'
    '    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    return-void\n'
    '.end method\n\n'
)

ACTION_CLICK = (
    '.method public static actionClick(I)V\n'
    '    .locals 6\n\n'
    '    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->inputVal()Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    sput-object v0, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    sparse-switch p0, :pswitch_data\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_hide\n'
    '    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hide()V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_kv\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    const-string v1, "="\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I\n\n'
    '    move-result v1\n\n'
    '    if-lez v1, :cond_kv0\n\n'
    '    const/4 v2, 0x0\n\n'
    '    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;\n\n'
    '    move-result-object v2\n\n'
    '    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;\n\n'
    '    move-result-object v2\n\n'
    '    add-int/lit8 v1, v1, 0x1\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;\n\n'
    '    move-result-object v3\n\n'
    '    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;\n\n'
    '    move-result-object v3\n\n'
    '    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v4\n\n'
    '    if-nez v4, :cond_kv0\n\n'
    '    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v4\n\n'
    '    if-eqz v4, :cond_kv1\n\n'
    '    :cond_kv0\n'
    '    const-string v0, "Формат: ключ=значение"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_kv1\n'
    '    invoke-static {v2, v3}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v4, "Сохранено: "\n\n'
    '    invoke-static {v4, v2, v3}, Lcom/zyb/modmenu/ModMenu;->toast3(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_tp\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v1\n\n'
    '    if-eqz v1, :cond_tp1\n\n'
    '    const-string v0, "Сначала введите id комнаты"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_tp1\n'
    '    const-string v1, "room"\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v1, "Комната: "\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->toast2(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_name\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v1\n\n'
    '    if-eqz v1, :cond_nm1\n\n'
    '    const-string v0, "Сначала введите имя"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_nm1\n'
    '    const-string v1, "name"\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v1, "Имя: "\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->toast2(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_gold\n'
    '    const-string v0, "gold"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->saveGet(Ljava/lang/String;)Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    :try_start_0\n'
    '    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I\n\n'
    '    move-result v1\n\n'
    '    const v2, 0x2710\n\n'
    '    add-int/2addr v1, v2\n\n'
    '    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;\n\n'
    '    move-result-object v1\n\n'
    '    const-string v2, "gold"\n\n'
    '    invoke-static {v2, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v2, "Золото +10000 сохранено"\n\n'
    '    invoke-static {v2}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n'
    '    :try_end_0\n'
    '    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0\n\n'
    '    goto/32 :goto_end\n\n'
    '    :catch_0\n'
    '    const-string v1, "10000"\n\n'
    '    const-string v2, "gold"\n\n'
    '    invoke-static {v2, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_hp\n'
    '    const-string v0, "hp"\n\n'
    '    const-string v1, "999"\n\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v0, "maxhp"\n\n'
    '    const-string v1, "999"\n\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v0, "HP / MAXHP = 999 сохранено"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_goldmax\n'
    '    const-string v0, "gold"\n\n'
    '    const-string v1, "999999"\n\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v0, "Золото = 999999 сохранено"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    :goto_end\n'
    '    return-void\n\n'
    '    :pswitch_hpf\n'
    '    const-string v0, "maxhp"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->saveGet(Ljava/lang/String;)Ljava/lang/String;\n\n'
    '    move-result-object v1\n\n'
    '    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v2\n\n'
    '    if-nez v2, :cond_hpf0\n\n'
    '    const-string v2, "hp"\n\n'
    '    invoke-static {v2, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v2, "HP = MAXHP сохранено"\n\n'
    '    invoke-static {v2}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_hpf0\n'
    '    const-string v1, "999"\n\n'
    '    const-string v2, "hp"\n\n'
    '    invoke-static {v2, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v2, "maxhp"\n\n'
    '    invoke-static {v2, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_love\n'
    '    const-string v0, "love"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->saveGet(Ljava/lang/String;)Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    :try_start_1\n'
    '    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I\n\n'
    '    move-result v1\n\n'
    '    add-int/lit8 v1, v1, 0x1\n\n'
    '    goto/32 :cond_love1\n'
    '    :try_end_1\n'
    '    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1\n\n'
    '    :catch_1\n'
    '    const/4 v1, 0x1\n\n'
    '    :cond_love1\n'
    '    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    const-string v2, "love"\n\n'
    '    invoke-static {v2, v0}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v2, "LOVE = "\n\n'
    '    invoke-static {v2, v0}, Lcom/zyb/modmenu/ModMenu;->toast2(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_lv\n'
    '    const-string v0, "lv"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_atk\n'
    '    const-string v0, "at"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_def\n'
    '    const-string v0, "df"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_mag\n'
    '    const-string v0, "MAGIC"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_xp\n'
    '    const-string v0, "xp"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_plot\n'
    '    const-string v0, "plot"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_item1\n'
    '    const-string v0, "item1"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_weapon\n'
    '    const-string v0, "weapon"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_armor\n'
    '    const-string v0, "armor"\n\n'
    '    goto/32 :cond_macro\n\n'
    '    :pswitch_fun\n'
    '    const-string v0, "fun"\n\n'
    '    :cond_macro\n'
    '    sget-object v1, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v2\n\n'
    '    if-eqz v2, :cond_macro1\n\n'
    '    const-string v0, "Сначала введите число"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_macro1\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v2, " = "\n\n'
    '    invoke-static {v0, v2, v1}, Lcom/zyb/modmenu/ModMenu;->toast3(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_data\n'
    '    .sparse-switch\n'
    '        0x1 -> :pswitch_kv\n'
    '        0x2 -> :pswitch_tp\n'
    '        0x3 -> :pswitch_name\n'
    '        0x4 -> :pswitch_gold\n'
    '        0x5 -> :pswitch_hp\n'
    '        0x6 -> :pswitch_goldmax\n'
    '        0x7 -> :pswitch_hide\n'
    '        0x10 -> :pswitch_hpf\n'
    '        0x11 -> :pswitch_love\n'
    '        0x12 -> :pswitch_lv\n'
    '        0x13 -> :pswitch_atk\n'
    '        0x14 -> :pswitch_def\n'
    '        0x15 -> :pswitch_mag\n'
    '        0x16 -> :pswitch_xp\n'
    '        0x17 -> :pswitch_plot\n'
    '        0x18 -> :pswitch_item1\n'
    '        0x19 -> :pswitch_weapon\n'
    '        0x1a -> :pswitch_armor\n'
    '        0x1b -> :pswitch_fun\n'
    '    .end sparse-switch\n'
    '.end method\n\n'
    '.method public static toast3(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n'
    '    .locals 2\n\n'
    '    new-instance v0, Ljava/lang/StringBuilder;\n\n'
    '    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V\n\n'
    '    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    const-string v1, " = "\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    return-void\n'
    '.end method\n\n'
)

ACTION_TOGGLE = (
    '.method public static actionToggle(IZ)V\n'
    '    .locals 2\n\n'
    '    const/4 v0, 0x1\n\n'
    '    if-ne p0, v0, :cond_s2\n\n'
    '    sput-boolean p1, Lcom/zyb/modmenu/ModMenu;->godMode:Z\n\n'
    '    new-instance v0, Ljava/lang/StringBuilder;\n\n'
    '    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V\n\n'
    '    const-string v1, "Бессмертие: "\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    if-eqz p1, :cond_off\n\n'
    '    const-string v1, "ВКЛ (GML)"\n\n'
    '    goto/32 :cond_show\n\n'
    '    :cond_off\n'
    '    const-string v1, "ВЫКЛ"\n\n'
    '    :cond_show\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :cond_end\n\n'
    '    :cond_s2\n'
    '    sput-boolean p1, Lcom/zyb/modmenu/ModMenu;->maxStats:Z\n\n'
    '    new-instance v0, Ljava/lang/StringBuilder;\n\n'
    '    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V\n\n'
    '    const-string v1, "Макс. характеристики: "\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    if-eqz p1, :cond_off2\n\n'
    '    const-string v1, "ВКЛ (GML)"\n\n'
    '    goto/32 :cond_show2\n\n'
    '    :cond_off2\n'
    '    const-string v1, "ВЫКЛ"\n\n'
    '    :cond_show2\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    :cond_end\n'
    '    return-void\n'
    '.end method\n\n'
)


def make_buttons_block():
    parts = []
    parts.append(smali_label('Сейв-редактор (General)'))
    parts.append(smali_button('Сохранить ключ=значение', 0x1))
    parts.append(smali_button('Телепорт (id комнаты)', 0x2))
    parts.append(smali_button('Задать имя', 0x3))
    parts.append(smali_button('Золото +10000', 0x4))
    parts.append(smali_button('Золото 999999', 0x6))
    parts.append(smali_button('HP / MAXHP 999', 0x5))
    parts.append(smali_label('Персонажи'))
    parts.append(smali_button('Полное HP', 0x10))
    parts.append(smali_button('LOVE +1', 0x11))
    parts.append(smali_button('LV = из поля', 0x12))
    parts.append(smali_button('Атака = из поля', 0x13))
    parts.append(smali_button('Защита = из поля', 0x14))
    parts.append(smali_button('Магия = из поля', 0x15))
    parts.append(smali_label('Прогресс и предметы'))
    parts.append(smali_button('Опыт = из поля', 0x16))
    parts.append(smali_button('Сюжет = из поля', 0x17))
    parts.append(smali_button('Предмет 1 = из поля', 0x18))
    parts.append(smali_button('Оружие = из поля', 0x19))
    parts.append(smali_button('Броня = из поля', 0x1a))
    parts.append(smali_button('FUN = из поля', 0x1b))
    parts.append(smali_label('Читы'))
    parts.append(smali_button('Скрыть меню', 0x7))
    return '\n'.join(parts)


def make_toggles_block():
    return smali_switch('Бессмертие (God mode)', 0x1) + smali_switch('Макс. характеристики', 0x2)


NEW_LISTENER_1 = (
    '.class public Lcom/zyb/modmenu/ModMenu$1;\n'
    '.super Ljava/lang/Object;\n'
    '.source "ModMenu.java"\n\n'
    '# interfaces\n'
    '.implements Landroid/view/View$OnClickListener;\n\n\n'
    '# direct methods\n'
    '.method constructor <init>()V\n'
    '    .locals 0\n\n'
    '    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n'
    '    return-void\n'
    '.end method\n\n\n'
    '# virtual methods\n'
    '.method public onClick(Landroid/view/View;)V\n'
    '    .locals 1\n\n'
    '    invoke-virtual {p1}, Landroid/view/View;->getId()I\n\n'
    '    move-result v0\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->actionClick(I)V\n\n'
    '    return-void\n'
    '.end method\n'
)

NEW_LISTENER_3 = (
    '.class public Lcom/zyb/modmenu/ModMenu$3;\n'
    '.super Ljava/lang/Object;\n'
    '.source "ModMenu.java"\n\n'
    '# interfaces\n'
    '.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;\n\n\n'
    '# direct methods\n'
    '.method constructor <init>()V\n'
    '    .locals 0\n\n'
    '    invoke-direct {p0}, Ljava/lang/Object;-><init>()V\n\n'
    '    return-void\n'
    '.end method\n\n\n'
    '# virtual methods\n'
    '.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V\n'
    '    .locals 1\n\n'
    '    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getId()I\n\n'
    '    move-result v0\n\n'
    '    invoke-static {v0, p2}, Lcom/zyb/modmenu/ModMenu;->actionToggle(IZ)V\n\n'
    '    return-void\n'
    '.end method\n'
)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--smali-dir', default='/tmp/dr-apk/smali')
    ap.add_argument('--app-name', default='Deltarune')
    args = ap.parse_args()
    smali_dir = Path(args.smali_dir)
    if not smali_dir.exists():
        raise SystemExit(f'not found: {smali_dir}')
    package_dir = copy_assets(TEMPLATE_DIR, smali_dir)
    print('copied', len(list(package_dir.glob('*.smali'))), 'smali files')
    fixed = rewrite_inner_invoke(smali_dir)
    print('inner calls fixed:', fixed)

    modmenu = package_dir / 'ModMenu.smali'
    text = modmenu.read_text()
    # fill UI placeholders
    assert '__BUTTONS__' in text and '__TOGGLES__' in text
    text = text.replace('__BUTTONS__', make_buttons_block())
    text = text.replace('__TOGGLES__', make_toggles_block())
    # store EditText reference after it is added to the panel
    anchor = '    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V\n'
    if anchor in text:
        text = text.replace(anchor, anchor + '\n    sput-object v4, Lcom/zyb/modmenu/ModMenu;->inputField:Landroid/widget/EditText;\n', 1)
    else:
        raise SystemExit('EditText focus anchor not found')
    text = text.replace('\\u041a\\u043e\\u043b\\u0438\\u0447\\u0435\\u0441\\u0442\\u0432\\u043e \\u043c\\u043e\\u043d\\u0435\\u0442', 'Введите значение')
    # extra fields
    fields = (
        '.field public static inputField:Landroid/widget/EditText;\n\n'
        '.field public static inputVal:Ljava/lang/String;\n\n'
        '.field public static godMode:Z\n\n'
        '.field public static maxStats:Z\n\n'
    )
    anchor2 = '.field public static wm:Landroid/view/WindowManager;\n'
    if anchor2 not in text:
        raise SystemExit('field anchor not found')
    text = text.replace(anchor2, anchor2 + '\n' + fields, 1)
    # extra methods before the final "  # static fields" of <clinit>... append at end
    extra = SAVE_DIR + SAVE_SET + SAVE_GET + INPUT_VAL + TOASTS + ACTION_CLICK + ACTION_TOGGLE
    text = text.rstrip() + '\n\n' + extra
    modmenu.write_text(text)
    print('ModMenu built:', text.count('.method'), 'methods')

    (package_dir / 'ModMenu$1.smali').write_text(NEW_LISTENER_1)
    (package_dir / 'ModMenu$3.smali').write_text(NEW_LISTENER_3)
    print('listeners $1/$3 replaced')

    target, changed = patch_runner_activity(smali_dir)
    print('patched RunnerActivity:', target, changed)
    problems = check_invoke_and_registers(smali_dir)
    if problems:
        print('PROBLEMS:')
        for p in problems:
            print(' ', p)
        raise SystemExit(1)
    print('all invocations and registers ok')
    probs = check_modmenu_fields.verify(package_dir)
    if probs:
        print('FIELD/METHOD PROBLEMS:')
        for p in probs:
            print(' ', p)
        raise SystemExit(1)
    print('modmenu field/method declarations ok')


if __name__ == '__main__':
    main()

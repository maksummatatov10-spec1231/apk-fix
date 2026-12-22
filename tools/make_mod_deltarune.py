#!/usr/bin/env python3
"""Deltarune (ch. 1-5) mod generator.

- Adds com/zyb/modmenu smali (ModMenu + inner + Service) into apktool tree.
- Hooks org/hndteam/deltarune/RunnerActivity.onCreate (after RunnerJNILib.Init(Context)).
- Save editor: org.ini4j (already in the game dex) -> Ini(File).put/get("General", key, value).
"""
import argparse
import re
import shutil
from pathlib import Path

TEMPLATE_DIR = Path('tools/modmenu')

INNER_RE = re.compile(r'\.class .*? Lcom/zyb/modmenu/ModMenu\$\d+;')
M_L2D = 'Lcom/zyb/modmenu/ModMenu;->dp2dp(F)F'
M_DRAW = 'Lcom/zyb/modmenu/ModMenu;->dp2dp(I)I'
FUNC_RE = re.compile(r'^\.method[^\n]*?\s(L[a-zA-Z0-9_/$]+;->[^\s]+)$', re.M)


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


def copy_assets(src: Path, dst: Path, force: bool, only: set | None = None):
    package = 'com.zyb.modmenu'
    package_dir = dst / 'com/zyb/modmenu'
    package_dir.mkdir(parents=True, exist_ok=True)
    for src_file in sorted(list(src.glob('*.smali')) + list(src.glob('*.smali.tmpl'))):
        if only is not None and src_file.name not in only:
            continue
        name = src_file.name
        if name.endswith('.tmpl'):
            name = name[:-5]
        dst_file = package_dir / name
        if force or not dst_file.exists():
            text = substitute(src_file.read_text(), 'com.zyb.modmenu', 'Deltarune')
            dst_file.write_text(text)
    for src_file in sorted(src.glob('*.xml')):
        rel = src_file.relative_to(src)
        dst_file = dst.parent / 'res' / rel
        dst_file.parent.mkdir(parents=True, exist_ok=True)
        if force or not dst_file.exists():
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
        if not INNER_RE.search(text):
            continue
        new = re.sub(r'Lcom/zyb/modmenu/ModMenu;->dp2dp\((F|I)\)\1', lambda m: M_L2D if m.group(1) == 'F' else M_DRAW, text)
        if new != text:
            smali.write_text(new)
            fixed += 1
    return fixed


def check_invoke_and_registers(smali_dir: Path):
    defined = set()
    class_of = {}
    for smali in smali_dir.rglob('*.smali'):
        text = smali.read_text()
        cm = re.search(r'^\.class[^\n]*? (L[a-zA-Z0-9_/$]+;)', text, re.M)
        if not cm:
            continue
        cls = cm.group(1)
        class_of[smali] = cls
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


def read_template(name):
    return (TEMPLATE_DIR / name).read_text()


def patch_runner_activity(smali_dir: Path):
    target_path = None
    for smali in smali_dir.rglob('*.smali'):
        head = smali.read_text()
        if re.search(r'^\.class[^\n]* Lorg/hndteam/deltarune/RunnerActivity;', head, re.M):
            target_path = smali
            break
    if target_path is None:
        raise SystemExit('RunnerActivity smali not found')
    text = target_path.read_text()
    if 'ModMenu;->start' in text:
        return target_path, False
    lines = text.splitlines(keepends=True)
    target = 'Lcom/yoyogames/runner/RunnerJNILib;->Init(Landroid/content/Context;)V'
    alt = 'Lcom/yoyogames/runner/RunnerJNILib;->Init()V'
    insert_at = None
    for i, line in enumerate(lines):
        if target in line:
            insert_at = i + 1
            break
    if insert_at is None:
        for i, line in enumerate(lines):
            if alt in line:
                insert_at = i + 1
                break
    if insert_at is None:
        raise SystemExit('RunnerJNILib.Init call not found')
    lines.insert(insert_at, '\n    invoke-static {p0}, Lcom/zyb/modmenu/ModMenu;->start(Landroid/app/Activity;)V\n')
    target_path.write_text(''.join(lines))
    return target_path, True


def build_save_methods():
    # org.ini4j (already in the game dex): Ini(File).put("General", k, v); store();
    # Ini.get("General", k) -> String. Methods kept small: no tight regs needed beyond .locals.
    save_dir = (
        'saveDir:\n'
        '    .locals 1\n\n'
        '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;\n\n'
        '    if-eqz v0, :cond_gd\n\n'
        '    const/4 v0, 0x0\n\n'
        '    invoke-static {v0}, Landroid/os/Environment;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;\n\n'
        '    move-result-object v0\n\n'
        '    if-eqz v0, :cond_gd\n\n'
        '    return-object v0\n\n'
        '    :cond_gd\n'
        '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;\n\n'
        '    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;\n\n'
        '    move-result-object v0\n\n'
        '    return-object v0\n'
        '.end method\n\n'
    )
    common_loop = (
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
    save_set = (
        'saveSet:\n'
        '    .locals 6\n\n' + common_loop +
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
    save_get = (
        'saveGet:\n'
        '    .locals 6\n\n' + common_loop +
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
    return save_dir + save_set + save_get


TOGGLE_GOD = (
    'toggleGodMode:\n'
    '    .locals 2\n\n'
    '    iput-boolean p1, p0, Lcom/zyb/modmenu/ModMenu;->godMode:Z\n\n'
    '    new-instance v0, Ljava/lang/StringBuilder;\n\n'
    '    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V\n\n'
    '    const-string v1, "God mode "\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    if-eqz p1, :cond_off\n\n'
    '    const-string v1, "ON (GML phase)"\n\n'
    '    goto/32 :cond_show\n\n'
    '    :cond_off\n'
    '    const-string v1, "OFF"\n\n'
    '    :cond_show\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    return-void\n'
    '.end method\n\n'
    'toggleMaxStats:\n'
    '    .locals 2\n\n'
    '    iput-boolean p1, p0, Lcom/zyb/modmenu/ModMenu;->maxStats:Z\n\n'
    '    new-instance v0, Ljava/lang/StringBuilder;\n\n'
    '    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V\n\n'
    '    const-string v1, "Max stats "\n\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    if-eqz p1, :cond_off2\n\n'
    '    const-string v1, "ON (GML phase)"\n\n'
    '    goto/32 :cond_show2\n\n'
    '    :cond_off2\n'
    '    const-string v1, "OFF"\n\n'
    '    :cond_show2\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
    '    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
    '    move-result-object v0\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    return-void\n'
    '.end method\n\n'
)

ACTION_CLICK = (
    'ACTION_CLICK:\n'
    '    .locals 6\n\n'
    '    packed-switch p1, :pswitch_data\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_hide\n'
    '    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hideMenu()V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_hp\n'
    '    const-string v0, "hp"\n\n'
    '    const-string v1, "999"\n\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v0, "maxhp"\n\n'
    '    const-string v1, "999"\n\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v0, "HP / MAXHP = 999 saved"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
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
    '    const-string v2, "Gold +10000 saved"\n\n'
    '    invoke-static {v2}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n'
    '    :try_end_0\n'
    '    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0\n\n'
    '    goto/32 :goto_end\n\n'
    '    :catch_0\n'
    '    const-string v1, "0"\n\n'
    '    const-string v2, "gold"\n\n'
    '    invoke-static {v2, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_goldmax\n'
    '    const-string v0, "gold"\n\n'
    '    const-string v1, "999999"\n\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v0, "Gold = 999999 saved"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_tp\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    if-eqz v0, :cond_tp0\n\n'
    '    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v1\n\n'
    '    if-eqz v1, :cond_tp1\n\n'
    '    :cond_tp0\n'
    '    const-string v0, "Enter room id first"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_tp1\n'
    '    const-string v1, "room"\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v1, "Room set: "\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->toast2(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_name\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    if-eqz v0, :cond_nm0\n\n'
    '    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v1\n\n'
    '    if-eqz v1, :cond_nm1\n\n'
    '    :cond_nm0\n'
    '    const-string v0, "Enter name first"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_nm1\n'
    '    const-string v1, "name"\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v1, "Name set: "\n\n'
    '    invoke-static {v1, v0}, Lcom/zyb/modmenu/ModMenu;->toast2(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :pswitch_kv\n'
    '    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputKey:Ljava/lang/String;\n\n'
    '    sget-object v1, Lcom/zyb/modmenu/ModMenu;->inputVal:Ljava/lang/String;\n\n'
    '    if-eqz v0, :cond_kv0\n\n'
    '    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v2\n\n'
    '    if-nez v2, :cond_kv0\n\n'
    '    if-eqz v1, :cond_kv0\n\n'
    '    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z\n\n'
    '    move-result v2\n\n'
    '    if-eqz v2, :cond_kv1\n\n'
    '    :cond_kv0\n'
    '    const-string v0, "Enter key and value first"\n\n'
    '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/String;)V\n\n'
    '    goto/32 :goto_end\n\n'
    '    :cond_kv1\n'
    '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    const-string v2, "Saved: "\n\n'
    '    invoke-static {v2, v0, v1}, Lcom/zyb/modmenu/ModMenu;->toast3(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n\n'
    '    :goto_end\n'
    '    return-void\n\n'
    '    :pswitch_data\n'
    '    .packed-switch 0x1\n'
    '        :pswitch_hide\n'
    '        :pswitch_tp\n'
    '        :pswitch_name\n'
    '        :pswitch_gold\n'
    '        :pswitch_hp\n'
    '        :pswitch_goldmax\n'
    '        :pswitch_kv\n'
    '    .end packed-switch\n'
    '.end method\n\n'
)


def build_menu_call():
    return (
        'buildMenu:\n'
        '    .locals 4\n\n'
        '    const-string v0, "Save editor (filech* -> General)"\n\n'
        '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->label(Ljava/lang/String;)V\n\n'
        '    const/4 v0, 0x5\n\n'
        '    const-string v1, "HP / MAXHP 999"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->button(ILjava/lang/String;)V\n\n'
        '    const/4 v0, 0x4\n\n'
        '    const-string v1, "GOLD +10000"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->button(ILjava/lang/String;)V\n\n'
        '    const/4 v0, 0x6\n\n'
        '    const-string v1, "GOLD 999999"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->button(ILjava/lang/String;)V\n\n'
        '    const/4 v0, 0x2\n\n'
        '    const-string v1, "TELEPORT (room id)"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->button(ILjava/lang/String;)V\n\n'
        '    const/4 v0, 0x3\n\n'
        '    const-string v1, "SET NAME"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->button(ILjava/lang/String;)V\n\n'
        '    const/4 v0, 0x1\n\n'
        '    const-string v1, "SAVE key=value"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->button(ILjava/lang/String;)V\n\n'
        '    const-string v0, "Cheats (memory, GML phase)"\n\n'
        '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->label(Ljava/lang/String;)V\n\n'
        '    const/4 v0, 0x1\n\n'
        '    const-string v1, "God mode"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->switchRow(ILjava/lang/String;)V\n\n'
        '    const/4 v0, 0x2\n\n'
        '    const-string v1, "Max stats"\n\n'
        '    invoke-static {v0, v1}, Lcom/zyb/modmenu/ModMenu;->switchRow(ILjava/lang/String;)V\n\n'
        '    const-string v0, "Mod: save editor v1 (ini4j)"\n\n'
        '    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->label(Ljava/lang/String;)V\n\n'
        '    return-void\n'
        '.end method\n\n'
    )


EXTRA = (
    'toast2:\n'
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
    'toast3:\n'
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


def inject_methods():
    fields = (
        '    .field public static inputKey:Ljava/lang/String;\n\n'
        '    .field public static inputVal:Ljava/lang/String;\n\n'
        '    .field private godMode:Z\n\n'
        '    .field private maxStats:Z\n\n\n'
    )
    body = build_save_methods() + EXTRA + TOGGLE_GOD + ACTION_CLICK + build_menu_call()
    return fields, body


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--smali-dir', default='/tmp/dr-apk/smali')
    ap.add_argument('--app-name', default='Deltarune')
    args = ap.parse_args()
    smali_dir = Path(args.smali_dir)
    if not smali_dir.exists():
        raise SystemExit(f'not found: {smali_dir}')
    src = Path('tools/modmenu')
    if not src.exists():
        raise SystemExit('tools/modmenu not found')
    package_dir = copy_assets(src, smali_dir, force=True)
    print('copied', len(list(package_dir.glob('*.smali'))), 'smali files')
    fixed = rewrite_inner_invoke(smali_dir)
    print('inner calls fixed:', fixed)
    fields, body = inject_methods()
    modmenu = package_dir / 'ModMenu.smali'
    text = modmenu.read_text()
    if text.count('.field public static inputVal') == 0:
        text = text.replace('    .field private toggleView:Landroid/view/View;\n', '    .field private toggleView:Landroid/view/View;\n\n' + fields)
    text = text.replace('    .method private static buildMenu()V\n    .locals 2\n\n    return-void\n.end method\n', body)
    modmenu.write_text(text)
    print('ModMenu injected:', text.count('.method'))
    target, changed = patch_runner_activity(smali_dir)
    print('patched RunnerActivity:', target, changed)
    problems = check_invoke_and_registers(smali_dir)
    if problems:
        print('PROBLEMS:')
        for p in problems:
            print(' ', p)
        raise SystemExit(1)
    print('all invocations and registers ok')


if __name__ == '__main__':
    main()

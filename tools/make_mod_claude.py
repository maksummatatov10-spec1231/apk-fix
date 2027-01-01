#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Claude 1.261230.19 mod generator.

Applies verified reverse-engineered patches + installs the v2 Russian mod menu:
  * Internal settings bubble forced ON (i96/g -> Q default TRUE)
  * Force OkHttp engine forced ON (i96/g -> N default TRUE)
  * Telemetry hosts (Datadog/Sentry) neutralized by equal-length rewrite
  * ModMenu overlay launched from MainActivity.onCreate
  * Buttons: clear cache, app settings, internal settings hint, hide/show/toggle
  * Switches: hide bubble, keep menu focused
"""
import argparse
import re
import shutil
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check_modmenu_fields  # noqa: E402

TEMPLATE_DIR = Path('tools/modmenu')
M_L2D = 'Lcom/zyb/modmenu/ModMenu;->dp2dp(F)F'
M_DRAW = 'Lcom/zyb/modmenu/ModMenu;->dp2dp(I)I'


def must_replace(text, old, new, label):
    if old not in text:
        raise SystemExit('ANCHOR NOT FOUND: ' + label)
    return text.replace(old, new, 1)


def strip_hz_methods(text):
    """Replace game-specific method bodies with safe stubs by signature."""
    stubs = {
        '.method public static getCoins()I':
            '.method public static getCoins()I\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method\n',
        '.method public static setCoins(I)V':
            '.method public static setCoins(I)V\n    .locals 0\n\n    return-void\n.end method\n',
        '.method public static setAllStars(I)V':
            '.method public static setAllStars(I)V\n    .locals 0\n\n    return-void\n.end method\n',
        '.method public static refresh()V':
            '.method public static refresh()V\n    .locals 2\n\n    sget-object v0, Lcom/zyb/modmenu/ModMenu;->coinText:Landroid/widget/TextView;\n\n    if-nez v0, :cond_0\n\n    const-string v1, "Claude MOD | Internal: ON"\n\n    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V\n\n    :cond_0\n    return-void\n.end method\n',
    }
    for sig, body in stubs.items():
        assert sig in text, 'missing stub target ' + sig
        start = text.index(sig)
        end = text.index('.end method\n', start) + len('.end method\n')
        text = text[:start] + body + text[end:]
    return text


def button(label, vid):
    return '\n'.join([
        '    const-string v4, "%s"' % label, '',
        '    const/16 v5, 0x%x' % vid, '',
        '    invoke-static {v0, v4, v5, v6}, Lcom/zyb/modmenu/ModMenu;->btn(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;', '',
        '    move-result-object v4', '',
        '    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V', '',
    ])


def toggle(label, vid, checked):
    return '\n'.join([
        '    const-string v4, "%s"' % label, '',
        '    const/16 v5, 0x%x' % vid, '',
        '    const/4 v7, 0x%d' % (1 if checked else 0), '',
        '    invoke-static {v0, v4, v5, v7, v6}, Lcom/zyb/modmenu/ModMenu;->sw(Landroid/content/Context;Ljava/lang/CharSequence;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;', '',
        '    move-result-object v4', '',
        '    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V', '',
    ])


ACTION_CODE = r'''
.method public static toast(Ljava/lang/CharSequence;)V
    .locals 2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static clearDir(Ljava/io/File;)V
    .locals 3

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_del

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_del

    const/4 v1, 0x0

    :loop
    array-length v2, v0

    if-ge v1, v2, :cond_end

    aget-object v2, v0, v1

    invoke-static {v2}, Lcom/zyb/modmenu/ModMenu;->clearDir(Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :loop

    :cond_end
    :cond_del
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public static actionClick(I)V
    .locals 3

    const/16 v0, 0x1

    if-ne p0, v0, :cond_2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->clearDir(Ljava/io/File;)V

    const-string v1, "\u041a\u044d\u0448 \u043e\u0447\u0438\u0449\u0435\u043d"

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    const/16 v0, 0x2

    if-ne p0, v0, :cond_3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "package:com.anthropic.claude"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    sget-object v2, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;

    invoke-virtual {v2, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_3
    const/16 v0, 0x3

    if-ne p0, v0, :cond_4

    const-string v0, "\u041b\u0438\u043c\u0438\u0442\u044b \u0438 Max \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u044e\u0442\u0441\u044f \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 (Play Integrity), \u0432 \u0430\u043f\u043a\u0435 \u0438\u0445 \u043d\u0435\u0442"

    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->toast(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    const/16 v0, 0x4

    if-ne p0, v0, :cond_5

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hide()V

    return-void

    :cond_5
    const/16 v0, 0x5

    if-ne p0, v0, :cond_6

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->show()V

    return-void

    :cond_6
    const/16 v0, 0x21

    if-ne p0, v0, :cond_end

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->toggleMenu()V

    :cond_end
    return-void
.end method

.method public static actionToggle(IZ)V
    .locals 2

    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->bubble:Landroid/widget/TextView;

    if-nez v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_show

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_show
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2
    const/4 v0, 0x2

    if-ne p0, v0, :cond_end

    invoke-static {p1}, Lcom/zyb/modmenu/ModMenu;->focusable(Z)V

    :cond_end
    return-void
.end method
'''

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


def force_flag_in_constructor(text, field):
    anchor = '    iput-object v0, p0, Li96/g;->%s:Li96/f;\n' % field
    text = must_replace(text, anchor, anchor, 'holder field ' + field)
    inject = anchor + '''
    iget-object v2, p0, Li96/g;->%s:Li96/f;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v2, Li96/f;->C:Ljava/lang/Object;

    iput-object v3, v2, Li96/f;->J:Ljava/lang/Object;

    const/4 v4, 0x1

    iput-boolean v4, v2, Li96/f;->K:Z
''' % field
    text = text.replace(anchor, inject, 1)
    # constructor uses up to v6; bump .locals to be safe
    m = re.search(r'(\.method public constructor <init>\(Li95/p;Li68/bm;Lf24/wf;\)V\n    \.locals )(\d+)', text)
    if not m:
        raise SystemExit('holder constructor anchor not found')
    cur = int(m.group(2))
    if cur < 7:
        text = text[:m.start(2)] + '7' + text[m.end(2):]
    return text


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--smali-dir', help='apktool decoded root (contains smali*, AndroidManifest.xml)')
    ap.add_argument('--menu-only', help='write ONLY com/zyb/modmenu/*.smali into this root (fast path)')
    args = ap.parse_args()
    if args.menu_only:
        root = Path(args.menu_only)
        pkg = root / 'smali' / 'com/zyb/modmenu'
        pkg.mkdir(parents=True, exist_ok=True)
        for src_file in sorted(list(TEMPLATE_DIR.glob('*.smali')) + list(TEMPLATE_DIR.glob('*.smali.tmpl'))):
            name = src_file.name[:-5] if src_file.name.endswith('.tmpl') else src_file.name
            text = src_file.read_text()
            if name == 'ModMenu.smali':
                btns = '\n'.join([
                    button('Очистить кэш', 0x1),
                    button('Настройки приложения', 0x2),
                    button('О лимитах и подписке', 0x3),
                    button('Скрыть меню', 0x4),
                    button('Показать меню', 0x5),
                ])
                togs = '\n'.join([
                    toggle('Скрыть бабл', 0x1, False),
                    toggle('Удерживать меню', 0x2, False),
                ])
                text = (text.replace('__APP_NAME__', 'Claude')
                            .replace('__BUTTONS__', btns)
                            .replace('__TOGGLES__', togs))
                text = strip_hz_methods(text)
                text = text.rstrip() + '\n' + ACTION_CODE
            elif name in ('ModMenu$1.smali', 'ModMenu$3.smali'):
                continue
            (pkg / name).write_text(text)
        (pkg / 'ModMenu$1.smali').write_text(NEW_LISTENER_1)
        (pkg / 'ModMenu$3.smali').write_text(NEW_LISTENER_3)
        probs = check_modmenu_fields.verify(str(pkg))
        if probs:
            for x in probs: print('FAIL', x)
            raise SystemExit('menu-only check failed')
        (root / 'apktool.yml').write_text(
            'apkFileName: menu.apk\n'
            'compressionType: false\n'
            'doNotCompress: []\n'
            'isFrameworkApk: false\n'
            'packageInfo: null\n'
            'sdkInfo: null\n'
            'sparseResources: false\n'
            'unknownFiles: {}\n'
            'usesFramework: null\n'
            'version: 3.1.0\n'
            'versionInfo: null\n')
        print('menu-only kit ready:', len(list(pkg.glob('*.smali'))), 'classes')
        return
    if not args.smali_dir:
        raise SystemExit('provide --smali-dir or --menu-only')
    root = Path(args.smali_dir)
    smali_dirs = sorted(d for d in root.glob('smali*') if d.is_dir())
    if not smali_dirs:
        raise SystemExit('no smali dirs in ' + str(root))
    target = smali_dirs[0]

    def find_smali(rel):
        hits = [d / rel for d in smali_dirs if (d / rel).exists()]
        if len(hits) != 1:
            raise SystemExit('expected 1 %s, got %d' % (rel, len(hits)))
        return hits[0]

    # 1) copy mod-menu kit
    pkg = target / 'com/zyb/modmenu'
    pkg.mkdir(parents=True, exist_ok=True)
    for src_file in sorted(list(TEMPLATE_DIR.glob('*.smali')) + list(TEMPLATE_DIR.glob('*.smali.tmpl'))):
        name = src_file.name[:-5] if src_file.name.endswith('.tmpl') else src_file.name
        text = src_file.read_text()
        if name == 'ModMenu.smali':
            btns = '\n'.join([
                button('Очистить кэш', 0x1),
                button('Настройки приложения', 0x2),
                button('О лимитах и подписке', 0x3),
                button('Скрыть меню', 0x4),
                button('Показать меню', 0x5),
            ])
            togs = '\n'.join([
                toggle('Скрыть бабл', 0x1, False),
                toggle('Удерживать меню', 0x2, False),
            ])
            text = (text.replace('__APP_NAME__', 'Claude')
                        .replace('__BUTTONS__', btns)
                        .replace('__TOGGLES__', togs))
            text = strip_hz_methods(text)
            text = text.rstrip() + '\n' + ACTION_CODE
        elif name in ('ModMenu$1.smali', 'ModMenu$3.smali'):
            continue
        (pkg / name).write_text(text)
    (pkg / 'ModMenu$1.smali').write_text(NEW_LISTENER_1)
    (pkg / 'ModMenu$3.smali').write_text(NEW_LISTENER_3)

    # 2) fix inner dp2dp references
    for smali in root.rglob('*.smali'):
        text = smali.read_text()
        if 'ModMenu$' not in text:
            continue
        new = re.sub(r'Lcom/zyb/modmenu/ModMenu;->dp2dp\((F|I)\)\1',
                     lambda m: M_L2D if m.group(1) == 'F' else M_DRAW, text)
        if new != text:
            smali.write_text(new)

    # 3) force internal settings + okhttp flags on in i96/g
    holder = find_smali('i96/g.smali')
    htext = holder.read_text()
    htext = force_flag_in_constructor(htext, 'N')
    htext = force_flag_in_constructor(htext, 'Q')
    holder.write_text(htext)
    # Li96/f;->C is declared final; drop final so the holder can override its default
    prop = find_smali('i96/f.smali')
    ptext = prop.read_text()
    ptext = must_replace(ptext, '.field public final C:Ljava/lang/Object;',
                         '.field public C:Ljava/lang/Object;', 'i96/f C field')
    prop.write_text(ptext)
    print('forced internalSettingsBubbleEnabled + forceOkHttp')

    # 4) hook MainActivity.onCreate
    main = find_smali('com/anthropic/claude/mainactivity/MainActivity.smali')
    mtext = main.read_text()
    anchor = '    move-object/from16 v1, p0\n'
    mtext = must_replace(mtext, anchor, anchor + '\n    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->start(Landroid/app/Activity;)V\n',
                         'MainActivity.onCreate')
    main.write_text(mtext)
    print('hooked MainActivity.onCreate')

    # 5) neutralize telemetry endpoints (equal-length MUTF-8 literal rewrite)
    replacements = [
        ('browser-intake-us5-datadoghq.com', '0' * len('browser-intake-us5-datadoghq.com')),
        ('o0.ingest.sentry.io', '0' * len('o0.ingest.sentry.io')),
        ('docs.sentry.io', '0' * len('docs.sentry.io')),
    ]
    changed = 0
    for smali in root.rglob('*.smali'):
        text = smali.read_text()
        new = text
        for a, b in replacements:
            new = new.replace(a, b)
        if new != text:
            smali.write_text(new)
            changed += 1
    print('telemetry literals neutralized in', changed, 'files')

    # 6) cross-reference check
    probs = check_modmenu_fields.verify(str(pkg))
    if probs:
        for p in probs:
            print('FAIL', p)
        raise SystemExit('%d modmenu reference problem(s)' % len(probs))
    print('modmenu field/method declarations ok')


if __name__ == '__main__':
    main()

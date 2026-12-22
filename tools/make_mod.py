#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Generate Hello Zombie mod-menu smali and patch the apktool-decoded tree."""
import os, sys, shutil

import argparse
_ap = argparse.ArgumentParser()
_ap.add_argument('--apktool-out', default='/tmp/hz/apktool_out')
_ap.add_argument('--work', default='/tmp/hz/mod_out')
_args = _ap.parse_args()
SRC = _args.apktool_out
DST = _args.work

def w(path, text):
    p = os.path.join(DST, path)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, 'w', encoding='utf-8') as f:
        f.write(text)

def patch(path, old, new, count=1):
    p = os.path.join(DST, path)
    s = open(p, encoding='utf-8').read()
    if old not in s:
        raise SystemExit('PATCH TARGET NOT FOUND in %s:\n%r' % (path, old[:200]))
    s = s.replace(old, new, count)
    open(p, 'w', encoding='utf-8').write(s)

# ---------------- copy tree ----------------
if os.path.exists(DST):
    shutil.rmtree(DST)
shutil.copytree(SRC, DST)

def button(label, vid, field=None):
    """Compact rounded button rendered by ModMenu.btn() helper."""
    s = []
    s.append('    const-string v4, "%s"' % label)
    s.append('')
    s.append('    const/16 v5, 0x%x' % vid)
    s.append('')
    s.append('    invoke-static {v0, v4, v5, v6}, Lcom/zyb/modmenu/ModMenu;->btn(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;')
    s.append('')
    s.append('    move-result-object v4')
    s.append('')
    if field:
        s.append('    sput-object v4, Lcom/zyb/modmenu/ModMenu;->%s:Landroid/widget/Button;' % field)
        s.append('')
    s.append('    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V')
    s.append('')
    return '\n'.join(s)


def toggle(label, vid, checked, field=None, bool_field=None):
    """iOS-style switch rendered by ModMenu.sw() helper (listener v6 = $3)."""
    s = []
    s.append('    const-string v4, "%s"' % label)
    s.append('')
    s.append('    const/16 v5, 0x%x' % vid)
    s.append('')
    s.append('    const/4 v7, 0x%d' % (1 if checked else 0))
    s.append('')
    s.append('    invoke-static {v0, v4, v5, v7, v6}, Lcom/zyb/modmenu/ModMenu;->sw(Landroid/content/Context;Ljava/lang/CharSequence;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;')
    s.append('')
    s.append('    move-result-object v4')
    s.append('')
    if field:
        s.append('    sput-object v4, Lcom/zyb/modmenu/ModMenu;->%s:Landroid/widget/Switch;' % field)
        s.append('')
    if bool_field and checked:
        s.append('    const/4 v3, 0x1')
        s.append('')
        s.append('    sput-boolean v3, Lcom/zyb/modmenu/ModMenu;->%s:Z' % bool_field)
        s.append('')
    s.append('    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V')
    s.append('')
    return '\n'.join(s)

TMPL_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'modmenu')

def rd(name):
    return open(os.path.join(TMPL_DIR, name), encoding='utf-8').read()


btns = []
btns.append(button('\\u0423\\u0441\\u0442\\u0430\\u043d\\u043e\\u0432\\u0438\\u0442\\u044c \\u043c\\u043e\\u043d\\u0435\\u0442\\u044b', 0xb))
btns.append(button('+10000', 0x2))
btns.append(button('\\u041c\\u0430\\u043a\\u0441. \\u043c\\u043e\\u043d\\u0435\\u0442\\u044b', 0x3))
btns.append(button('\\u0412\\u0441\\u0435 \\u0437\\u0432\\u0451\\u0437\\u0434\\u044b = 3', 0x6))
btns.append(button('\\u0421\\u043a\\u0440\\u044b\\u0442\\u044c', 0x7))

togs = []
togs.append(toggle('\\u041f\\u043e\\u0434\\u0441\\u043a\\u0430\\u0437\\u043a\\u0438 \\u0431\\u0435\\u0441\\u043f\\u043b\\u0430\\u0442\\u043d\\u043e', 0x4, True, field='swHint', bool_field='freeHints'))
togs.append(toggle('\\u0420\\u0435\\u043a\\u043b\\u0430\\u043c\\u0430 \\u0432\\u044b\\u043a\\u043b', 0x5, True, field='swAds', bool_field='adsDisabled'))

MODMENU = rd('ModMenu.smali.tmpl').replace('__APP_NAME__', 'Hello Zombie').replace('__BUTTONS__', '\n'.join(btns)).replace('__TOGGLES__', '\n'.join(togs))
CLICK = rd('ModMenu$1.smali')
DRAG = rd('ModMenu$2.smali')
SERVICE = rd('ModMenuService.smali')
RECHECK = rd('ModMenu$5.smali')
REFRESH_RUNNABLE = rd('ModMenu$4.smali')
UI_RUNNABLE = rd('ModMenu$6.smali')
TOGGLE_LISTENER = rd('ModMenu$3.smali')
FOCUS_LISTENER = rd('ModMenu$7.smali')

w('smali/com/zyb/modmenu/ModMenu.smali', MODMENU)
w('smali/com/zyb/modmenu/ModMenuService.smali', SERVICE)
w('smali/com/zyb/modmenu/ModMenu$1.smali', CLICK)
w('smali/com/zyb/modmenu/ModMenu$2.smali', DRAG)
w('smali/com/zyb/modmenu/ModMenu$4.smali', REFRESH_RUNNABLE)
w('smali/com/zyb/modmenu/ModMenu$5.smali', RECHECK)
w('smali/com/zyb/modmenu/ModMenu$6.smali', UI_RUNNABLE)
w('smali/com/zyb/modmenu/ModMenu$3.smali', TOGGLE_LISTENER)
w('smali/com/zyb/modmenu/ModMenu$7.smali', FOCUS_LISTENER)

# ---------------- patch HelloZombieGame.create ----------------
patch('smali/com/zyb/loveball/HelloZombieGame.smali',
'''    .locals 4

    .line 62
    invoke-static {}, Lcom/zyb/loveball/assets/Configuration;->prepare()V''',
'''    .locals 4

    sget-object v0, Lcom/badlogic/gdx/Gdx;->app:Lcom/badlogic/gdx/Application;

    if-eqz v0, :cond_mod_start

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->start(Landroid/app/Activity;)V

    :cond_mod_start

    .line 62
    invoke-static {}, Lcom/zyb/loveball/assets/Configuration;->prepare()V''')

# ---------------- patch GamePanel.hint (hints reusable) ----------------
patch('smali/com/zyb/loveball/GamePanel.smali',
'''    invoke-virtual {v0}, Lcom/zyb/loveball/objects/Hint;->hint()V

    const/4 v0, 0x1

    .line 596
    sput-boolean v0, Lcom/zyb/loveball/GameInfo;->hint:Z

    const/4 v0, 0x0''',
'''    invoke-virtual {v0}, Lcom/zyb/loveball/objects/Hint;->hint()V

    const/4 v0, 0x0''')

# ---------------- patch LevelData.getHintPrice ----------------
patch('smali/com/zyb/loveball/assets/LevelData.smali',
'''.method public getHintPrice()I
    .locals 1

    .line 199
    iget v0, p0, Lcom/zyb/loveball/assets/LevelData;->hintPrice:I

    return v0
.end method''',
'''.method public getHintPrice()I
    .locals 1

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->freeHints()Z

    move-result v0

    if-eqz v0, :cond_mod

    const/4 v0, 0x0

    return v0

    :cond_mod
    .line 199
    iget v0, p0, Lcom/zyb/loveball/assets/LevelData;->hintPrice:I

    return v0
.end method''')

# ---------------- append SettingData methods ----------------
p = os.path.join(DST, 'smali/com/zyb/loveball/assets/SettingData.smali')
s = open(p, encoding='utf-8').read()
s += r'''
.method public setAllStars(I)V
    .locals 1

    iget-object v0, p0, Lcom/zyb/loveball/assets/SettingData;->stars:[[I

    invoke-direct {p0, v0, p1}, Lcom/zyb/loveball/assets/SettingData;->fillStars([[II)V

    iget-object v0, p0, Lcom/zyb/loveball/assets/SettingData;->happyGlassStars:[[I

    invoke-direct {p0, v0, p1}, Lcom/zyb/loveball/assets/SettingData;->fillStars([[II)V

    invoke-static {}, Lcom/zyb/loveball/assets/Configuration;->saveData()V

    return-void
.end method

.method private fillStars([[II)V
    .locals 3

    const/4 v0, 0x0

    :goto_outer
    array-length v1, p1

    if-ge v0, v1, :cond_done

    const/4 v1, 0x0

    :goto_inner
    aget-object v2, p1, v0

    array-length v2, v2

    if-ge v1, v2, :cond_inner

    aget-object v2, p1, v0

    aput p2, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_inner

    :cond_inner
    add-int/lit8 v0, v0, 0x1

    goto :goto_outer

    :cond_done
    return-void
.end method
'''
open(p, 'w', encoding='utf-8').write(s)

# make the existing setCoin() persist the value
patch('smali/com/zyb/loveball/assets/SettingData.smali',
'''.method public setCoin(I)V
    .locals 0

    .line 619
    iput p1, p0, Lcom/zyb/loveball/assets/SettingData;->coin:I

    return-void
.end method''',
'''.method public setCoin(I)V
    .locals 1

    .line 619
    iput p1, p0, Lcom/zyb/loveball/assets/SettingData;->coin:I

    invoke-static {}, Lcom/zyb/loveball/assets/Configuration;->saveData()V

    return-void
.end method''')

# ---------------- patch DoodleAds ----------------
ADGUARD = '''    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->adsDisabled()Z

    move-result v0

    if-eqz v0, :cond_mod_0

%(body)s
    :cond_mod_0
'''

def guard_void(body):
    return ADGUARD % {'body': body}

def guard_boolfalse():
    return '''    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->adsDisabled()Z

    move-result v0

    if-eqz v0, :cond_mod_0

    const/4 v0, 0x0

    return v0

    :cond_mod_0
'''

# showBanner(Z)V
patch('smali/com/doodlemobile/helper/DoodleAds.smali',
'''.method public static showBanner(Z)V
    .locals 1

    .line 317''',
'''.method public static showBanner(Z)V
    .locals 1

''' + guard_void('    return-void') + '''
    .line 317''')

# showInterstitial()V
patch('smali/com/doodlemobile/helper/DoodleAds.smali',
'''.method public static showInterstitial()V
    .locals 1

    .line 401''',
'''.method public static showInterstitial()V
    .locals 1

''' + guard_void('    return-void') + '''
    .line 401''')

# showInterstitial(J)V
patch('smali/com/doodlemobile/helper/DoodleAds.smali',
'''.method public static showInterstitial(J)V
    .locals 1

    .line 409''',
'''.method public static showInterstitial(J)V
    .locals 1

''' + guard_void('    return-void') + '''
    .line 409''')

# showInterstitial(Ljava/lang/String;)V
patch('smali/com/doodlemobile/helper/DoodleAds.smali',
'''.method public static showInterstitial(Ljava/lang/String;)V
    .locals 1

    .line 417''',
'''.method public static showInterstitial(Ljava/lang/String;)V
    .locals 1

''' + guard_void('    return-void') + '''
    .line 417''')

# hasInterstitialAdsReady()Z
patch('smali/com/doodlemobile/helper/DoodleAds.smali',
'''.method public static hasInterstitialAdsReady()Z
    .locals 1

    .line 308''',
'''.method public static hasInterstitialAdsReady()Z
    .locals 1

''' + guard_boolfalse() + '''
    .line 308''')

# isBannerLoaded()Z
patch('smali/com/doodlemobile/helper/DoodleAds.smali',
'''.method public static isBannerLoaded()Z
    .locals 1

    .line 333''',
'''.method public static isBannerLoaded()Z
    .locals 1

''' + guard_boolfalse() + '''
    .line 333''')

# isBannerShowing()Z
patch('smali/com/doodlemobile/helper/DoodleAds.smali',
'''.method public static isBannerShowing()Z
    .locals 1

    .line 351''',
'''.method public static isBannerShowing()Z
    .locals 1

''' + guard_boolfalse() + '''
    .line 351''')

print('OK: smali generated at', DST)

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import check_modmenu_fields
_probs = check_modmenu_fields.verify(os.path.join(DST, 'smali/com/zyb/modmenu'))
for _p in _probs:
    print('FAIL', _p)
if _probs:
    raise SystemExit('check_modmenu_fields: %d problem(s)' % len(_probs))
print('modmenu field/method declarations ok')

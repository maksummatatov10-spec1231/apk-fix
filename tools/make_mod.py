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
    s = []
    s.append('    new-instance v4, Landroid/widget/Button;')
    s.append('')
    s.append('    invoke-direct {v4, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V')
    s.append('')
    s.append('    const-string v5, "%s"' % label)
    s.append('')
    s.append('    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V')
    s.append('')
    if field:
        s.append('    sput-object v4, Lcom/zyb/modmenu/ModMenu;->%s:Landroid/widget/Button;' % field)
        s.append('')
    s.append('    const/16 v5, 0x%x' % vid)
    s.append('')
    s.append('    invoke-virtual {v4, v5}, Landroid/widget/Button;->setId(I)V')
    s.append('')
    s.append('    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V')
    s.append('')
    s.append('    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V')
    s.append('')
    return '\n'.join(s)

TMPL_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'modmenu')

def rd(name):
    return open(os.path.join(TMPL_DIR, name), encoding='utf-8').read()


btns = []
btns.append(button('\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043c\u043e\u043d\u0435\u0442\u044b', 0xb))
btns.append(button('+10000', 0x2))
btns.append(button('\u041c\u0430\u043a\u0441. \u043c\u043e\u043d\u0435\u0442\u044b', 0x3))
btns.append(button('', 0x4, field='hintBtn'))
btns.append(button('', 0x5, field='adsBtn'))
btns.append(button('\u0412\u0441\u0435 \u0437\u0432\u0451\u0437\u0434\u044b = 3', 0x6))
btns.append(button('\u0421\u043a\u0440\u044b\u0442\u044c', 0x7))

MODMENU = rd('ModMenu.smali.tmpl').replace('__BUTTONS__', '\n'.join(btns))
CLICK = rd('ModMenu$1.smali')
DRAG = rd('ModMenu$2.smali')
SERVICE = rd('ModMenuService.smali')
RECHECK = rd('ModMenu$5.smali')
REFRESH_RUNNABLE = rd('ModMenu$4.smali')
UI_RUNNABLE = rd('ModMenu$6.smali')

w('smali/com/zyb/modmenu/ModMenu.smali', MODMENU)
w('smali/com/zyb/modmenu/ModMenuService.smali', SERVICE)
w('smali/com/zyb/modmenu/ModMenu$1.smali', CLICK)
w('smali/com/zyb/modmenu/ModMenu$2.smali', DRAG)
w('smali/com/zyb/modmenu/ModMenu$4.smali', REFRESH_RUNNABLE)
w('smali/com/zyb/modmenu/ModMenu$5.smali', RECHECK)
w('smali/com/zyb/modmenu/ModMenu$6.smali', UI_RUNNABLE)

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

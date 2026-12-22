#!/usr/bin/env python3
"""Generate the Deltarune mod-menu smali and patch the apktool tree.

Architecture mirrors the Hello Zombie mod (floating bubble + compact panel
+ Switch toggles + working keyboard) but the hooks talk to DELTARUNE saves:
filech* ini files (General section: name/hp/maxhp/gold/room/plot/...).

org.ini4j.Ini is ALREADY inside the game's classes.dex (IniBundle uses it),
so the save editor reuses it instead of writing an ini parser in smali.
"""
import os
import sys

SRC_TMPL = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'modmenu')


def die(msg):
    print('FATAL:', msg)
    sys.exit(1)


def main():
    if len(sys.argv) < 3:
        die('usage: make_mod_deltarune.py --apktool-out DIR --work DIR')
    args = dict(zip(sys.argv[1::2], sys.argv[2::2]))
    out = args.get('--apktool-out')
    work = args.get('--work')
    if not out or not work:
        die('need --apktool-out and --work')
    if not os.path.isdir(os.path.join(out, 'smali')):
        die('no smali/ in apktool-out (run apktool d first)')
    if not os.path.isfile(os.path.join(out, 'smali/org/hndteam/deltarune/RunnerActivity.smali')):
        die('RunnerActivity.smali not found -- is this the Deltarune tree?')

    if os.path.isdir(work):
        import shutil
        shutil.rmtree(work)
    import shutil
    shutil.copytree(out, work)

    def w(rel, text):
        p = os.path.join(work, rel)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        with open(p, 'w', encoding='utf-8') as f:
            f.write(text)

    # ---------- tiny helpers shared with the UI kit ----------
    btns = []
    togs = []

    def button(label, vid):
        return (
            '    const-string v4, "%s"\n\n'
            '    const/16 v5, 0x%x\n\n'
            '    invoke-static {v0, v4, v5, v6}, Lcom/zyb/modmenu/ModMenu;->btn(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;\n\n'
            '    move-result-object v4\n\n'
            '    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V\n\n'
        ) % (label, vid)

    def toggle(label, vid, checked):
        return (
            '    const-string v4, "%s"\n\n'
            '    const/16 v5, 0x%x\n\n'
            '    const/4 v7, 0x%d\n\n'
            '    invoke-static {v0, v4, v5, v7, v6}, Lcom/zyb/modmenu/ModMenu;->sw(Landroid/content/Context;Ljava/lang/CharSequence;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;\n\n'
            '    move-result-object v4\n\n'
            '    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V\n\n'
        ) % (label, vid, 1 if checked else 0)

    U = lambda s: ''.join('\\u%04x' % ord(c) for c in s)

    # ids: 0x10 hp-all, 0x11 gold+, 0x12 gold-max, 0x13 room, 0x14 name,
    #      0x15 plot, 0x16 fun, 0x20 apply-input, 0x7 hide, 0x21 bubble
    btns.append(button('%s' % U('HP макс (все)'), 0x10))
    btns.append(button('%s' % U('Деньги +10000'), 0x11))
    btns.append(button('%s' % U('Деньги макс'), 0x12))
    btns.append(button('%s' % U('Телепорт (комната из поля)'), 0x13))
    btns.append(button('%s' % U('Записать имя из поля'), 0x14))
    btns.append(button('%s' % U('Применить значение к полю выше'), 0x20))
    btns.append(button('%s' % U('Скрыть'), 0x7))
    togs.append(toggle('%s' % U('God mode (бессмертие)'), 0x30, False))
    togs.append(toggle('%s' % U('Макс. статы при сохранении'), 0x31, True))

    MODMENU = r'''
.class public Lcom/zyb/modmenu/ModMenu;
.super Ljava/lang/Object;
.source "ModMenu.java"


# static fields
.field public static bubble:Landroid/widget/TextView;

.field public static lastActivity:Landroid/app/Activity;

.field public static panel:Landroid/widget/LinearLayout;

.field public static params:Landroid/view/WindowManager$LayoutParams;

.field public static root:Landroid/widget/FrameLayout;

.field public static infoText:Landroid/widget/TextView;

.field public static input:Landroid/widget/EditText;

.field public static inputKey:Landroid/widget/EditText;

.field public static godMode:Z

.field public static maxStats:Z

.field public static wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    sput-object p0, Lcom/zyb/modmenu/ModMenu;->wm:Landroid/view/WindowManager;

    sput-object p1, Lcom/zyb/modmenu/ModMenu;->params:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method

.method public static start(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "MODMENU"

    const-string v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/zyb/modmenu/ModMenu$6;

    invoke-direct {v0, p0}, Lcom/zyb/modmenu/ModMenu$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static startUi(Landroid/app/Activity;)V
    .locals 5

    const-string v0, "MODMENU"

    const-string v1, "startUi"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;

    if-nez v0, :cond_have

    sput-object p0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;

    :cond_have
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_granted

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_granted

    const-string v1, "__NEED_PERMISSION__"

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/zyb/modmenu/ModMenu$5;

    invoke-direct {v2}, Lcom/zyb/modmenu/ModMenu$5;-><init>()V

    const-wide/16 v3, 0x1388

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_granted
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/zyb/modmenu/ModMenuService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const-string v0, "MODMENU"

    const-string v1, "service start requested"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int v0, p1

    return v0
.end method

.method public static dpf(Landroid/content/Context;I)I
    .locals 1

    int-to-float v0, p1

    invoke-static {p0, v0}, Lcom/zyb/modmenu/ModMenu;->dp(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method public static bg(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p0, p2}, Lcom/zyb/modmenu/ModMenu;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static btn(Landroid/content/Context;Ljava/lang/CharSequence;ILandroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 5

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    const v1, 0x33ffffff

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v1, v2}, Lcom/zyb/modmenu/ModMenu;->bg(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setId(I)V

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x8

    invoke-static {p0, v2}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static sw(Landroid/content/Context;Ljava/lang/CharSequence;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;
    .locals 5

    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextSize(F)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextColor(I)V

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v1}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/Switch;->setPadding(IIII)V

    invoke-virtual {v0, p3}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/Switch;->setId(I)V

    invoke-virtual {v0, p4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static buildUi(Landroid/content/Context;)V
    .locals 10

    move-object/from16 v0, p0

    const-string v1, "MODMENU"

    const-string v2, "buildUi"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/zyb/modmenu/ModMenu;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x12c

    invoke-static {v0, v5}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x8

    invoke-static {v0, v5}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/16 v5, 0x8

    invoke-static {v0, v5}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v5

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "#F012121E"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v0, v4, v5}, Lcom/zyb/modmenu/ModMenu;->bg(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0xc

    invoke-static {v0, v4}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "DELTARUNE \u2014 \u041c\u041e\u0414"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Lcom/zyb/modmenu/ModMenu$2;

    invoke-direct {v5}, Lcom/zyb/modmenu/ModMenu$2;-><init>()V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v4, Lcom/zyb/modmenu/ModMenu;->infoText:Landroid/widget/TextView;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const v5, -0x33000001

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v5, 0x0

    const/16 v6, 0x8

    invoke-static {v0, v6}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v5, v6, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    sput-object v4, Lcom/zyb/modmenu/ModMenu;->inputKey:Landroid/widget/EditText;

    const-string v5, "\u041a\u043b\u044e\u0447 (hp/gold/room/name/plot...)"

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    const v5, -0x44000001

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    const v5, 0x22ffffff

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v0, v5, v6}, Lcom/zyb/modmenu/ModMenu;->bg(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0xa

    invoke-static {v0, v5}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v5, Lcom/zyb/modmenu/ModMenu$7;

    invoke-direct {v5}, Lcom/zyb/modmenu/ModMenu$7;-><init>()V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    sput-object v4, Lcom/zyb/modmenu/ModMenu;->input:Landroid/widget/EditText;

    const-string v5, "\u0417\u043d\u0430\u0447\u0435\u043d\u0438\u0435"

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    const v5, -0x44000001

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    const v5, 0x22ffffff

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v0, v5, v6}, Lcom/zyb/modmenu/ModMenu;->bg(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0xa

    invoke-static {v0, v5}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v5, Lcom/zyb/modmenu/ModMenu$7;

    invoke-direct {v5}, Lcom/zyb/modmenu/ModMenu$7;-><init>()V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Lcom/zyb/modmenu/ModMenu$1;

    invoke-direct {v6}, Lcom/zyb/modmenu/ModMenu$1;-><init>()V

    __BUTTONS__

    new-instance v6, Lcom/zyb/modmenu/ModMenu$3;

    invoke-direct {v6}, Lcom/zyb/modmenu/ModMenu$3;-><init>()V

    __TOGGLES__

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/zyb/modmenu/ModMenu;->bubble:Landroid/widget/TextView;

    const-string v4, "MOD"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v4, "#D04A90D9"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v0, v4, v5}, Lcom/zyb/modmenu/ModMenu;->bg(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0x12

    invoke-static {v0, v4}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v5

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v5, v4, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v4, 0x800035

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v4, 0xc

    invoke-static {v0, v4}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    const/16 v4, 0x14

    invoke-static {v0, v4}, Lcom/zyb/modmenu/ModMenu;->dpf(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/zyb/modmenu/ModMenu$2;

    invoke-direct {v3}, Lcom/zyb/modmenu/ModMenu$2;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Lcom/zyb/modmenu/ModMenu$1;

    invoke-direct {v3}, Lcom/zyb/modmenu/ModMenu$1;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v3, 0x21

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setId(I)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->refresh()V

    return-void
.end method

.method public static toggleMenu()V
    .locals 2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_have

    return-void

    :cond_have
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_show

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hideKeyboard()V

    return-void

    :cond_show
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public static focusable(Z)V
    .locals 3

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->params:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_have

    return-void

    :cond_have
    if-eqz p0, :cond_off

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x9

    or-int/lit8 v1, v1, 0x20

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :cond_upd

    :cond_off
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x8

    and-int/lit8 v1, v1, -0x21

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :cond_upd
    :try_start_0
    sget-object v1, Lcom/zyb/modmenu/ModMenu;->wm:Landroid/view/WindowManager;

    sget-object v2, Lcom/zyb/modmenu/ModMenu;->root:Landroid/widget/FrameLayout;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static showKeyboard(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_have

    return-void

    :cond_have
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_end

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_end
    :catch_0
    return-void
.end method

.method public static hideKeyboard()V
    .locals 4

    :try_start_0
    sget-object v0, Lcom/zyb/modmenu/ModMenu;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_have

    return-void

    :cond_have
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_end

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_end
    :catch_0
    return-void
.end method

# ---------------- save editor (org.ini4j already in the dex) ----------------

# dir with save files: external files dir first, then internal files dir
.method public static saveDir()Ljava/io/File;
    .locals 3

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;

    if-eqz v0, :cond_int

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_int

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;)V

    return-object v2

    :cond_int
    if-eqz v0, :cond_null

    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    return-object v1

    :cond_null
    const/4 v1, 0x0

    return-object v1
.end method

# write key=value into the General section of every filech* save
.method public static saveSet(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->saveDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_have

    return-void

    :cond_have
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_arr

    return-void

    :cond_arr
    array-length v2, v1

    const/4 v3, 0x0

    :goto_loop
    if-ge v3, v2, :cond_done

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "filech"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_file

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_loop

    :cond_file
    :try_start_0
    new-instance v5, Lorg/ini4j/Ini;

    invoke-direct {v5, v4}, Lorg/ini4j/Ini;-><init>(Ljava/io/File;)V

    const-string v6, "General"

    invoke-virtual {v5, v6, p0, p1}, Lorg/ini4j/Ini;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v5}, Lorg/ini4j/Ini;->store()V

    const-string v5, "MODMENU"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "saveSet "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " -> "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_next

    :catch_0
    move-exception v4

    goto :cond_next

    :cond_done
    return-void
.end method

# read key from the first save that has it
.method public static saveGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->saveDir()Ljava/io/File;

    move-result-object v0

    const-string v8, ""

    if-nez v0, :cond_have

    return-object v8

    :cond_have
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_arr

    return-object v8

    :cond_arr
    array-length v2, v1

    const/4 v3, 0x0

    :goto_loop
    if-ge v3, v2, :cond_done

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "filech"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_file

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_loop

    :cond_file
    :try_start_0
    new-instance v5, Lorg/ini4j/Ini;

    invoke-direct {v5, v4}, Lorg/ini4j/Ini;-><init>(Ljava/io/File;)V

    const-string v6, "General"

    invoke-virtual {v5, v6}, Lorg/ini4j/Ini;->get(Ljava/lang/String;)Lorg/ini4j/Profile$Section;

    move-result-object v5

    if-eqz v5, :cond_next

    invoke-interface {v5, p0}, Lorg/ini4j/Profile$Section;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_next

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_next
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    :catch_0
    move-exception v4

    goto :cond_next

    :cond_done
    return-object v8
.end method

.method public static refresh()V
    .locals 7

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->infoText:Landroid/widget/TextView;

    if-nez v0, :cond_have

    return-void

    :cond_have
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HP: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "hp"

    invoke-static {v2}, Lcom/zyb/modmenu/ModMenu;->saveGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "   $: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "gold"

    invoke-static {v2}, Lcom/zyb/modmenu/ModMenu;->saveGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "   room: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "room"

    invoke-static {v2}, Lcom/zyb/modmenu/ModMenu;->saveGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static hide()V
    .locals 2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_done

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_done
    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hideKeyboard()V

    return-void
.end method

.method public static show()V
    .locals 2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_done
    return-void
.end method

.method public static inputVal()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->input:Landroid/widget/EditText;

    if-nez v0, :cond_have

    const-string v0, ""

    return-object v0

    :cond_have
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static inputKey()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->inputKey:Landroid/widget/EditText;

    if-nez v0, :cond_have

    const-string v0, ""

    return-object v0

    :cond_have
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
'''

    # patch the permission toast text
    MODMENU = MODMENU.replace('__NEED_PERMISSION__',
                              U('Разрешите отображение поверх других приложений'))

    MODMENU = MODMENU.replace('__BUTTONS__', '\n'.join(btns))
    MODMENU = MODMENU.replace('__TOGGLES__', '\n'.join(togs))

    CLICK = r'''
.class Lcom/zyb/modmenu/ModMenu$1;
.super Ljava/lang/Object;
.source "ModMenu.java"
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/16 v1, 0x21

    if-ne v0, v1, :cond_next0

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->toggleMenu()V

    goto/32 :goto_end

    :cond_next0
    const/16 v1, 0x10

    if-ne v0, v1, :cond_next1

    const-string v1, "hp"

    const-string v2, "999"

    invoke-static {v1, v2}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "maxhp"

    const-string v2, "999"

    invoke-static {v1, v2}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V

    goto/32 :goto_end

    :cond_next1
    const/16 v1, 0x11

    if-ne v0, v1, :cond_next2

    const-string v1, "gold"

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->saveGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :try_start_0
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x2710

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/32 :goto_end

    :cond_next2
    const/16 v1, 0x12

    if-ne v0, v1, :cond_next3

    const-string v1, "gold"

    const-string v2, "999999"

    invoke-static {v1, v2}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V

    goto/32 :goto_end

    :cond_next3
    const/16 v1, 0x13

    if-ne v0, v1, :cond_next4

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->inputVal()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_setroom

    goto/32 :goto_end

    :cond_setroom
    const-string v1, "room"

    invoke-static {v1, v2}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V

    goto/32 :goto_end

    :cond_next4
    const/16 v1, 0x14

    if-ne v0, v1, :cond_next5

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->inputVal()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_setname

    goto/32 :goto_end

    :cond_setname
    const-string v1, "name"

    invoke-static {v1, v2}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V

    goto/32 :goto_end

    :cond_next5
    const/16 v1, 0x20

    if-ne v0, v1, :cond_next6

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->inputKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_setkv

    goto/32 :goto_end

    :cond_setkv
    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->inputVal()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/zyb/modmenu/ModMenu;->saveSet(Ljava/lang/String;Ljava/lang/String;)V

    goto/32 :goto_end

    :cond_next6
    const/4 v1, 0x7

    if-ne v0, v1, :cond_end

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hide()V

    :catch_0
    :cond_end
    :goto_end
    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->refresh()V

    return-void
.end method
'''

    TOGGLE = r'''
.class Lcom/zyb/modmenu/ModMenu$3;
.super Ljava/lang/Object;
.source "ModMenu.java"
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getId()I

    move-result v0

    const/16 v1, 0x30

    if-ne v0, v1, :cond_max

    sput-boolean p2, Lcom/zyb/modmenu/ModMenu;->godMode:Z

    goto :goto_end

    :cond_max
    const/16 v1, 0x31

    if-ne v0, v1, :cond_end

    sput-boolean p2, Lcom/zyb/modmenu/ModMenu;->maxStats:Z

    :cond_end
    :goto_end
    return-void
.end method
'''

    # $2 drag, $4 refresh runnable, $5 recheck, $6 ui runnable, $7 focus --
    # identical to the Hello Zombie kit: copy them straight from the template dir.
    def rd(name):
        return open(os.path.join(SRC_TMPL, name), encoding='utf-8').read()

    DRAG = rd('ModMenu$2.smali')
    RERUN = rd('ModMenu$4.smali')
    RECHECK = rd('ModMenu$5.smali')
    UIRUN = rd('ModMenu$6.smali')
    FOCUS = rd('ModMenu$7.smali')
    SERVICE = rd('ModMenuService.smali')

    w('smali/com/zyb/modmenu/ModMenu.smali', MODMENU)
    w('smali/com/zyb/modmenu/ModMenu$1.smali', CLICK)
    w('smali/com/zyb/modmenu/ModMenu$2.smali', DRAG)
    w('smali/com/zyb/modmenu/ModMenu$3.smali', TOGGLE)
    w('smali/com/zyb/modmenu/ModMenu$4.smali', RERUN)
    w('smali/com/zyb/modmenu/ModMenu$5.smali', RECHECK)
    w('smali/com/zyb/modmenu/ModMenu$6.smali', UIRUN)
    w('smali/com/zyb/modmenu/ModMenu$7.smali', FOCUS)
    w('smali/com/zyb/modmenu/ModMenuService.smali', SERVICE)

    # ---------- patch RunnerActivity.onCreate: ModMenu.start(this) ----------
    rp = os.path.join(work, 'smali/org/hndteam/deltarune/RunnerActivity.smali')
    src = open(rp, encoding='utf-8').read()
    if 'Lcom/zyb/modmenu/ModMenu;->start' in src:
        print('RunnerActivity already patched')
    else:
        needle = 'Lcom/yoyogames/runner/RunnerJNILib;->Init'
        idx = src.find(needle)
        if idx < 0:
            die('RunnerJNILib;->Init call not found in RunnerActivity')
        # insert right after the END of that invoke line
        line_end = src.find('\n', idx)
        inject = ('\n\n    invoke-static {p0}, Lcom/zyb/modmenu/ModMenu;->start(Landroid/app/Activity;)V')
        src = src[:line_end] + inject + src[line_end:]
        open(rp, 'w', encoding='utf-8').write(src)
        print('RunnerActivity patched at', idx)

    print('OK: deltarune mod smali generated at', work)


if __name__ == '__main__':
    main()

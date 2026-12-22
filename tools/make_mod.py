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

# ---------------- ModMenu.smali ----------------
MODMENU = r'''.class public Lcom/zyb/modmenu/ModMenu;
.super Ljava/lang/Object;
.source "ModMenu.java"


# static fields
# public, а не private: внутренние классы ModMenu$1..$4 обращаются к этим
# полям напрямую. javac сгенерировал бы для этого синтетические методы
# access$xxx, но у нас smali пишется руками, а Dalvik проверяет доступ строго:
# private поле из другого класса -> IllegalAccessError на старте.
.field public static adsDisabled:Z

.field public static freeHints:Z

.field public static root:Landroid/widget/FrameLayout;

.field public static panel:Landroid/widget/LinearLayout;

.field public static reopen:Landroid/widget/TextView;

.field public static coinText:Landroid/widget/TextView;

.field public static hintBtn:Landroid/widget/Button;

.field public static adsBtn:Landroid/widget/Button;

.field public static input:Landroid/widget/EditText;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/zyb/modmenu/ModMenu;->adsDisabled:Z

    sput-boolean v0, Lcom/zyb/modmenu/ModMenu;->freeHints:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adsDisabled()Z
    .locals 1

    sget-boolean v0, Lcom/zyb/modmenu/ModMenu;->adsDisabled:Z

    return v0
.end method

.method public static freeHints()Z
    .locals 1

    sget-boolean v0, Lcom/zyb/modmenu/ModMenu;->freeHints:Z

    return v0
.end method

.method public static setAdsDisabled(Z)V
    .locals 0

    sput-boolean p0, Lcom/zyb/modmenu/ModMenu;->adsDisabled:Z

    return-void
.end method

.method public static setFreeHints(Z)V
    .locals 0

    sput-boolean p0, Lcom/zyb/modmenu/ModMenu;->freeHints:Z

    return-void
.end method

.method public static getCoins()I
    .locals 1

    sget-object v0, Lcom/zyb/loveball/assets/Configuration;->settingData:Lcom/zyb/loveball/assets/SettingData;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/zyb/loveball/assets/SettingData;->getCoin()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static setCoins(I)V
    .locals 1

    sget-object v0, Lcom/zyb/loveball/assets/Configuration;->settingData:Lcom/zyb/loveball/assets/SettingData;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/zyb/loveball/assets/SettingData;->setCoin(I)V

    :cond_0
    return-void
.end method

.method public static setAllStars(I)V
    .locals 1

    sget-object v0, Lcom/zyb/loveball/assets/Configuration;->settingData:Lcom/zyb/loveball/assets/SettingData;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/zyb/loveball/assets/SettingData;->setAllStars(I)V

    :cond_0
    return-void
.end method

.method public static start(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "MODMENU"

    const-string v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/zyb/modmenu/ModMenu$3;

    invoke-direct {v0, p0}, Lcom/zyb/modmenu/ModMenu$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static show()V
    .locals 2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    sget-object v0, Lcom/zyb/modmenu/ModMenu;->reopen:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public static hide()V
    .locals 2

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    sget-object v0, Lcom/zyb/modmenu/ModMenu;->reopen:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public static refresh()V
    # Needs v0, v1 and v2 (coin text: StringBuilder + int arg), so 3 locals.
    .locals 3

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->coinText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041c\u043e\u043d\u0435\u0442\u044b: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->getCoins()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    sget-object v0, Lcom/zyb/modmenu/ModMenu;->hintBtn:Landroid/widget/Button;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->freeHints()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "\u041f\u043e\u0434\u0441\u043a\u0430\u0437\u043a\u0438: \u0432\u043a\u043b (\u0431\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u043e)"

    goto :goto_0

    :cond_2
    const-string v1, "\u041f\u043e\u0434\u0441\u043a\u0430\u0437\u043a\u0438: \u0432\u044b\u043a\u043b"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    sget-object v0, Lcom/zyb/modmenu/ModMenu;->adsBtn:Landroid/widget/Button;

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->adsDisabled()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "\u0420\u0435\u043a\u043b\u0430\u043c\u0430: \u0432\u044b\u043a\u043b"

    goto :goto_1

    :cond_4
    const-string v1, "\u0420\u0435\u043a\u043b\u0430\u043c\u0430: \u0432\u043a\u043b"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method
'''

# ---------------- ModMenu$1 (click listener) ----------------
CLICK = r'''.class Lcom/zyb/modmenu/ModMenu$1;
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
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->getCoins()I

    move-result v1

    const/16 v2, 0x2710

    add-int/2addr v1, v2

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->setCoins(I)V

    goto/16 :goto_end

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    const v1, 0x98967f

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->setCoins(I)V

    goto/16 :goto_end

    :cond_3
    const/16 v1, 0xb

    if-ne v0, v1, :cond_4

    :try_start_0
    sget-object v1, Lcom/zyb/modmenu/ModMenu;->input:Landroid/widget/EditText;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->setCoins(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_end

    :cond_4
    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->freeHints()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->setFreeHints(Z)V

    goto/16 :goto_end

    :cond_6
    const/4 v1, 0x5

    if-ne v0, v1, :cond_7

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->adsDisabled()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->setAdsDisabled(Z)V

    goto/16 :goto_end

    :cond_7
    const/4 v1, 0x6

    if-ne v0, v1, :cond_8

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->setAllStars(I)V

    goto/16 :goto_end

    :cond_8
    const/4 v1, 0x7

    if-ne v0, v1, :cond_9

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->hide()V

    goto/16 :goto_end

    :cond_9
    const/16 v1, 0x8

    if-ne v0, v1, :cond_a

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->show()V

    goto/16 :goto_end

    :cond_a
    goto/16 :goto_end

    :cond_5
    :catch_0
    goto/16 :goto_end

    :goto_end
    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->refresh()V

    return-void
.end method
'''

# ---------------- ModMenu$2 (drag listener) ----------------
DRAG = r'''.class Lcom/zyb/modmenu/ModMenu$2;
.super Ljava/lang/Object;
.source "ModMenu.java"
.implements Landroid/view/View$OnTouchListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_move

    const/4 v0, 0x1

    return v0

    :cond_move
    sget-object v0, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_end

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_end
    const/4 v0, 0x1

    return v0
.end method
'''

# ---------------- ModMenu$3 (UI builder) ----------------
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

BUILD = r'''.class Lcom/zyb/modmenu/ModMenu$3;
.super Ljava/lang/Object;
.source "ModMenu.java"
.implements Ljava/lang/Runnable;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/zyb/modmenu/ModMenu$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    # v0/v1 — свободные регистры, дальше они всё равно перезаписываются.
    # В logcat будет видно, дошёл ли код до постройки меню.
    const-string v0, "MODMENU"

    const-string v1, "run: build view tree"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/zyb/modmenu/ModMenu$3;->val$activity:Landroid/app/Activity;

    sget-object v1, Lcom/zyb/modmenu/ModMenu;->root:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_build

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->show()V

    return-void

    :cond_build
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/zyb/modmenu/ModMenu;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/zyb/modmenu/ModMenu;->panel:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const v5, 0x08000033

    invoke-direct {v3, v4, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v5, 0x18

    iput v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/16 v5, 0x78

    iput v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "#EB0F0F14"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v5, 0x14

    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v6, Lcom/zyb/modmenu/ModMenu$1;

    invoke-direct {v6}, Lcom/zyb/modmenu/ModMenu$1;-><init>()V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "Hello Zombie \u2014 \u041c\u043e\u0434 \u043c\u0435\u043d\u044e"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0xa

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Lcom/zyb/modmenu/ModMenu$2;

    invoke-direct {v5}, Lcom/zyb/modmenu/ModMenu$2;-><init>()V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v4, Lcom/zyb/modmenu/ModMenu;->coinText:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u041c\u043e\u043d\u0435\u0442\u044b: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->getCoins()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0xa

    const/16 v7, 0x6

    invoke-virtual {v4, v5, v7, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    sput-object v4, Lcom/zyb/modmenu/ModMenu;->input:Landroid/widget/EditText;

    const-string v5, "\u041a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e \u043c\u043e\u043d\u0435\u0442"

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

__BUTTONS__

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v4, Lcom/zyb/modmenu/ModMenu;->reopen:Landroid/widget/TextView;

    const-string v5, "\u041c\u041e\u0414"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v5, "#B40078C8"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/16 v5, 0x10

    const/16 v7, 0x8

    invoke-virtual {v4, v5, v7, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    const v7, 0x08000033

    invoke-direct {v3, v5, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v5, 0xa

    iput v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/16 v5, 0xa

    iput v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setId(I)V

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "MODMENU"

    const-string v6, "view attached"

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->refresh()V

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/zyb/modmenu/ModMenu$4;

    invoke-direct {v4}, Lcom/zyb/modmenu/ModMenu$4;-><init>()V

    const-wide/16 v5, 0x5dc

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
'''

btns = []
btns.append(button('\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043c\u043e\u043d\u0435\u0442\u044b', 0xb))
btns.append(button('+10000', 0x2))
btns.append(button('\u041c\u0430\u043a\u0441. \u043c\u043e\u043d\u0435\u0442\u044b', 0x3))
btns.append(button('', 0x4, field='hintBtn'))
btns.append(button('', 0x5, field='adsBtn'))
btns.append(button('\u0412\u0441\u0435 \u0437\u0432\u0451\u0437\u0434\u044b = 3', 0x6))
btns.append(button('\u0421\u043a\u0440\u044b\u0442\u044c', 0x7))
BUILD = BUILD.replace('__BUTTONS__', '\n'.join(btns))

w('smali/com/zyb/modmenu/ModMenu.smali', MODMENU)
w('smali/com/zyb/modmenu/ModMenu$1.smali', CLICK)
w('smali/com/zyb/modmenu/ModMenu$2.smali', DRAG)
w('smali/com/zyb/modmenu/ModMenu$3.smali', BUILD)

REFRESH_RUNNABLE = r'''.class Lcom/zyb/modmenu/ModMenu$4;
.super Ljava/lang/Object;
.source "ModMenu.java"
.implements Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->refresh()V

    return-void
.end method
'''

w('smali/com/zyb/modmenu/ModMenu$4.smali', REFRESH_RUNNABLE)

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

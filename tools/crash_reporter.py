#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Add a crash reporter to a decoded/patched apktool tree.

Any uncaught exception is written to hz_crash.txt in the app's external files
dir. On the NEXT launch the saved trace is drawn full-screen, so the reason
for a launch crash can be read from a screenshot. This works even when the
crash happens on the main thread.

Usage:
    python3 tools/crash_reporter.py --work /tmp/hz/mod_out
"""
import argparse
import os

CRASH = r'''.class public Lcom/zyb/modmenu/Crash;
.super Ljava/lang/Object;
.source "Crash.java"


# direct methods
.method public static install(Landroid/app/Activity;)V
    .locals 2

    invoke-static {p0}, Lcom/zyb/modmenu/Crash;->showSaved(Landroid/app/Activity;)V

    new-instance v0, Lcom/zyb/modmenu/Crash$1;

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/zyb/modmenu/Crash$1;-><init>(Landroid/app/Activity;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private static showSaved(Landroid/app/Activity;)V
    .locals 5

    new-instance v0, Ljava/io/File;

    const-string v1, "crash"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "hz_crash.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_end

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ПРИЧИНА ПРОШЛОГО ПАДЕНИЯ:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :goto_read
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_read

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_read

    :cond_read
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/zyb/modmenu/Crash$2;

    invoke-direct {v1, p0, v0}, Lcom/zyb/modmenu/Crash$2;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_end
    return-void
.end method

.method private static save(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/io/File;

    const-string v1, "crash"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "hz_crash.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method
'''

HANDLER = r'''.class Lcom/zyb/modmenu/Crash$1;
.super Ljava/lang/Object;
.source "Crash.java"
.implements Ljava/lang/Thread$UncaughtExceptionHandler;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$previous:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/zyb/modmenu/Crash$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/zyb/modmenu/Crash$1;->val$previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CRASH: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    array-length v3, v1

    const/4 v2, 0x0

    :goto_frames
    if-ge v2, v3, :cond_frames

    const/16 v4, 0x1e

    if-ge v2, v4, :cond_frames

    aget-object v4, v1, v2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_frames

    :cond_frames
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/zyb/modmenu/Crash$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0, v3}, Lcom/zyb/modmenu/Crash;->save(Landroid/app/Activity;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/zyb/modmenu/Crash$1;->val$previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/zyb/modmenu/Crash$1;->val$previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
'''

OVERLAY = r'''.class Lcom/zyb/modmenu/Crash$2;
.super Ljava/lang/Object;
.source "Crash.java"
.implements Ljava/lang/Runnable;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/zyb/modmenu/Crash$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/zyb/modmenu/Crash$2;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/zyb/modmenu/Crash$2;->val$activity:Landroid/app/Activity;

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/zyb/modmenu/Crash$2;->val$text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const v4, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v4, 0x8

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    const/4 v2, -0x2

    invoke-direct {v4, v5, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-direct {v3, v4, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
'''


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", required=True)
    a = ap.parse_args()

    d = os.path.join(a.work, "smali", "com", "zyb", "modmenu")
    os.makedirs(d, exist_ok=True)
    for name, text in (("Crash.smali", CRASH), ("Crash$1.smali", HANDLER),
                       ("Crash$2.smali", OVERLAY)):
        with open(os.path.join(d, name), "w", encoding="utf-8") as f:
            f.write(text)
    print("wrote Crash smali to", d)

    p = os.path.join(a.work, "smali_classes3", "com", "llx", "hpwheels",
                     "AndroidLauncher.smali")
    s = open(p, encoding="utf-8").read()
    old = ('.method protected onCreate(Landroid/os/Bundle;)V\n'
           '    .locals 1\n'
           '\n'
           '    .line 52\n'
           '    invoke-super {p0, p1}, '
           'Lcom/badlogic/gdx/backends/android/AndroidApplication;->onCreate'
           '(Landroid/os/Bundle;)V')
    new = ('.method protected onCreate(Landroid/os/Bundle;)V\n'
           '    .locals 1\n'
           '\n'
           '    invoke-static {p0}, Lcom/zyb/modmenu/Crash;->install'
           '(Landroid/app/Activity;)V\n'
           '\n'
           '    .line 52\n'
           '    invoke-super {p0, p1}, '
           'Lcom/badlogic/gdx/backends/android/AndroidApplication;->onCreate'
           '(Landroid/os/Bundle;)V')
    if old not in s:
        raise SystemExit("AndroidLauncher.onCreate patch target not found")
    open(p, "w", encoding="utf-8").write(s.replace(old, new, 1))
    print("patched", p)


if __name__ == "__main__":
    main()

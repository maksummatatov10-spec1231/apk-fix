.class Lcom/zyb/modmenu/ModMenu$4;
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


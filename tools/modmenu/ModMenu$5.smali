.class Lcom/zyb/modmenu/ModMenu$5;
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
    .locals 1

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->lastActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->start(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

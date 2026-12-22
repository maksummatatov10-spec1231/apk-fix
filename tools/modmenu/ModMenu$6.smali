.class public Lcom/zyb/modmenu/ModMenu$6;
.super Ljava/lang/Object;
.source "ModMenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic act:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/zyb/modmenu/ModMenu$6;->act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/zyb/modmenu/ModMenu$6;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/zyb/modmenu/ModMenu;->startUi(Landroid/app/Activity;)V

    return-void
.end method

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

    const/4 v1, 0x4

    if-ne v0, v1, :cond_ads

    invoke-static {p2}, Lcom/zyb/modmenu/ModMenu;->setFreeHints(Z)V

    goto :goto_end

    :cond_ads
    const/4 v1, 0x5

    if-ne v0, v1, :cond_end

    invoke-static {p2}, Lcom/zyb/modmenu/ModMenu;->setAdsDisabled(Z)V

    :cond_end
    :goto_end
    return-void
.end method

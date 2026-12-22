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
    const/16 v1, 0x21

    if-ne v0, v1, :cond_b

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->toggleMenu()V

    :cond_b
    goto/16 :goto_end

    :cond_5
    :catch_0
    goto/16 :goto_end

    :goto_end
    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->refresh()V

    return-void
.end method


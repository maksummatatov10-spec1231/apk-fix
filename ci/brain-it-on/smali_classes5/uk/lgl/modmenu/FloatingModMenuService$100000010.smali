.class Luk/lgl/modmenu/FloatingModMenuService$100000010;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000010"
.end annotation


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;ILjava/lang/String;)V
    .locals 58

    move-object/from16 v10, p3

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move v2, v9

    move-object v3, v10

    move-object v5, v0

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    move-object v5, v0

    move-object v6, v1

    iput-object v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000010;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v5, v0

    move v6, v2

    iput v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000010;->val$featNum:I

    move-object v5, v0

    move-object v6, v3

    iput-object v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000010;->val$featName:Ljava/lang/String;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000010;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000010;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000010;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۤ۠ۧۤ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mSettings:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۥۡۥ(Ljava/lang/Object;)Landroid/widget/ScrollView;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrollView:Landroid/widget/ScrollView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۡۨ۟(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000010;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000010;->val$featNum:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۢۢۢۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->patches:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۤۨۧ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000010;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000010;->val$featName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 57
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 597
    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->ۡۨ۟(Ljava/lang/Object;)I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    .line 612
    :goto_0
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->ۣۤۨۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->ۡۨ۟(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Ladrt/ۣۡ۟۟;->۟۟ۧ۠۟(Ljava/lang/Object;II)V

    return-void

    .line 599
    :sswitch_0
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣۧۨۤ(Ljava/lang/Object;)V

    .line 600
    goto :goto_0

    .line 602
    :sswitch_1
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۧۡۥۥ(Ljava/lang/Object;)V

    .line 603
    goto :goto_0

    .line 605
    :sswitch_2
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۠ۥۡۥ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۤ۠ۧۤ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-static {v3, v4}, Ladrt/ۣۡ۟۟;->ۣۨ۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 606
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۠ۥۡۥ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->ۢۢۢۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-static {v3, v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 607
    goto :goto_0

    .line 609
    :sswitch_3
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000010;->۟ۡۧۧۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    const/4 v4, 0x1

    iput-boolean v4, v3, Luk/lgl/modmenu/FloatingModMenuService;->stopChecking:Z

    .line 610
    goto :goto_0

    .line 597
    nop

    :sswitch_data_0
    .sparse-switch
        -0x64 -> :sswitch_3
        -0x6 -> :sswitch_2
        -0x5 -> :sswitch_1
        -0x4 -> :sswitch_0
    .end sparse-switch
.end method

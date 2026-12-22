.class Luk/lgl/modmenu/FloatingModMenuService$100000008;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000008"
.end annotation


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$switchR:Landroid/widget/Switch;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;Ljava/lang/String;ILandroid/widget/Switch;)V
    .locals 59

    move-object/from16 v12, p4

    move/from16 v11, p3

    move-object/from16 v10, p2

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v2, v10

    move v3, v11

    move-object v4, v12

    move-object v6, v0

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    move-object v7, v1

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000008;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v6, v0

    move-object v7, v2

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000008;->val$featName:Ljava/lang/String;

    move-object v6, v0

    move v7, v3

    iput v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000008;->val$featNum:I

    move-object v6, v0

    move-object v7, v4

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000008;->val$switchR:Landroid/widget/Switch;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000008;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۥۥۣۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟۠ۤۤ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۨۤۢ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;->val$featName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۣۤ۟(Ljava/lang/Object;)Landroid/widget/ScrollView;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrollView:Landroid/widget/ScrollView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠۟ۥ(Ljava/lang/Object;)Landroid/widget/Switch;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;->val$switchR:Landroid/widget/Switch;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۡۨ۠۠(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;->val$featNum:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥۤۢۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥۥۣۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000008;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/CompoundButton;",
            "Z)V"
        }
    .end annotation

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 530
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->۟ۡۨۤۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۡۨ۠۠(Ljava/lang/Object;)I

    move-result v5

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۡ۟ۡۢ;->۟۟ۨۦ۠(Ljava/lang/Object;IZ)V

    .line 531
    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۡۨ۠۠(Ljava/lang/Object;)I

    move-result v4

    packed-switch v4, :pswitch_data_0

    .line 540
    :goto_0
    :pswitch_0
    return-void

    .line 533
    :pswitch_1
    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->۠۟ۥ(Ljava/lang/Object;)Landroid/widget/Switch;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۨۥۦ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v4

    const/4 v5, -0x1

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۡ۟ۡۢ;->۟ۥۧۨۧ(Ljava/lang/Object;IZ)V

    .line 534
    move v4, v2

    if-nez v4, :cond_0

    .line 535
    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->۠۟ۥ(Ljava/lang/Object;)Landroid/widget/Switch;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۨۥۦ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۨۨ(Ljava/lang/Object;)V

    .line 536
    :goto_1
    goto :goto_0

    .line 534
    :cond_0
    goto :goto_1

    .line 538
    :pswitch_2
    move v4, v2

    sput-boolean v4, Luk/lgl/modmenu/Preferences;->isExpanded:Z

    .line 539
    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۥۥۣۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->۟ۦۣۤ۟(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v4

    move v5, v2

    if-eqz v5, :cond_1

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۥۥۣۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۣ۟۠ۤۤ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    :goto_2
    invoke-static {v4, v5}, Ladrt/ۡ۟ۡۢ;->ۤۨۦۦ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 540
    goto :goto_0

    .line 539
    :cond_1
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۥۥۣۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000008;->ۥۤۢۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    goto :goto_2

    .line 531
    nop

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

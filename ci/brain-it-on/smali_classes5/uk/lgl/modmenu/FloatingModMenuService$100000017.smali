.class Luk/lgl/modmenu/FloatingModMenuService$100000017;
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
    name = "100000017"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;,
        Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;,
        Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;
    }
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$button:Landroid/widget/Button;

.field private final val$edittextnum:Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

.field private final val$edittextstring:Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

.field private final val$featName:Ljava/lang/String;

.field private final val$feature:I

.field private final val$maxValue:I

.field private final val$numOnly:Z


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x75

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x534s
        0x501s
        0x510s
        0x540s
        0x52fs
        0x52bs
        0x540s
        0x514s
        0x50fs
        0x540s
        0x501s
        0x510s
        0x510s
        0x50cs
        0x519s
        0x540s
        0x503s
        0x508s
        0x501s
        0x50es
        0x507s
        0x505s
        0x513s
        0x54es
        0x540s
        0x534s
        0x501s
        0x510s
        0x540s
        0x50fs
        0x515s
        0x514s
        0x513s
        0x509s
        0x504s
        0x505s
        0x540s
        0x514s
        0x50fs
        0x540s
        0x503s
        0x501s
        0x50es
        0x503s
        0x505s
        0x50cs
        0x1d3s
        0x1e6s
        0x1f7s
        0x1a7s
        0x1c8s
        0x1ccs
        0x1a7s
        0x1f3s
        0x1e8s
        0x1a7s
        0x1e6s
        0x1f7s
        0x1f7s
        0x1ebs
        0x1fes
        0x1a7s
        0x1e4s
        0x1efs
        0x1e6s
        0x1e9s
        0x1e0s
        0x1e2s
        0x1f4s
        0x1a9s
        0x1a7s
        0x1d3s
        0x1e6s
        0x1f7s
        0x1a7s
        0x1e8s
        0x1f2s
        0x1f3s
        0x1f4s
        0x1ees
        0x1e3s
        0x1e2s
        0x1a7s
        0x1f3s
        0x1e8s
        0x1a7s
        0x1e4s
        0x1e6s
        0x1e9s
        0x1e4s
        0x1e2s
        0x1ebs
        0x18ds
        0x1cas
        0x1e6s
        0x1ffs
        0x1a7s
        0x1f1s
        0x1e6s
        0x1ebs
        0x1f2s
        0x1e2s
        0x1bds
        0x1a7s
        0x88cs
        0x88ds
        0x88es
        0x88fs
        0x888s
        0x889s
        0x88as
        0x88bs
        0x884s
        0x885s
        0x891s
        0x7fcs
        0x7f8s
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;IZLuk/lgl/modmenu/FloatingModMenuService$EditTextString;Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;Landroid/widget/Button;Ljava/lang/String;I)V
    .locals 63

    move/from16 v20, p8

    move-object/from16 v19, p7

    move-object/from16 v18, p6

    move-object/from16 v17, p5

    move-object/from16 v16, p4

    move/from16 v15, p3

    move/from16 v14, p2

    move-object/from16 v13, p1

    move-object/from16 v12, p0

    move-object v0, v12

    move-object v1, v13

    move v2, v14

    move v3, v15

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move/from16 v8, v20

    move-object v10, v0

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    move-object v10, v0

    move-object v11, v1

    iput-object v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v10, v0

    move v11, v2

    iput v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$maxValue:I

    move-object v10, v0

    move v11, v3

    iput-boolean v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$numOnly:Z

    move-object v10, v0

    move-object v11, v4

    iput-object v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$edittextstring:Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    move-object v10, v0

    move-object v11, v5

    iput-object v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$edittextnum:Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    move-object v10, v0

    move-object v11, v6

    iput-object v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$button:Landroid/widget/Button;

    move-object v10, v0

    move-object v11, v7

    iput-object v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$featName:Ljava/lang/String;

    move-object v10, v0

    move v11, v8

    iput v11, v10, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$feature:I

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000017;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟۠ۡۦۧ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    invoke-virtual {p0}, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->getString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۧ۟ۡ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$maxValue:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۢ۟ۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextString;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$edittextstring:Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۢۥۥۤ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->BTN_COLOR:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۤۤۨۢ(Ljava/lang/Object;I)I
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-static {p0, p1}, Luk/lgl/modmenu/FloatingModMenuService;->access$1000051(Luk/lgl/modmenu/FloatingModMenuService;I)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥ۟ۢۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$edittextnum:Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۦۣۥ()[S
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۦ۟ۦ(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$numOnly:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۤۥۥ(Ljava/lang/Object;)Landroid/widget/Button;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$button:Landroid/widget/Button;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥۡۢۦ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->MENU_FEATURE_BG_COLOR:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۦۡۢ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$featName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۧۨۨۥ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;->val$feature:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۨۨۧ۟(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->TEXT_COLOR_2:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 76
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v26, p1

    move-object/from16 v25, p0

    .prologue
    .line 741
    move-object/from16 v1, v25

    move-object/from16 v2, v26

    new-instance v10, Landroid/app/AlertDialog$Builder;

    move-object/from16 v24, v10

    move-object/from16 v10, v24

    move-object/from16 v11, v24

    move-object v12, v1

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v12

    const/4 v13, 0x2

    invoke-direct {v11, v12, v13}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-static {v10}, Ladrt/ۣۡ۟۟;->ۤۦۢۢ(Ljava/lang/Object;)Landroid/app/AlertDialog;

    move-result-object v10

    move-object v4, v10

    .line 742
    invoke-static/range {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v10

    const/16 v11, 0x13

    if-lt v10, v11, :cond_0

    .line 743
    move-object v10, v4

    invoke-static {v10}, Ladrt/ۡ۟ۡۢ;->ۢۤۢۧ(Ljava/lang/Object;)Landroid/view/Window;

    move-result-object v10

    invoke-static {v10}, Ladrt/ۡ۟ۡۢ;->ۥۢۤۥ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/Window;

    invoke-static/range {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v11

    const/16 v12, 0x1a

    if-lt v11, v12, :cond_2

    const/16 v11, 0x7f6

    :goto_0
    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->۠ۡۧ۠(Ljava/lang/Object;I)V

    .line 745
    :cond_0
    move-object v10, v4

    new-instance v11, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;

    move-object/from16 v24, v11

    move-object/from16 v11, v24

    move-object/from16 v12, v24

    move-object v13, v1

    invoke-direct {v12, v13}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;-><init>(Luk/lgl/modmenu/FloatingModMenuService$100000017;)V

    invoke-static {v10, v11}, Ladrt/ۡ۟ۡۢ;->ۡۨۦ۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 753
    new-instance v10, Landroid/widget/LinearLayout;

    move-object/from16 v24, v10

    move-object/from16 v10, v24

    move-object/from16 v11, v24

    move-object v12, v1

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v5, v10

    .line 754
    move-object v10, v5

    const/4 v11, 0x5

    const/4 v12, 0x5

    const/4 v13, 0x5

    const/4 v14, 0x5

    invoke-static {v10, v11, v12, v13, v14}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۥ(Ljava/lang/Object;IIII)V

    .line 755
    move-object v10, v5

    const/4 v11, 0x1

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 756
    move-object v10, v5

    move-object v11, v1

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v11

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۥۡۢۦ(Ljava/lang/Object;)I

    move-result v11

    invoke-static {v10, v11}, Ladrt/ۡ۟ۡۢ;->۟۠ۦۤۦ(Ljava/lang/Object;I)V

    .line 759
    new-instance v10, Landroid/widget/TextView;

    move-object/from16 v24, v10

    move-object/from16 v10, v24

    move-object/from16 v11, v24

    move-object v12, v1

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v6, v10

    .line 760
    move-object v10, v6

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۥۦۣۥ()[S

    move-result-object v55

    const v58, 0x560

    const v56, 0x0

    const v57, 0x2e

    invoke-static/range {v55 .. v58}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v55

    move-object/from16 v11, v55

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 761
    move-object v10, v1

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۡۧ۟ۡ(Ljava/lang/Object;)I

    move-result v10

    const/4 v11, 0x0

    if-eq v10, v11, :cond_1

    .line 762
    move-object v10, v6

    new-instance v11, Ljava/lang/StringBuffer;

    move-object/from16 v24, v11

    move-object/from16 v11, v24

    move-object/from16 v12, v24

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۥۦۣۥ()[S

    move-result-object v60

    const v63, 0x187

    const v61, 0x2e

    const v62, 0x3a

    invoke-static/range {v60 .. v63}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v60

    move-object/from16 v12, v60

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    move-object v12, v1

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۡۧ۟ۡ(Ljava/lang/Object;)I

    move-result v12

    invoke-static {v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 763
    :cond_1
    move-object v10, v6

    move-object v11, v1

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v11

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۨۨۧ۟(Ljava/lang/Object;)I

    move-result v11

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 766
    new-instance v10, Landroid/widget/EditText;

    move-object/from16 v24, v10

    move-object/from16 v10, v24

    move-object/from16 v11, v24

    move-object v12, v1

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v7, v10

    .line 767
    move-object v10, v7

    const/4 v11, 0x1

    invoke-static {v10, v11}, Ladrt/ۣۡ۟۟;->۠ۧۨۦ(Ljava/lang/Object;I)V

    .line 768
    move-object v10, v7

    move-object v11, v1

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v11

    const/16 v12, 0x12c

    invoke-static {v11, v12}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۤۨۢ(Ljava/lang/Object;I)I

    move-result v11

    invoke-static {v10, v11}, Ladrt/ۡ۟ۡۢ;->۟ۥۡۦ۠(Ljava/lang/Object;I)V

    .line 769
    move-object v10, v7

    move-object v11, v1

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v11

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۨۨۧ۟(Ljava/lang/Object;)I

    move-result v11

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->ۨ۟ۢۡ(Ljava/lang/Object;I)V

    .line 770
    move-object v10, v1

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۦۦ۟ۦ(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 771
    move-object v10, v7

    const/4 v11, 0x2

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->ۧۤ۟ۡ(Ljava/lang/Object;I)V

    .line 772
    move-object v10, v7

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۥۦۣۥ()[S

    move-result-object v35

    const v38, 0x8bc

    const v36, 0x68

    const v37, 0xb

    invoke-static/range {v35 .. v38}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v11, v35

    invoke-static {v11}, Ladrt/ۣۡ۟۟;->ۧۧۥۦ(Ljava/lang/Object;)Landroid/text/method/DigitsKeyListener;

    move-result-object v11

    invoke-static {v10, v11}, Ladrt/ۡ۟ۡۢ;->۟ۦۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 773
    const/4 v10, 0x1

    new-array v10, v10, [Landroid/text/InputFilter;

    move-object v8, v10

    .line 774
    move-object v10, v8

    const/4 v11, 0x0

    new-instance v12, Landroid/text/InputFilter$LengthFilter;

    move-object/from16 v24, v12

    move-object/from16 v12, v24

    move-object/from16 v13, v24

    const/16 v14, 0xa

    invoke-direct {v13, v14}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v12, v10, v11

    .line 775
    move-object v10, v7

    move-object v11, v8

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->ۢ۟ۦۡ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 779
    :goto_1
    move-object v10, v7

    new-instance v11, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;

    move-object/from16 v24, v11

    move-object/from16 v11, v24

    move-object/from16 v12, v24

    move-object v13, v1

    invoke-direct {v12, v13}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;-><init>(Luk/lgl/modmenu/FloatingModMenuService$100000017;)V

    invoke-static {v10, v11}, Ladrt/ۣۡ۟۟;->ۥۣۧۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 790
    move-object v10, v7

    invoke-static {v10}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۠ۧ۠(Ljava/lang/Object;)Z

    move-result v10

    .line 793
    new-instance v10, Landroid/widget/Button;

    move-object/from16 v24, v10

    move-object/from16 v10, v24

    move-object/from16 v11, v24

    move-object v12, v1

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v8, v10

    .line 794
    move-object v10, v8

    move-object v11, v1

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v11

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۢۥۥۤ(Ljava/lang/Object;)I

    move-result v11

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 795
    move-object v10, v8

    move-object v11, v1

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۤۦ۠ۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v11

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۨۨۧ۟(Ljava/lang/Object;)I

    move-result v11

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۥۢۦ(Ljava/lang/Object;I)V

    .line 796
    move-object v10, v8

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۥۦۣۥ()[S

    move-result-object v48

    const v51, 0x7b3

    const v49, 0x73

    const v50, 0x2

    invoke-static/range {v48 .. v51}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v11, v48

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 797
    move-object v10, v8

    new-instance v11, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    move-object/from16 v24, v11

    move-object/from16 v11, v24

    move-object/from16 v12, v24

    move-object v13, v1

    move-object v14, v1

    invoke-static/range {v14 .. v14}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۦۦ۟ۦ(Ljava/lang/Object;)Z

    move-result v14

    move-object v15, v7

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۡۧ۟ۡ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v0, v17

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟ۥ۟ۢۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    move-result-object v0

    move-object/from16 v17, v0

    move-object/from16 v18, v1

    move-object/from16 v0, v18

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۣۤۥۥ(Ljava/lang/Object;)Landroid/widget/Button;

    move-result-object v0

    move-object/from16 v18, v0

    move-object/from16 v19, v1

    move-object/from16 v0, v19

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۦۡۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    move-object/from16 v20, v4

    move-object/from16 v21, v1

    move-object/from16 v0, v21

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۧۨۨۥ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v21, v0

    move-object/from16 v22, v1

    move-object/from16 v0, v22

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۣ۟ۢ۟ۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    move-result-object v0

    move-object/from16 v22, v0

    invoke-direct/range {v12 .. v22}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;-><init>(Luk/lgl/modmenu/FloatingModMenuService$100000017;ZLandroid/widget/EditText;ILuk/lgl/modmenu/FloatingModMenuService$EditTextNum;Landroid/widget/Button;Ljava/lang/String;Landroid/app/AlertDialog;ILuk/lgl/modmenu/FloatingModMenuService$EditTextString;)V

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤ۠ۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 824
    move-object v10, v5

    move-object v11, v6

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 825
    move-object v10, v5

    move-object v11, v7

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 826
    move-object v10, v5

    move-object v11, v8

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 827
    move-object v10, v4

    move-object v11, v5

    invoke-static {v10, v11}, Ladrt/ۡ۟ۡۢ;->ۥۥ۟ۡ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 828
    move-object v10, v4

    invoke-static {v10}, Ladrt/ۣۡ۟۟;->۟ۧۡۢۥ(Ljava/lang/Object;)V

    return-void

    .line 743
    :cond_2
    const/16 v11, 0x7d2

    goto/16 :goto_0

    .line 777
    :cond_3
    move-object v10, v7

    move-object v11, v1

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->ۣ۟ۢ۟ۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    move-result-object v11

    invoke-static {v11}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->۟۠ۡۦۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۟ۡ۠(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_1
.end method

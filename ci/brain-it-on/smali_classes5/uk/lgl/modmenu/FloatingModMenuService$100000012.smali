.class Luk/lgl/modmenu/FloatingModMenuService$100000012;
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
    name = "100000012"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field isOn:Z

.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$button:Landroid/widget/Button;

.field private final val$featNum:I

.field private final val$finalIsOn:Z

.field private final val$finalfeatName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x9

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x3dcs
        0x3c6s
        0x3a9s
        0x3a8s
        0x874s
        0x86es
        0x801s
        0x808s
        0x808s
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;ZLjava/lang/String;ILandroid/widget/Button;)V
    .locals 60

    move-object/from16 v14, p5

    move/from16 v13, p4

    move-object/from16 v12, p3

    move/from16 v11, p2

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move v2, v11

    move-object v3, v12

    move v4, v13

    move-object v5, v14

    move-object v7, v0

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    move-object v7, v0

    move-object v8, v1

    iput-object v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000012;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v7, v0

    move v8, v2

    iput-boolean v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$finalIsOn:Z

    move-object v7, v0

    move-object v8, v3

    iput-object v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$finalfeatName:Ljava/lang/String;

    move-object v7, v0

    move v8, v4

    iput v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$featNum:I

    move-object v7, v0

    move-object v8, v5

    iput-object v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$button:Landroid/widget/Button;

    move-object v7, v0

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->۠ۦ۟ۧ(Ljava/lang/Object;)Z

    move-result v8

    iput-boolean v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000012;->isOn:Z

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000012;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->۟ۧۧۡۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟۠ۧۧ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->BtnOFF:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۨ۠ۢ()[S
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۧۧۡۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۦ۟ۧ(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$finalIsOn:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۡۧ۠ۥ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->BtnON:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۢ۠ۦۢ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$finalfeatName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۤۥ۠ۢ(Ljava/lang/Object;)Landroid/widget/Button;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$button:Landroid/widget/Button;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥۣۢۧ(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->isOn:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۨۢۤۦ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000012;->val$featNum:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 663
    move-object v0, v7

    move-object v1, v8

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۢ۠ۦۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۨۢۤۦ(Ljava/lang/Object;)I

    move-result v4

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۥۣۢۧ(Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v3, v4, v5}, Ladrt/ۡ۟ۡۢ;->۟۟ۨۦ۠(Ljava/lang/Object;IZ)V

    .line 665
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۥۣۢۧ(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 666
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۤۥ۠ۢ(Ljava/lang/Object;)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۢ۠ۦۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۣ۟ۨ۠ۢ()[S

    move-result-object v44

    const v47, 0x3e6

    const v45, 0x0

    const v46, 0x4

    invoke-static/range {v44 .. v47}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v44

    move-object/from16 v5, v44

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v4

    invoke-static {v3, v4}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 667
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۤۥ۠ۢ(Ljava/lang/Object;)Landroid/widget/Button;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->۟ۧۧۡۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۡۧ۠ۥ(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v3, v4}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 668
    move-object v3, v0

    const/4 v4, 0x0

    iput-boolean v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000012;->isOn:Z

    .line 672
    :goto_0
    return-void

    .line 670
    :cond_0
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۤۥ۠ۢ(Ljava/lang/Object;)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۢ۠ۦۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۣ۟ۨ۠ۢ()[S

    move-result-object v19

    const v22, 0x84e

    const v20, 0x4

    const v21, 0x5

    invoke-static/range {v19 .. v22}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v5, v19

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v4

    invoke-static {v3, v4}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 671
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۤۥ۠ۢ(Ljava/lang/Object;)Landroid/widget/Button;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->۟ۧۧۡۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000012;->ۣ۟۠ۧۧ(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v3, v4}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 672
    move-object v3, v0

    const/4 v4, 0x1

    iput-boolean v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000012;->isOn:Z

    goto :goto_0
.end method

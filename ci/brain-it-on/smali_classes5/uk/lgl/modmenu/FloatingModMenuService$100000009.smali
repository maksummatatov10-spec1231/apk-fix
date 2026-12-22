.class Luk/lgl/modmenu/FloatingModMenuService$100000009;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000009"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$min:I

.field private final val$textView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x11

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000009;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x548s
        0x552s
        0x54es
        0x514s
        0x51ds
        0x51cs
        0x506s
        0x552s
        0x511s
        0x51ds
        0x51es
        0x51ds
        0x500s
        0x54fs
        0x555s
        0xb21s
        0xb38s
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;ILjava/lang/String;ILandroid/widget/TextView;)V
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

    iput-object v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000009;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v7, v0

    move v8, v2

    iput v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$min:I

    move-object v7, v0

    move-object v8, v3

    iput-object v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$featName:Ljava/lang/String;

    move-object v7, v0

    move v8, v4

    iput v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$featNum:I

    move-object v7, v0

    move-object v8, v5

    iput-object v8, v7, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$textView:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000009;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۟ۡ۠ۦۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟ۡ۠ۦۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۦۣۧ(Ljava/lang/Object;)Landroid/widget/TextView;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$textView:Landroid/widget/TextView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۧۧۤ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$featName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۡ۠ۧ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$min:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۢۤۧ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->NumberTxtColor:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۢۦۢ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000009;->val$featNum:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۦۧ۟ۧ()[S
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000009;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/SeekBar;",
            "IZ)V"
        }
    .end annotation

    move/from16 v17, p3

    move/from16 v16, p2

    move-object/from16 v15, p1

    move-object/from16 v14, p0

    .prologue
    .line 575
    move-object v0, v14

    move-object v1, v15

    move/from16 v2, v16

    move/from16 v3, v17

    move-object v5, v1

    move v6, v2

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۠ۡ۠ۧ(Ljava/lang/Object;)I

    move-result v7

    if-ge v6, v7, :cond_0

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۠ۡ۠ۧ(Ljava/lang/Object;)I

    move-result v6

    :goto_0
    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->۟ۤۧۨۧ(Ljava/lang/Object;I)V

    .line 576
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->ۣ۟ۧۧۤ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->ۣۢۦۢ(Ljava/lang/Object;)I

    move-result v6

    move v7, v2

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۠ۡ۠ۧ(Ljava/lang/Object;)I

    move-result v8

    if-ge v7, v8, :cond_1

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۠ۡ۠ۧ(Ljava/lang/Object;)I

    move-result v7

    :goto_1
    invoke-static {v5, v6, v7}, Ladrt/ۣۡ۟۟;->۟۟ۧ۠۟(Ljava/lang/Object;II)V

    .line 577
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۟ۡۦۣۧ(Ljava/lang/Object;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuffer;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    move-object v13, v8

    move-object v8, v13

    move-object v9, v13

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v13, v9

    move-object v9, v13

    move-object v10, v13

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move-object v10, v0

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->ۣ۟ۧۧۤ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->ۦۧ۟ۧ()[S

    move-result-object v38

    const v41, 0x572

    const v39, 0x0

    const v40, 0xf

    invoke-static/range {v38 .. v41}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v10, v38

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static {v9}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v8

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۟ۡ۠ۦۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v9

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->ۢۤۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-static {v8}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->ۦۧ۟ۧ()[S

    move-result-object v32

    const v35, 0xb06

    const v33, 0xf

    const v34, 0x2

    invoke-static/range {v32 .. v35}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v8, v32

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    move v7, v2

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۠ۡ۠ۧ(Ljava/lang/Object;)I

    move-result v8

    if-ge v7, v8, :cond_2

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000009;->۠ۡ۠ۧ(Ljava/lang/Object;)I

    move-result v7

    :goto_2
    invoke-static {v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v6

    invoke-static {v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 575
    :cond_0
    move v6, v2

    goto/16 :goto_0

    .line 576
    :cond_1
    move v7, v2

    goto/16 :goto_1

    .line 577
    :cond_2
    move v7, v2

    goto :goto_2
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 51
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/SeekBar;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 51
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/SeekBar;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method

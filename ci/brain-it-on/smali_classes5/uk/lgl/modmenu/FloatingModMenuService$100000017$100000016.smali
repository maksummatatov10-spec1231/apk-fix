.class Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService$100000017;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000016"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;

.field private final val$alert:Landroid/app/AlertDialog;

.field private final val$button:Landroid/widget/Button;

.field private final val$edittext:Landroid/widget/EditText;

.field private final val$edittextnum:Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

.field private final val$edittextstring:Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

.field private final val$featName:Ljava/lang/String;

.field private final val$feature:I

.field private final val$maxValue:I

.field private final val$numOnly:Z


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x3f

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x464s
        0xaaes
        0xab4s
        0xaa8s
        0xaf2s
        0xafbs
        0xafas
        0xae0s
        0xab4s
        0xaf7s
        0xafbs
        0xaf8s
        0xafbs
        0xae6s
        0xaa9s
        0xab3s
        0xab7s
        0xaa0s
        0xaa5s
        0xaf7s
        0xaa7s
        0xaa4s
        0xaa4s
        0xab3s
        0xaaas
        0x44as
        0x459s
        0x410s
        0x419s
        0x418s
        0x402s
        0x448s
        0x330s
        0x32as
        0x336s
        0x36cs
        0x365s
        0x364s
        0x37es
        0x32as
        0x369s
        0x365s
        0x366s
        0x365s
        0x378s
        0x337s
        0x32ds
        0x329s
        0x33es
        0x33bs
        0x369s
        0x339s
        0x33as
        0x33as
        0x32ds
        0x334s
        0x15fs
        0x14cs
        0x105s
        0x10cs
        0x10ds
        0x117s
        0x15ds
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService$100000017;ZLandroid/widget/EditText;ILuk/lgl/modmenu/FloatingModMenuService$EditTextNum;Landroid/widget/Button;Ljava/lang/String;Landroid/app/AlertDialog;ILuk/lgl/modmenu/FloatingModMenuService$EditTextString;)V
    .locals 65

    move-object/from16 v24, p10

    move/from16 v23, p9

    move-object/from16 v22, p8

    move-object/from16 v21, p7

    move-object/from16 v20, p6

    move-object/from16 v19, p5

    move/from16 v18, p4

    move-object/from16 v17, p3

    move/from16 v16, p2

    move-object/from16 v15, p1

    move-object/from16 v14, p0

    move-object v0, v14

    move-object v1, v15

    move/from16 v2, v16

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v7, v21

    move-object/from16 v8, v22

    move/from16 v9, v23

    move-object/from16 v10, v24

    move-object v12, v0

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    move-object v12, v0

    move-object v13, v1

    iput-object v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-object v12, v0

    move v13, v2

    iput-boolean v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$numOnly:Z

    move-object v12, v0

    move-object v13, v3

    iput-object v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$edittext:Landroid/widget/EditText;

    move-object v12, v0

    move v13, v4

    iput v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$maxValue:I

    move-object v12, v0

    move-object v13, v5

    iput-object v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$edittextnum:Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    move-object v12, v0

    move-object v13, v6

    iput-object v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$button:Landroid/widget/Button;

    move-object v12, v0

    move-object v13, v7

    iput-object v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$featName:Ljava/lang/String;

    move-object v12, v0

    move-object v13, v8

    iput-object v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$alert:Landroid/app/AlertDialog;

    move-object v12, v0

    move v13, v9

    iput v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$feature:I

    move-object v12, v0

    move-object v13, v10

    iput-object v13, v12, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$edittextstring:Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;)Luk/lgl/modmenu/FloatingModMenuService$100000017;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->ۣۣ۟۟ۦ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟۟۟ۨ(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->setString(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۟۟ۨۨ(Ljava/lang/Object;)Landroid/widget/Button;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$button:Landroid/widget/Button;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۤۦۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextString;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$edittextstring:Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۣ۟۟ۦ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۤ۠ۦۣ(Ljava/lang/Object;)Landroid/widget/EditText;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$edittext:Landroid/widget/EditText;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۡۡ۠(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$maxValue:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦ۟۠ۤ()[S
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۧۥۦۤ(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$numOnly:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۨۧۦ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$featName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۢ۠ۦ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$edittextnum:Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۤ۟ۥ(Ljava/lang/Object;I)V
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    invoke-virtual {p0, p1}, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->setNum(I)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۧ۠ۥۧ(Ljava/lang/Object;)Landroid/app/AlertDialog;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$alert:Landroid/app/AlertDialog;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۧ۠ۢ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->val$feature:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    .prologue
    .line 800
    move-object v0, v13

    move-object v1, v14

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۧۥۦۤ(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 801
    move-object v6, v0

    :try_start_0
    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۤ۠ۦۣ(Ljava/lang/Object;)Landroid/widget/EditText;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۡ۟ۢ(Ljava/lang/Object;)Landroid/text/Editable;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۥ۟ۡۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۣۡ۟۟;->۟ۦۡۤ۠(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۦ۟۠ۤ()[S

    move-result-object v47

    const v50, 0x454

    const v48, 0x0

    const v49, 0x1

    invoke-static/range {v47 .. v50}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v6, v47

    :goto_0
    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->۟۟۟ۥۣ(Ljava/lang/Object;)I

    move-result v6

    move v3, v6

    .line 804
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۥۡۡ۠(Ljava/lang/Object;)I

    move-result v6

    const/4 v7, 0x0

    if-eq v6, v7, :cond_0

    move v6, v3

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۥۡۡ۠(Ljava/lang/Object;)I

    move-result v7

    if-lt v6, v7, :cond_0

    .line 805
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۥۡۡ۠(Ljava/lang/Object;)I

    move-result v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v3, v6

    .line 809
    :cond_0
    :goto_1
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۠ۢ۠ۦ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    move-result-object v6

    move v7, v3

    invoke-static {v6, v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->ۣۤ۟ۥ(Ljava/lang/Object;I)V

    .line 810
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟۟ۨۨ(Ljava/lang/Object;)Landroid/widget/Button;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v12, v9

    move-object v9, v12

    move-object v10, v12

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move-object v10, v0

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۨۧۦ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۦ۟۠ۤ()[S

    move-result-object v32

    const v35, 0xa94

    const v33, 0x1

    const v34, 0x18

    invoke-static/range {v32 .. v35}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v10, v32

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static {v9}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v8

    move v9, v3

    invoke-static {v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-static {v8}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۦ۟۠ۤ()[S

    move-result-object v37

    const v40, 0x476

    const v38, 0x19

    const v39, 0x7

    invoke-static/range {v37 .. v40}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v8, v37

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 811
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->ۧ۠ۥۧ(Ljava/lang/Object;)Landroid/app/AlertDialog;

    move-result-object v6

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۥ۟۟ۡ(Ljava/lang/Object;)V

    .line 812
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۨۧۦ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->ۣۧ۠ۢ(Ljava/lang/Object;)I

    move-result v7

    move v8, v3

    invoke-static {v6, v7, v8}, Ladrt/ۣۡ۟۟;->۟۟ۧ۠۟(Ljava/lang/Object;II)V

    .line 820
    :goto_2
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۤ۠ۦۣ(Ljava/lang/Object;)Landroid/widget/EditText;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤۡۧۥ(Ljava/lang/Object;Z)V

    return-void

    .line 801
    :cond_1
    move-object v6, v0

    :try_start_1
    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۤ۠ۦۣ(Ljava/lang/Object;)Landroid/widget/EditText;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۡ۟ۢ(Ljava/lang/Object;)Landroid/text/Editable;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۥ۟ۡۧ(Ljava/lang/Object;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v6

    goto/16 :goto_0

    .line 805
    :catch_0
    move-exception v6

    move-object v4, v6

    .line 807
    const v6, 0x7ffffff8

    move v3, v6

    goto/16 :goto_1

    .line 814
    :cond_2
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۤ۠ۦۣ(Ljava/lang/Object;)Landroid/widget/EditText;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۡ۟ۢ(Ljava/lang/Object;)Landroid/text/Editable;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۥ۟ۡۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object v3, v6

    .line 815
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۡۤۦۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    move-result-object v6

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۤ۠ۦۣ(Ljava/lang/Object;)Landroid/widget/EditText;

    move-result-object v7

    invoke-static {v7}, Ladrt/ۡ۟ۡۢ;->۟ۡ۟ۢ(Ljava/lang/Object;)Landroid/text/Editable;

    move-result-object v7

    invoke-static {v7}, Ladrt/ۡ۟ۡۢ;->۟ۥ۟ۡۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->ۣ۟۟۟ۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 816
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟۟ۨۨ(Ljava/lang/Object;)Landroid/widget/Button;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v12, v9

    move-object v9, v12

    move-object v10, v12

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move-object v10, v0

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۨۧۦ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۦ۟۠ۤ()[S

    move-result-object v52

    const v55, 0x30a

    const v53, 0x20

    const v54, 0x18

    invoke-static/range {v52 .. v55}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v52

    move-object/from16 v10, v52

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static {v9}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v8

    move-object v9, v3

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-static {v8}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۦ۟۠ۤ()[S

    move-result-object v37

    const v40, 0x163

    const v38, 0x38

    const v39, 0x7

    invoke-static/range {v37 .. v40}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v8, v37

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 817
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->ۧ۠ۥۧ(Ljava/lang/Object;)Landroid/app/AlertDialog;

    move-result-object v6

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۥ۟۟ۡ(Ljava/lang/Object;)V

    .line 818
    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->۟ۨۧۦ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000016;->ۣۧ۠ۢ(Ljava/lang/Object;)I

    move-result v7

    move-object v8, v3

    invoke-static {v6, v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۡۨ(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_2
.end method

.class Luk/lgl/modmenu/FloatingModMenuService$100000019;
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
    name = "100000019"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$Radioo:Landroid/widget/RadioButton;

.field private final val$featNum:I

.field private final val$finalfeatName:Ljava/lang/String;

.field private final val$radioGroup:Landroid/widget/RadioGroup;

.field private final val$radioName:Ljava/lang/String;

.field private final val$textView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x11

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0xcb0s
        0xcaas
        0xcb6s
        0xcecs
        0xce5s
        0xce4s
        0xcfes
        0xcaas
        0xce9s
        0xce5s
        0xce6s
        0xce5s
        0xcf8s
        0xcb7s
        0xcads
        0x410s
        0x409s
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ILandroid/widget/RadioGroup;Landroid/widget/RadioButton;)V
    .locals 62

    move-object/from16 v18, p7

    move-object/from16 v17, p6

    move/from16 v16, p5

    move-object/from16 v15, p4

    move-object/from16 v14, p3

    move-object/from16 v13, p2

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v1, v12

    move-object v2, v13

    move-object v3, v14

    move-object v4, v15

    move/from16 v5, v16

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    move-object v9, v0

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    move-object v9, v0

    move-object v10, v1

    iput-object v10, v9, Luk/lgl/modmenu/FloatingModMenuService$100000019;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v9, v0

    move-object v10, v2

    iput-object v10, v9, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$textView:Landroid/widget/TextView;

    move-object v9, v0

    move-object v10, v3

    iput-object v10, v9, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$finalfeatName:Ljava/lang/String;

    move-object v9, v0

    move-object v10, v4

    iput-object v10, v9, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$radioName:Ljava/lang/String;

    move-object v9, v0

    move v10, v5

    iput v10, v9, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$featNum:I

    move-object v9, v0

    move-object v10, v6

    iput-object v10, v9, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$radioGroup:Landroid/widget/RadioGroup;

    move-object v9, v0

    move-object v10, v7

    iput-object v10, v9, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$Radioo:Landroid/widget/RadioButton;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000019;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->ۦۣۧ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟۟ۢ۠ۢ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$finalfeatName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۨۨۢ(Ljava/lang/Object;)Landroid/widget/RadioButton;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$Radioo:Landroid/widget/RadioButton;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۤۥۥۥ(Ljava/lang/Object;)Landroid/widget/TextView;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$textView:Landroid/widget/TextView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦ۟ۤۦ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$featNum:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۨۢۥ(Ljava/lang/Object;)Landroid/widget/RadioGroup;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$radioGroup:Landroid/widget/RadioGroup;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۢ۟ۡۦ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->NumberTxtColor:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۣۢ۟(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->val$radioName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۦۣۧ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۧۢۥۨ()[S
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000019;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 874
    move-object v0, v10

    move-object v1, v11

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->۟ۤۥۥۥ(Ljava/lang/Object;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v5, Ljava/lang/StringBuffer;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v6, Ljava/lang/StringBuffer;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v9, v7

    move-object v7, v9

    move-object v8, v9

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->۟۟ۢ۠ۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->ۧۢۥۨ()[S

    move-result-object v21

    const v24, 0xc8a

    const v22, 0x0

    const v23, 0xf

    invoke-static/range {v21 .. v24}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v8, v21

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->ۦۣۧ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v7

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->ۢ۟ۡۦ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->ۧۢۥۨ()[S

    move-result-object v48

    const v51, 0x437

    const v49, 0xf

    const v50, 0x2

    invoke-static/range {v48 .. v51}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v6, v48

    invoke-static {v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-static {v5}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->ۣۣۢ۟(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v4

    invoke-static {v3, v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 875
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->۟۟ۢ۠ۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->۟ۦ۟ۤۦ(Ljava/lang/Object;)I

    move-result v4

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->۠ۨۢۥ(Ljava/lang/Object;)Landroid/widget/RadioGroup;

    move-result-object v5

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000019;->۟ۡۨۨۢ(Ljava/lang/Object;)Landroid/widget/RadioButton;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/ۣۡ۟۟;->ۦۣۦۤ(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v5

    invoke-static {v3, v4, v5}, Ladrt/ۣۡ۟۟;->۟۟ۧ۠۟(Ljava/lang/Object;II)V

    return-void
.end method

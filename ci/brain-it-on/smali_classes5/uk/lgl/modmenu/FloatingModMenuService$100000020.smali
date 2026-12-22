.class Luk/lgl/modmenu/FloatingModMenuService$100000020;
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
    name = "100000020"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field isChecked:Z

.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$collapseSub:Landroid/widget/LinearLayout;

.field private final val$text:Ljava/lang/String;

.field private final val$textView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x8

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000020;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x2668s
        0x3fbs
        0x902s
        0x2c91s
        0x2c3fs
        0x9a2s
        0xaf0s
        0x2f6ds
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 59

    move-object/from16 v12, p4

    move-object/from16 v11, p3

    move-object/from16 v10, p2

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v2, v10

    move-object v3, v11

    move-object v4, v12

    move-object v6, v0

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    move-object v7, v1

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000020;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v6, v0

    move-object v7, v2

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000020;->val$collapseSub:Landroid/widget/LinearLayout;

    move-object v6, v0

    move-object v7, v3

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000020;->val$textView:Landroid/widget/TextView;

    move-object v6, v0

    move-object v7, v4

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000020;->val$text:Ljava/lang/String;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000020;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->۟۠۠ۦۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟۠۠ۦۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۡۧ()[S
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000020;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۢۧۥ۠(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;->isChecked:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۤ۟ۡۧ(Ljava/lang/Object;)Landroid/widget/TextView;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;->val$textView:Landroid/widget/TextView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;->val$collapseSub:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۧۦۣۦ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000020;->val$text:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 926
    move-object v0, v11

    move-object v1, v12

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۢۧۥ۠(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x0

    :goto_0
    move v3, v5

    .line 927
    move-object v5, v0

    move v6, v3

    iput-boolean v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000020;->isChecked:Z

    .line 928
    move v5, v3

    if-eqz v5, :cond_1

    .line 929
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۥ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Ladrt/۟ۡۢ۟ۤ;->ۡۡ۠ۢ(Ljava/lang/Object;I)V

    .line 930
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۤ۟ۡۧ(Ljava/lang/Object;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuffer;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v10, v7

    move-object v7, v10

    move-object v8, v10

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۣۡۧ()[S

    move-result-object v50

    const v53, 0x3db

    const v51, 0x0

    const v52, 0x2

    invoke-static/range {v50 .. v53}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v50

    move-object/from16 v8, v50

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۧۦۣۦ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۣۡۧ()[S

    move-result-object v44

    const v47, 0x922

    const v45, 0x2

    const v46, 0x2

    invoke-static/range {v44 .. v47}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v44

    move-object/from16 v7, v44

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 934
    :goto_1
    return-void

    .line 926
    :cond_0
    const/4 v5, 0x1

    goto :goto_0

    .line 933
    :cond_1
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۥ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x8

    invoke-static {v5, v6}, Ladrt/۟ۡۢ۟ۤ;->ۡۡ۠ۢ(Ljava/lang/Object;I)V

    .line 934
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۤ۟ۡۧ(Ljava/lang/Object;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuffer;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v10, v7

    move-object v7, v10

    move-object v8, v10

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۣۡۧ()[S

    move-result-object v39

    const v42, 0x982

    const v40, 0x4

    const v41, 0x2

    invoke-static/range {v39 .. v42}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v8, v39

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۧۦۣۦ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000020;->ۣۡۧ()[S

    move-result-object v48

    const v51, 0xad0

    const v49, 0x6

    const v50, 0x2

    invoke-static/range {v48 .. v51}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v7, v48

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1
.end method

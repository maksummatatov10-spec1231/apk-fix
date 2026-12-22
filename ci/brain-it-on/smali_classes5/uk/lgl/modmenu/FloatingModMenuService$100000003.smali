.class Luk/lgl/modmenu/FloatingModMenuService$100000003;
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
    name = "100000003"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x2e

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000003;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x2b4s
        0x29es
        0x292s
        0x293s
        0x2dds
        0x295s
        0x294s
        0x299s
        0x299s
        0x298s
        0x293s
        0x2d3s
        0x2dds
        0x2afs
        0x298s
        0x290s
        0x298s
        0x290s
        0x29fs
        0x298s
        0x28fs
        0x2dds
        0x289s
        0x295s
        0x298s
        0x2dds
        0x295s
        0x294s
        0x299s
        0x299s
        0x298s
        0x293s
        0x2dds
        0x294s
        0x29es
        0x292s
        0x293s
        0x2dds
        0x28ds
        0x292s
        0x28es
        0x294s
        0x289s
        0x294s
        0x292s
        0x293s
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;)V
    .locals 56

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000003;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000003;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->ۣ۟۟ۡ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟۟ۡ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000003;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000003;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۣ۟۟ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mExpanded:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡ۠۠ۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mCollapsed:Landroid/widget/RelativeLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۨۥۢ()[S
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000003;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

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
    .line 284
    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->ۣ۟۟ۡ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->۟ۡ۠۠ۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Ladrt/ۡ۟ۡۢ;->ۣۦ۠ۥ(Ljava/lang/Object;I)V

    .line 285
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->ۣ۟۟ۡ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->۟ۡ۠۠ۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v3

    const/4 v4, 0x0

    int-to-float v4, v4

    invoke-static {v3, v4}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۤ(Ljava/lang/Object;F)V

    .line 286
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->ۣ۟۟ۡ۠(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->ۣۣ۟۟ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v4, 0x8

    invoke-static {v3, v4}, Ladrt/۟ۡۢ۟ۤ;->ۡۡ۠ۢ(Ljava/lang/Object;I)V

    .line 287
    move-object v3, v1

    invoke-static {v3}, Ladrt/ۣۡ۟۟;->۟ۡ۟ۥۣ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v3

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000003;->۠ۨۥۢ()[S

    move-result-object v27

    const v30, 0x2fd

    const v28, 0x0

    const v29, 0x2e

    invoke-static/range {v27 .. v30}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v4, v27

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V

    return-void
.end method

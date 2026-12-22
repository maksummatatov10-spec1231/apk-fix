.class Luk/lgl/modmenu/FloatingModMenuService$100000006;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000006"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$handler:Landroid/os/Handler;

.field viewLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0xad

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000006;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x12cs
        0x11es
        0x109s
        0x11as
        0x15fs
        0x10fs
        0x10ds
        0x11as
        0x119s
        0x11as
        0x10ds
        0x11as
        0x111s
        0x11cs
        0x11as
        0x10cs
        0x15fs
        0x108s
        0x11es
        0x10cs
        0x15fs
        0x11ds
        0x11as
        0x11as
        0x111s
        0x15fs
        0x11as
        0x111s
        0x11es
        0x11ds
        0x113s
        0x11as
        0x11bs
        0x151s
        0x15fs
        0x128s
        0x11es
        0x116s
        0x10bs
        0x116s
        0x111s
        0x118s
        0x15fs
        0x119s
        0x110s
        0x10ds
        0x15fs
        0x118s
        0x11es
        0x112s
        0x11as
        0x15fs
        0x113s
        0x116s
        0x11ds
        0x15fs
        0x10bs
        0x110s
        0x15fs
        0x11ds
        0x11as
        0x15fs
        0x113s
        0x110s
        0x11es
        0x11bs
        0x11as
        0x11bs
        0x151s
        0x151s
        0x151s
        0x175s
        0x175s
        0x139s
        0x110s
        0x10ds
        0x11cs
        0x11as
        0x15fs
        0x113s
        0x110s
        0x11es
        0x11bs
        0x15fs
        0x112s
        0x11as
        0x111s
        0x10as
        0x15fs
        0x112s
        0x11es
        0x106s
        0x15fs
        0x111s
        0x110s
        0x10bs
        0x15fs
        0x11es
        0x10fs
        0x10fs
        0x113s
        0x106s
        0x15fs
        0x112s
        0x110s
        0x11bs
        0x10cs
        0x15fs
        0x116s
        0x111s
        0x10cs
        0x10bs
        0x11es
        0x111s
        0x10bs
        0x113s
        0x106s
        0x151s
        0x15fs
        0x126s
        0x110s
        0x10as
        0x15fs
        0x108s
        0x110s
        0x10as
        0x113s
        0x11bs
        0x15fs
        0x111s
        0x11as
        0x11as
        0x11bs
        0x15fs
        0x10bs
        0x110s
        0x15fs
        0x10ds
        0x11as
        0x11es
        0x11cs
        0x10bs
        0x116s
        0x109s
        0x11es
        0x10bs
        0x11as
        0x15fs
        0x10bs
        0x117s
        0x11as
        0x112s
        0x15fs
        0x11es
        0x118s
        0x11es
        0x116s
        0x111s
        0x934s
        0x91ds
        0x900s
        0x911s
        0x917s
        0x952s
        0x91es
        0x91ds
        0x913s
        0x916s
        0x952s
        0x91fs
        0x917s
        0x91cs
        0x907s
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/os/Handler;)V
    .locals 57

    move-object/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v2, v8

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Luk/lgl/modmenu/FloatingModMenuService$100000006;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Luk/lgl/modmenu/FloatingModMenuService$100000006;->val$handler:Landroid/os/Handler;

    move-object v4, v0

    const/4 v5, 0x0

    iput-boolean v5, v4, Luk/lgl/modmenu/FloatingModMenuService$100000006;->viewLoaded:Z

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000006;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟۠ۦۣۨ(Ljava/lang/Object;)[Ljava/lang/String;
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-virtual {p0}, Luk/lgl/modmenu/FloatingModMenuService;->getFeatureList()[Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۤ۟(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->stopChecking:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۧۡۦۦ(Ljava/lang/Object;ILjava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Luk/lgl/modmenu/FloatingModMenuService;->access$1000026(Luk/lgl/modmenu/FloatingModMenuService;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۠۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Luk/lgl/modmenu/FloatingModMenuService;->access$1000047(Luk/lgl/modmenu/FloatingModMenuService;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۠ۢۦ(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000006;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000006;->viewLoaded:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۢۧ()[S
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000006;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣ۠۠ۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, [Ljava/lang/String;

    check-cast p2, Landroid/widget/LinearLayout;

    invoke-static {p0, p1, p2}, Luk/lgl/modmenu/FloatingModMenuService;->access$1000018(Luk/lgl/modmenu/FloatingModMenuService;[Ljava/lang/String;Landroid/widget/LinearLayout;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۣۤ۠ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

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

.method public static ۤۢۥۥ(Ljava/lang/Object;)Landroid/os/Handler;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000006;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000006;->val$handler:Landroid/os/Handler;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۤۧۧۨ(Ljava/lang/Object;)Z
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-virtual {p0}, Luk/lgl/modmenu/FloatingModMenuService;->isGameLibLoaded()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000006;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000006;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 57
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v6, p0

    .prologue
    .line 352
    move-object v0, v6

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۧۥۦۥ()Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۤۧۧۨ(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->۟ۤ۟(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 353
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->۠ۢۦ(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 354
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۣۤ۠ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v2

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->۠ۢۧ()[S

    move-result-object v42

    const v45, 0x17f

    const v43, 0x0

    const v44, 0x9e

    invoke-static/range {v42 .. v45}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v4, v42

    invoke-static {v3, v4}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->۠۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    invoke-static {v2, v3}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 355
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۣۤ۠ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v2

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    const/16 v4, -0x64

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->۠ۢۧ()[S

    move-result-object v29

    const v32, 0x972

    const v30, 0x9e

    const v31, 0xf

    invoke-static/range {v29 .. v32}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v5, v29

    invoke-static {v3, v4, v5}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->۟ۧۡۦۦ(Ljava/lang/Object;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v3

    invoke-static {v2, v3}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 356
    move-object v2, v0

    const/4 v3, 0x1

    iput-boolean v3, v2, Luk/lgl/modmenu/FloatingModMenuService$100000006;->viewLoaded:Z

    .line 358
    :cond_0
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۤۢۥۥ(Ljava/lang/Object;)Landroid/os/Handler;

    move-result-object v2

    move-object v3, v0

    const/16 v4, 0x258

    int-to-long v4, v4

    invoke-static {v2, v3, v4, v5}, Ladrt/ۣۡ۟۟;->ۣۣۦ۟(Ljava/lang/Object;Ljava/lang/Object;J)Z

    move-result v2

    .line 361
    :goto_0
    return-void

    .line 360
    :cond_1
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۣۤ۠ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {v2}, Ladrt/ۡ۟ۡۢ;->۟ۤۢۦۢ(Ljava/lang/Object;)V

    .line 361
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v2

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->۟۠ۦۣۨ(Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۧ۟ۡ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۣۤ۠ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-static {v2, v3, v4}, Luk/lgl/modmenu/FloatingModMenuService$100000006;->ۣ۠۠ۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0
.end method

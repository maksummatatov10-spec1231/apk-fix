.class Luk/lgl/modmenu/FloatingModMenuService$100000011;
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
    name = "100000011"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x1a

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000011;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0xab7s
        0xab8s
        0xab2s
        0xaa4s
        0xab9s
        0xabfs
        0xab2s
        0xaf8s
        0xabfs
        0xab8s
        0xaa2s
        0xab3s
        0xab8s
        0xaa2s
        0xaf8s
        0xab7s
        0xab5s
        0xaa2s
        0xabfs
        0xab9s
        0xab8s
        0xaf8s
        0xa80s
        0xa9fs
        0xa93s
        0xa81s
    .end array-data
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;Ljava/lang/String;)V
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

    iput-object v5, v4, Luk/lgl/modmenu/FloatingModMenuService$100000011;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Luk/lgl/modmenu/FloatingModMenuService$100000011;->val$url:Ljava/lang/String;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000011;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000011;->ۦۦۣ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟ۧۥۣ۠(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000011;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000011;->val$url:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥ۟ۡۦ()[S
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000011;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۦۦۣ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000011;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000011;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    .prologue
    .line 630
    move-object v0, v9

    move-object v1, v10

    new-instance v5, Landroid/content/Intent;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000011;->ۥ۟ۡۦ()[S

    move-result-object v41

    const v44, 0xad6

    const v42, 0x0

    const v43, 0x1a

    invoke-static/range {v41 .. v44}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v7, v41

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v3, v5

    .line 631
    move-object v5, v3

    const/high16 v6, 0x10000000

    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۤۧۡ(Ljava/lang/Object;I)Landroid/content/Intent;

    move-result-object v5

    .line 632
    move-object v5, v3

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000011;->۟ۧۥۣ۠(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۧۥ۠ۡ(Ljava/lang/Object;)Landroid/net/Uri;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v5

    .line 633
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000011;->ۦۦۣ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    move-object v6, v3

    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۤ۠ۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

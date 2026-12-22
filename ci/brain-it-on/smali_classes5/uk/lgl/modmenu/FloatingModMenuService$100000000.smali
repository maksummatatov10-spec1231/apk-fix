.class Luk/lgl/modmenu/FloatingModMenuService$100000000;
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
    name = "100000000"
.end annotation


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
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

    iput-object v5, v4, Luk/lgl/modmenu/FloatingModMenuService$100000000;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Luk/lgl/modmenu/FloatingModMenuService$100000000;->val$handler:Landroid/os/Handler;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000000;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000000;->۟ۦۥۣۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟ۡۥۤۢ(Ljava/lang/Object;)Landroid/os/Handler;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000000;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000000;->val$handler:Landroid/os/Handler;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۣ۟ۧ(Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-static {p0}, Luk/lgl/modmenu/FloatingModMenuService;->access$1000054(Luk/lgl/modmenu/FloatingModMenuService;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۟ۦۥۣۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000000;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000000;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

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

    move-object/from16 v6, p0

    .prologue
    .line 130
    move-object v0, v6

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000000;->۟ۦۥۣۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000000;->ۣۣ۟ۧ(Ljava/lang/Object;)V

    .line 131
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$100000000;->۟ۡۥۤۢ(Ljava/lang/Object;)Landroid/os/Handler;

    move-result-object v2

    move-object v3, v0

    const/16 v4, 0x3e8

    int-to-long v4, v4

    invoke-static {v2, v3, v4, v5}, Ladrt/ۣۡ۟۟;->ۣۣۦ۟(Ljava/lang/Object;Ljava/lang/Object;J)Z

    move-result v2

    return-void
.end method

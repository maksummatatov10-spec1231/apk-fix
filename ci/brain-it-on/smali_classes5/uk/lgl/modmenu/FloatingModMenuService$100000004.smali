.class Luk/lgl/modmenu/FloatingModMenuService$100000004;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000004"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x13

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000004;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x663s
        0x64bs
        0x640s
        0x65bs
        0x60es
        0x65ds
        0x64bs
        0x65cs
        0x658s
        0x647s
        0x64ds
        0x64bs
        0x60es
        0x645s
        0x647s
        0x642s
        0x642s
        0x64bs
        0x64as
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

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000004;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000004;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000004;->ۥ۠۟ۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟ۦۢ۟ۥ()[S
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService$100000004;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۥ۠۟ۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000004;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000004;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 57

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 292
    move-object v0, v6

    move-object v1, v7

    move-object v3, v1

    invoke-static {v3}, Ladrt/ۣۡ۟۟;->۟ۡ۟ۥۣ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v3

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService$100000004;->۟ۦۢ۟ۥ()[S

    move-result-object v27

    const v30, 0x62e

    const v28, 0x0

    const v29, 0x13

    invoke-static/range {v27 .. v30}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v4, v27

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V

    .line 293
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000004;->ۥ۠۟ۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Ladrt/ۡ۟ۡۢ;->۟ۢۡ۟ۥ(Ljava/lang/Object;)V

    .line 294
    const/4 v3, 0x0

    move v0, v3

    return v0
.end method

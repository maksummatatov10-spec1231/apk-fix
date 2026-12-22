.class Luk/lgl/MainActivity$100000001;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000001"
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field private final val$context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x25

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/MainActivity$100000001;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x5c8s
        0x5d6s
        0x593s
        0x5d1s
        0x5das
        0x5d1s
        0x593s
        0x5d0s
        0x5d2s
        0x5d9s
        0x5d0s
        0x5d8s
        0x5d3s
        0x5c8s
        0x593s
        0x5fbs
        0x5d1s
        0x5d2s
        0x5dcs
        0x5c9s
        0x5d4s
        0x5d3s
        0x5das
        0x5f0s
        0x5d2s
        0x5d9s
        0x5f0s
        0x5d8s
        0x5d3s
        0x5c8s
        0x5ees
        0x5d8s
        0x5cfs
        0x5cbs
        0x5d4s
        0x5des
        0x5d8s
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 56

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Luk/lgl/MainActivity$100000001;->val$context:Landroid/content/Context;

    return-void
.end method

.method public static ۡ۟۟۟()[S
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Luk/lgl/MainActivity$100000001;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣۤ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/MainActivity$100000001;

    iget-object v1, p0, Luk/lgl/MainActivity$100000001;->val$context:Landroid/content/Context;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v13, p0

    .prologue
    .line 73
    move-object v0, v13

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/MainActivity$100000001;->ۣۤ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v4

    new-instance v5, Landroid/content/Intent;

    move-object v12, v5

    move-object v5, v12

    move-object v6, v12

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/MainActivity$100000001;->ۣۤ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v7

    :try_start_0
    invoke-static/range {}, Luk/lgl/MainActivity$100000001;->ۡ۟۟۟()[S

    move-result-object v32

    const v35, 0x5bd

    const v33, 0x0

    const v34, 0x25

    invoke-static/range {v32 .. v35}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v8, v32

    invoke-static {v8}, Ladrt/ۣۡ۟۟;->ۥۥۡ(Ljava/lang/Object;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v4, v5}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۧۥۣۤ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/ComponentName;

    move-result-object v4

    return-void

    :catch_0
    move-exception v4

    move-object v2, v4

    new-instance v4, Ljava/lang/NoClassDefFoundError;

    move-object v12, v4

    move-object v4, v12

    move-object v5, v12

    move-object v6, v2

    invoke-static {v6}, Ladrt/ۣۡ۟۟;->ۤۦۣۡ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v4
.end method

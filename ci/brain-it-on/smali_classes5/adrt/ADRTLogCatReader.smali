.class public Ladrt/ADRTLogCatReader;
.super Ljava/lang/Object;
.source "ADRTLogCatReader.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static context:Landroid/content/Context;

.field private static final short:[S


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x1a

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Ladrt/ADRTLogCatReader;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x906s
        0x925s
        0x92ds
        0x909s
        0x92bs
        0x93es
        0xb16s
        0xb15s
        0xb1ds
        0xb19s
        0xb1bs
        0xb0es
        0xb5as
        0xb57s
        0xb0cs
        0xb5as
        0xb0es
        0xb12s
        0xb08s
        0xb1fs
        0xb1bs
        0xb1es
        0xb0es
        0xb13s
        0xb17s
        0xb1fs
    .end array-data
.end method

.method public constructor <init>()V
    .locals 53

    move-object/from16 v2, p0

    .prologue
    .line 7
    move-object v0, v2

    move-object v1, v0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onContext(Landroid/content/Context;Ljava/lang/String;)V
    .locals 61

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 13
    move-object v0, v10

    move-object v1, v11

    invoke-static {}, Ladrt/ADRTLogCatReader;->۟۠ۨ۠ۡ()Landroid/content/Context;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 36
    :goto_0
    return-void

    .line 14
    :cond_0
    move-object v5, v0

    invoke-static {v5}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۨ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v5

    sput-object v5, Ladrt/ADRTLogCatReader;->context:Landroid/content/Context;

    .line 16
    const/4 v5, 0x0

    move-object v6, v0

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->ۣۣۨۧ(Ljava/lang/Object;)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۣۡ۟۟;->ۣۡۧۤ(Ljava/lang/Object;)I

    move-result v6

    const/4 v7, 0x2

    and-int/lit8 v6, v6, 0x2

    if-eq v5, v6, :cond_1

    const/4 v5, 0x1

    :goto_1
    move v2, v5

    .line 17
    move v5, v2

    if-nez v5, :cond_2

    .line 19
    goto :goto_0

    .line 16
    :cond_1
    const/4 v5, 0x0

    goto :goto_1

    .line 24
    :cond_2
    move-object v5, v0

    :try_start_0
    invoke-static {v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۢۢۤ(Ljava/lang/Object;)Landroid/content/pm/PackageManager;

    move-result-object v5

    move-object v3, v5

    .line 25
    move-object v5, v3

    move-object v6, v1

    const/16 v7, 0x80

    invoke-static {v5, v6, v7}, Ladrt/ۣۡ۟۟;->۟۟ۦ۟(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v5

    move-object v4, v5

    .line 32
    invoke-static {}, Ladrt/ADRTLogCatReader;->۟۠ۨ۠ۡ()Landroid/content/Context;

    move-result-object v5

    move-object v6, v1

    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->ۥۥ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 34
    new-instance v5, Ljava/lang/Thread;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    new-instance v7, Ladrt/ADRTLogCatReader;

    move-object v9, v7

    move-object v7, v9

    move-object v8, v9

    invoke-direct {v8}, Ladrt/ADRTLogCatReader;-><init>()V

    invoke-static/range {}, Ladrt/ADRTLogCatReader;->۟ۦ۠ۥۧ()[S

    move-result-object v38

    const v41, 0x94a

    const v39, 0x0

    const v40, 0x6

    invoke-static/range {v38 .. v41}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v8, v38

    invoke-direct {v6, v7, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    move-object v3, v5

    .line 35
    move-object v5, v3

    invoke-static {v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡ۠ۢۨ(Ljava/lang/Object;)V

    .line 36
    goto :goto_0

    .line 27
    :catch_0
    move-exception v5

    move-object v3, v5

    .line 29
    goto :goto_0
.end method

.method public static ۟۠ۨ۠ۡ()Landroid/content/Context;
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    sget-object v0, Ladrt/ADRTLogCatReader;->context:Landroid/content/Context;

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۦ۠ۥۧ()[S
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    sget-object v0, Ladrt/ADRTLogCatReader;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 61

    move-object/from16 v10, p0

    .prologue
    .line 42
    move-object v0, v10

    :try_start_0
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۨ۠()Ljava/lang/Runtime;

    move-result-object v4

    invoke-static/range {}, Ladrt/ADRTLogCatReader;->۟ۦ۠ۥۧ()[S

    move-result-object v45

    const v48, 0xb7a

    const v46, 0x6

    const v47, 0x14

    invoke-static/range {v45 .. v48}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v5, v45

    invoke-static {v4, v5}, Ladrt/ۡ۟ۡۢ;->۟۟ۡ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Process;

    move-result-object v4

    move-object v1, v4

    .line 43
    new-instance v4, Ljava/io/BufferedReader;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    new-instance v6, Ljava/io/InputStreamReader;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    move-object v8, v1

    invoke-static {v8}, Ladrt/ۡ۟ۡۢ;->۟ۢۡۧۤ(Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v7, 0x14

    invoke-direct {v5, v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, v4

    .line 45
    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 46
    :goto_0
    move-object v4, v2

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۢۨۢ۟(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    move-object v3, v5

    if-eqz v4, :cond_0

    .line 48
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    const/4 v6, 0x0

    move-object v7, v3

    aput-object v7, v5, v6

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧۤ۟(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 57
    :cond_0
    :goto_1
    return-void

    .line 54
    :catch_0
    move-exception v4

    move-object v1, v4

    goto :goto_1
.end method

.class public Luk/lgl/modmenu/Logcat;
.super Ljava/lang/Object;
.source "Logcat.java"


# static fields
.field private static final short:[S


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x114

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/Logcat;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0xce2s
        0xce1s
        0xce9s
        0xceds
        0xcefs
        0xcfas
        0xcaes
        0xca3s
        0xceds
        0x242s
        0x261s
        0x269s
        0x26ds
        0x26fs
        0x27as
        0x22es
        0x26ds
        0x262s
        0x26bs
        0x26fs
        0x27cs
        0x26bs
        0x26as
        0x32ds
        0x311s
        0x31cs
        0x30bs
        0x31cs
        0x359s
        0x30es
        0x318s
        0x30as
        0x359s
        0x318s
        0x317s
        0x359s
        0x31cs
        0x30bs
        0x30bs
        0x316s
        0x30bs
        0x359s
        0x30as
        0x318s
        0x30fs
        0x310s
        0x317s
        0x31es
        0x359s
        0x315s
        0x316s
        0x31es
        0x31as
        0x318s
        0x30ds
        0x359s
        0x30ds
        0x316s
        0x359s
        0x31fs
        0x310s
        0x315s
        0x31cs
        0xc08s
        0xc0bs
        0xc03s
        0xc07s
        0xc05s
        0xc10s
        0xc44s
        0xc49s
        0xc00s
        0xbe4s
        0xbb8s
        0xbbfs
        0xba4s
        0xbb9s
        0xbaas
        0xbacs
        0xbaes
        0xbe4s
        0xbaes
        0xba6s
        0xbbes
        0xba7s
        0xbaas
        0xbbfs
        0xbaes
        0xbafs
        0xbe4s
        0xbfbs
        0xbe4s
        0xb8fs
        0xba4s
        0xba8s
        0xbbes
        0xba6s
        0xbaes
        0xba5s
        0xbbfs
        0xbb8s
        0xbe4s
        0x282s
        0x2e0s
        0x2c2s
        0x2c9s
        0x28ds
        0x2c0s
        0x2c8s
        0x2c3s
        0x2d8s
        0x28ds
        0x2c1s
        0x2c2s
        0x2cas
        0x28ds
        0x280s
        0x28ds
        0x626s
        0x67cs
        0x670s
        0x67cs
        0x21bs
        0x238s
        0x230s
        0x234s
        0x236s
        0x223s
        0x277s
        0x224s
        0x236s
        0x221s
        0x232s
        0x233s
        0x277s
        0x224s
        0x222s
        0x234s
        0x234s
        0x232s
        0x224s
        0x224s
        0x231s
        0x222s
        0x23bs
        0x23bs
        0x22es
        0x277s
        0x223s
        0x238s
        0x26ds
        0x277s
        0x8d6s
        0x8f5s
        0x8fds
        0x8f9s
        0x8fbs
        0x8ees
        0x8bas
        0x8e9s
        0x8fbs
        0x8ecs
        0x8ffs
        0x8fes
        0x8bas
        0x8e9s
        0x8efs
        0x8f9s
        0x8f9s
        0x8ffs
        0x8e9s
        0x8e9s
        0x8fcs
        0x8efs
        0x8f6s
        0x8f6s
        0x8e3s
        0x8bas
        0x8ees
        0x8f5s
        0x8a0s
        0x8bas
        0x8e3s
        0x3bds
        0x3dfs
        0x3fds
        0x3f6s
        0x3b2s
        0x3dfs
        0x3f7s
        0x3fcs
        0x3e7s
        0x60cs
        0x630s
        0x63ds
        0x62as
        0x63ds
        0x678s
        0x62fs
        0x639s
        0x62bs
        0x678s
        0x639s
        0x636s
        0x678s
        0x63ds
        0x62as
        0x62as
        0x637s
        0x62as
        0x678s
        0x62bs
        0x639s
        0x62es
        0x631s
        0x636s
        0x63fs
        0x678s
        0x634s
        0x637s
        0x63fs
        0x63bs
        0x639s
        0x62cs
        0x678s
        0x62cs
        0x637s
        0x678s
        0x63es
        0x631s
        0x634s
        0x63ds
        0x662s
        0x678s
        0x846s
        0x87as
        0x877s
        0x860s
        0x877s
        0x832s
        0x865s
        0x873s
        0x861s
        0x832s
        0x873s
        0x87cs
        0x832s
        0x877s
        0x860s
        0x860s
        0x87ds
        0x860s
        0x832s
        0x861s
        0x873s
        0x864s
        0x87bs
        0x87cs
        0x875s
        0x832s
        0x87es
        0x87ds
        0x875s
        0x871s
        0x873s
        0x866s
        0x832s
        0x866s
        0x87ds
        0x832s
        0x874s
        0x87bs
        0x87es
        0x877s
        0x828s
        0x832s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 54

    move-object/from16 v3, p0

    .prologue
    .line 67
    move-object v0, v3

    move-object v2, v0

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Clear(Landroid/content/Context;)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p0

    .prologue
    .line 18
    move-object v0, v7

    :try_start_0
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۨ۠()Ljava/lang/Runtime;

    move-result-object v4

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v40

    const v43, 0xc8e

    const v41, 0x0

    const v42, 0x9

    invoke-static/range {v40 .. v43}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v40

    move-object/from16 v5, v40

    invoke-static {v4, v5}, Ladrt/ۡ۟ۡۢ;->۟۟ۡ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Process;

    move-result-object v4

    .line 19
    move-object v4, v0

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v37

    const v40, 0x20e

    const v38, 0x9

    const v39, 0xe

    invoke-static/range {v37 .. v40}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v5, v37

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    :goto_0
    return-void

    .line 19
    :catch_0
    move-exception v4

    move-object v2, v4

    .line 21
    move-object v4, v0

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v31

    const v34, 0x379

    const v32, 0x17

    const v33, 0x28

    invoke-static/range {v31 .. v34}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v5, v31

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V

    .line 22
    move-object v4, v2

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟۟۟(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static Save(Landroid/content/Context;)V
    .locals 72
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    move-object/from16 v21, p0

    .prologue
    .line 27
    move-object/from16 v1, v21

    const/4 v14, 0x0

    check-cast v14, Ljava/io/File;

    move-object v3, v14

    .line 29
    :try_start_0
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۨ۠()Ljava/lang/Runtime;

    move-result-object v14

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v58

    const v61, 0xc64

    const v59, 0x3f

    const v60, 0x9

    invoke-static/range {v58 .. v61}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v58

    move-object/from16 v15, v58

    invoke-static {v14, v15}, Ladrt/ۡ۟ۡۢ;->۟۟ۡ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Process;

    move-result-object v14

    move-object v4, v14

    .line 30
    new-instance v14, Ljava/io/BufferedReader;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    new-instance v16, Ljava/io/InputStreamReader;

    move-object/from16 v20, v16

    move-object/from16 v16, v20

    move-object/from16 v17, v20

    move-object/from16 v18, v4

    invoke-static/range {v18 .. v18}, Ladrt/ۡ۟ۡۢ;->۟ۢۡۧۤ(Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct/range {v15 .. v16}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v5, v14

    .line 33
    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object v6, v14

    .line 34
    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v14

    move-object v7, v14

    .line 35
    :goto_0
    move-object v14, v5

    invoke-static {v14}, Ladrt/ۡ۟ۡۢ;->ۢۨۢ۟(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    move-object v7, v15

    if-nez v14, :cond_0

    .line 38
    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣ۠ۥۡ()J

    move-result-wide v14

    const-wide/16 v16, 0x3e8

    div-long v14, v14, v16

    move-wide v8, v14

    .line 39
    invoke-static/range {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v14

    const/16 v15, 0x1e

    if-lt v14, v15, :cond_1

    .line 40
    new-instance v14, Ljava/io/File;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v58

    const v61, 0xbcb

    const v59, 0x48

    const v60, 0x1e

    invoke-static/range {v58 .. v61}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v58

    move-object/from16 v16, v58

    invoke-direct/range {v15 .. v16}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v3, v14

    .line 45
    :goto_1
    new-instance v14, Ljava/io/File;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    move-object/from16 v16, v3

    invoke-static/range {v16 .. v16}, Ladrt/ۡ۟ۡۢ;->۠ۤۢۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-direct/range {v15 .. v16}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v10, v14

    .line 46
    move-object v14, v10

    invoke-static {v14}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۦ۟۟(Ljava/lang/Object;)Z

    move-result v14

    .line 48
    new-instance v14, Ljava/io/File;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v20, v16

    move-object/from16 v16, v20

    move-object/from16 v17, v20

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v17, Ljava/lang/StringBuffer;

    move-object/from16 v20, v17

    move-object/from16 v17, v20

    move-object/from16 v18, v20

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v20, v18

    move-object/from16 v18, v20

    move-object/from16 v19, v20

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v19, v3

    invoke-static/range {v18 .. v19}, Ladrt/ۡ۟ۡۢ;->۟ۥۢ۟ۨ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v45

    const v48, 0x2ad

    const v46, 0x66

    const v47, 0x10

    invoke-static/range {v45 .. v48}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v19, v45

    invoke-static/range {v18 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v17

    move-object/from16 v18, v1

    invoke-static/range {v18 .. v18}, Ladrt/ۡ۟ۡۢ;->ۨۤۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v42

    const v45, 0x608

    const v43, 0x76

    const v44, 0x4

    invoke-static/range {v42 .. v45}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v17, v42

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-direct/range {v15 .. v16}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v11, v14

    .line 49
    move-object v14, v11

    invoke-static {v14}, Ladrt/ۡ۟ۡۢ;->ۤ۠ۢۦ(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v14

    .line 53
    :try_start_1
    new-instance v14, Ljava/io/BufferedWriter;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    new-instance v16, Ljava/io/FileWriter;

    move-object/from16 v20, v16

    move-object/from16 v16, v20

    move-object/from16 v17, v20

    move-object/from16 v18, v11

    invoke-direct/range {v17 .. v18}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct/range {v15 .. v16}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    move-object v12, v14

    .line 54
    move-object v14, v12

    move-object v15, v6

    invoke-static {v15}, Ladrt/ۡ۟ۡۢ;->ۣ۟۠ۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۨۦۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/io/Writer;

    move-result-object v14

    .line 55
    move-object v14, v12

    invoke-static {v14}, Ladrt/ۡ۟ۡۢ;->ۡۢۢۤ(Ljava/lang/Object;)V

    .line 56
    move-object v14, v12

    invoke-static {v14}, Ladrt/ۡ۟ۡۢ;->۟۟ۦۧۡ(Ljava/lang/Object;)V

    .line 57
    move-object v14, v1

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v43

    const v46, 0x257

    const v44, 0x7a

    const v45, 0x1e

    invoke-static/range {v43 .. v46}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v43

    move-object/from16 v16, v43

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    move-object/from16 v16, v11

    invoke-static/range {v16 .. v16}, Ladrt/ۣۡ۟۟;->ۡۡۥۣ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    invoke-static/range {v14 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v14

    invoke-static {v14}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V

    .line 58
    move-object v14, v1

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v46

    const v49, 0x89a

    const v47, 0x98

    const v48, 0x1e

    invoke-static/range {v46 .. v49}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v16, v46

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    move-object/from16 v16, v11

    invoke-static/range {v16 .. v16}, Ladrt/ۣۡ۟۟;->ۡۡۥۣ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    invoke-static/range {v14 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v14

    invoke-static {v14}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 65
    :goto_2
    return-void

    .line 36
    :cond_0
    move-object v14, v6

    :try_start_2
    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v16, v7

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v29

    const v32, 0x8e9

    const v30, 0xb6

    const v31, 0x1

    invoke-static/range {v29 .. v32}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v16, v29

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->ۣ۟ۦۡۨ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v14

    goto/16 :goto_0

    .line 42
    :cond_1
    new-instance v14, Ljava/io/File;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v20, v16

    move-object/from16 v16, v20

    move-object/from16 v17, v20

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v17, v1

    const/16 v18, 0x0

    check-cast v18, Ljava/lang/String;

    invoke-static/range {v17 .. v18}, Ladrt/ۣۡ۟۟;->۟ۧۤ۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/io/File;

    move-result-object v17

    invoke-static/range {v16 .. v17}, Ladrt/ۡ۟ۡۢ;->۟ۥۢ۟ۨ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v51

    const v54, 0x392

    const v52, 0xb7

    const v53, 0x9

    invoke-static/range {v51 .. v54}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v17, v51

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-direct/range {v15 .. v16}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v3, v14

    goto/16 :goto_1

    .line 58
    :catch_0
    move-exception v14

    move-object v12, v14

    .line 60
    move-object v14, v1

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v58

    const v61, 0x658

    const v59, 0xc0

    const v60, 0x2a

    invoke-static/range {v58 .. v61}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v58

    move-object/from16 v16, v58

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    move-object/from16 v16, v12

    invoke-static/range {v16 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۧۨۥ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    invoke-static/range {v14 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v14

    invoke-static {v14}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V

    .line 61
    move-object v14, v12

    invoke-static {v14}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟۟۟(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_2

    :catch_1
    move-exception v14

    move-object v4, v14

    .line 64
    move-object v14, v1

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/Logcat;->ۦۥۨ۠()[S

    move-result-object v51

    const v54, 0x812

    const v52, 0xea

    const v53, 0x2a

    invoke-static/range {v51 .. v54}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v16, v51

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    move-object/from16 v16, v4

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۢۨۧ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    invoke-static/range {v14 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۟ۢۨ۠(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/widget/Toast;

    move-result-object v14

    invoke-static {v14}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۧۥۡ(Ljava/lang/Object;)V

    .line 65
    move-object v14, v4

    invoke-static {v14}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟۟۟(Ljava/lang/Object;)V

    goto/16 :goto_2
.end method

.method public static ۦۥۨ۠()[S
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/Logcat;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

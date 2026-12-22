.class public Ladrt/ADRTSender;
.super Ljava/lang/Object;
.source "ADRTSender.java"


# static fields
.field private static context:Landroid/content/Context;

.field private static debuggerPackageName:Ljava/lang/String;

.field private static final short:[S


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0xea

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Ladrt/ADRTSender;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x94ds
        0x941s
        0x943s
        0x900s
        0x94fs
        0x94as
        0x95cs
        0x95as
        0x900s
        0x96cs
        0x97cs
        0x96bs
        0x96fs
        0x965s
        0x97es
        0x961s
        0x967s
        0x960s
        0x97as
        0x971s
        0x966s
        0x967s
        0x97as
        0x7b4s
        0x7a5s
        0x7a7s
        0x7afs
        0x7a5s
        0x7a3s
        0x7a1s
        0x695s
        0x682s
        0x691s
        0x68as
        0x682s
        0x681s
        0x68fs
        0x686s
        0x690s
        0x766s
        0x771s
        0x762s
        0x779s
        0x771s
        0x772s
        0x77cs
        0x775s
        0x746s
        0x771s
        0x77cs
        0x765s
        0x775s
        0x763s
        0x757s
        0x740s
        0x753s
        0x748s
        0x740s
        0x743s
        0x74ds
        0x744s
        0x76as
        0x748s
        0x74fs
        0x745s
        0x752s
        0x4d5s
        0x4d2s
        0x4c7s
        0x4c5s
        0x4cds
        0x4ebs
        0x4c3s
        0x4d2s
        0x4ces
        0x4c9s
        0x4c2s
        0x4d5s
        0x56as
        0x56ds
        0x578s
        0x57as
        0x572s
        0x555s
        0x576s
        0x57as
        0x578s
        0x56ds
        0x570s
        0x576s
        0x577s
        0x56as
        0xbf4s
        0xbf3s
        0xbe6s
        0xbe4s
        0xbecs
        0xbcbs
        0xbe8s
        0xbe4s
        0xbe6s
        0xbf3s
        0xbees
        0xbe8s
        0xbe9s
        0xbccs
        0xbees
        0xbe9s
        0xbe3s
        0xbf4s
        0xad6s
        0xadas
        0xad8s
        0xa9bs
        0xad4s
        0xad1s
        0xac7s
        0xac1s
        0xa9bs
        0xaf6s
        0xafas
        0xafbs
        0xafbs
        0xaf0s
        0xaf6s
        0xae1s
        0x1b4s
        0x1a5s
        0x1a7s
        0x1afs
        0x1a5s
        0x1a3s
        0x1a1s
        0x668s
        0x664s
        0x666s
        0x625s
        0x66as
        0x66fs
        0x679s
        0x67fs
        0x625s
        0x64ds
        0x642s
        0x64es
        0x647s
        0x64fs
        0x658s
        0x808s
        0x819s
        0x81bs
        0x813s
        0x819s
        0x81fs
        0x81ds
        0xb8ds
        0xb9cs
        0xb89s
        0xb95s
        0xc3cs
        0xc33s
        0xc3fs
        0xc36s
        0xc3es
        0xc29s
        0x848s
        0x847s
        0x84bs
        0x842s
        0x84as
        0x878s
        0x84fs
        0x842s
        0x85bs
        0x84bs
        0x85ds
        0x807s
        0x808s
        0x804s
        0x80ds
        0x805s
        0x82as
        0x808s
        0x80fs
        0x805s
        0x812s
        0x1a3s
        0x1afs
        0x1ads
        0x1ees
        0x1a1s
        0x1a4s
        0x1b2s
        0x1b4s
        0x1ees
        0x18cs
        0x18fs
        0x187s
        0x183s
        0x181s
        0x194s
        0x19fs
        0x185s
        0x18es
        0x194s
        0x192s
        0x189s
        0x185s
        0x193s
        0xbfbs
        0xbfes
        0xbf9s
        0xbf2s
        0xbe4s
        0x595s
        0x599s
        0x59bs
        0x5d8s
        0x597s
        0x592s
        0x584s
        0x582s
        0x5d8s
        0x5a5s
        0x5a2s
        0x5b9s
        0x5a6s
        0x28ds
        0x29cs
        0x29es
        0x296s
        0x29cs
        0x29as
        0x298s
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
    .locals 54

    move-object/from16 v4, p1

    move-object/from16 v3, p0

    .prologue
    .line 14
    move-object v0, v3

    move-object v1, v4

    move-object v2, v0

    sput-object v2, Ladrt/ADRTSender;->context:Landroid/content/Context;

    .line 15
    move-object v2, v1

    sput-object v2, Ladrt/ADRTSender;->debuggerPackageName:Ljava/lang/String;

    .line 16
    return-void
.end method

.method public static sendBreakpointHit(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v18, p6

    move-object/from16 v17, p5

    move-object/from16 v16, p4

    move-object/from16 v15, p3

    move-object/from16 v14, p2

    move-object/from16 v13, p1

    move-object/from16 v12, p0

    .prologue
    .line 40
    move-object v0, v12

    move-object v1, v13

    move-object v2, v14

    move-object v3, v15

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    new-instance v8, Landroid/content/Intent;

    move-object v11, v8

    move-object v8, v11

    move-object v9, v11

    invoke-direct {v9}, Landroid/content/Intent;-><init>()V

    move-object v7, v8

    .line 41
    move-object v8, v7

    invoke-static {}, Ladrt/ADRTSender;->۠ۥۨۧ()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۥ۠(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 42
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v30

    const v33, 0x92e

    const v31, 0x0

    const v32, 0x17

    invoke-static/range {v30 .. v33}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v9, v30

    invoke-static {v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۟ۨۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 43
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v25

    const v28, 0x7c4

    const v26, 0x17

    const v27, 0x7

    invoke-static/range {v25 .. v28}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v9, v25

    move-object v10, v0

    invoke-static {v8, v9, v10}, Ladrt/ۡ۟ۡۢ;->۟۠ۢ۟ۧ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 44
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v46

    const v49, 0x6e3

    const v47, 0x1e

    const v48, 0x9

    invoke-static/range {v46 .. v49}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v9, v46

    move-object v10, v1

    invoke-static {v8, v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 45
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v50

    const v53, 0x710

    const v51, 0x27

    const v52, 0xe

    invoke-static/range {v50 .. v53}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v50

    move-object/from16 v9, v50

    move-object v10, v2

    invoke-static {v8, v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 46
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v43

    const v46, 0x721

    const v44, 0x35

    const v45, 0xd

    invoke-static/range {v43 .. v46}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v43

    move-object/from16 v9, v43

    move-object v10, v3

    invoke-static {v8, v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 47
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v46

    const v49, 0x4a6

    const v47, 0x42

    const v48, 0xc

    invoke-static/range {v46 .. v49}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v9, v46

    move-object v10, v4

    invoke-static {v8, v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 48
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v31

    const v34, 0x519

    const v32, 0x4e

    const v33, 0xe

    invoke-static/range {v31 .. v34}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v9, v31

    move-object v10, v5

    invoke-static {v8, v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 49
    move-object v8, v7

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v39

    const v42, 0xb87

    const v40, 0x5c

    const v41, 0x12

    invoke-static/range {v39 .. v42}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v9, v39

    move-object v10, v6

    invoke-static {v8, v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v8

    .line 51
    invoke-static {}, Ladrt/ADRTSender;->ۦۧۦ()Landroid/content/Context;

    move-result-object v8

    move-object v9, v7

    invoke-static {v8, v9}, Ladrt/ۣۡ۟۟;->ۣۤ۠۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 52
    return-void
.end method

.method public static sendConnect(Ljava/lang/String;)V
    .locals 57

    move-object/from16 v6, p0

    .prologue
    .line 20
    move-object v0, v6

    new-instance v2, Landroid/content/Intent;

    move-object v5, v2

    move-object v2, v5

    move-object v3, v5

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    move-object v1, v2

    .line 21
    move-object v2, v1

    invoke-static {}, Ladrt/ADRTSender;->۠ۥۨۧ()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۥ۠(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 22
    move-object v2, v1

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v26

    const v29, 0xab5

    const v27, 0x6e

    const v28, 0x10

    invoke-static/range {v26 .. v29}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v3, v26

    invoke-static {v2, v3}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۟ۨۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 23
    move-object v2, v1

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v25

    const v28, 0x1c4

    const v26, 0x7e

    const v27, 0x7

    invoke-static/range {v25 .. v28}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v3, v25

    move-object v4, v0

    invoke-static {v2, v3, v4}, Ladrt/ۡ۟ۡۢ;->۟۠ۢ۟ۧ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 24
    invoke-static {}, Ladrt/ADRTSender;->ۦۧۦ()Landroid/content/Context;

    move-result-object v2

    move-object v3, v1

    invoke-static {v2, v3}, Ladrt/ۣۡ۟۟;->ۣۤ۠۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    return-void
.end method

.method public static sendFields(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v14, p4

    move-object/from16 v13, p3

    move-object/from16 v12, p2

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 57
    move-object v0, v10

    move-object v1, v11

    move-object v2, v12

    move-object v3, v13

    move-object v4, v14

    new-instance v6, Landroid/content/Intent;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    move-object v5, v6

    .line 58
    move-object v6, v5

    invoke-static {}, Ladrt/ADRTSender;->۠ۥۨۧ()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۥ۠(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v6

    .line 59
    move-object v6, v5

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v42

    const v45, 0x60b

    const v43, 0x85

    const v44, 0xf

    invoke-static/range {v42 .. v45}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v7, v42

    invoke-static {v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۟ۨۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v6

    .line 60
    move-object v6, v5

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v37

    const v40, 0x878

    const v38, 0x94

    const v39, 0x7

    invoke-static/range {v37 .. v40}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v7, v37

    move-object v8, v0

    invoke-static {v6, v7, v8}, Ladrt/ۡ۟ۡۢ;->۟۠ۢ۟ۧ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v6

    .line 61
    move-object v6, v5

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v28

    const v31, 0xbfd

    const v29, 0x9b

    const v30, 0x4

    invoke-static/range {v28 .. v31}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v28

    move-object/from16 v7, v28

    move-object v8, v1

    invoke-static {v6, v7, v8}, Ladrt/ۡ۟ۡۢ;->۟۠ۢ۟ۧ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v6

    .line 62
    move-object v6, v5

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v30

    const v33, 0xc5a

    const v31, 0x9f

    const v32, 0x6

    invoke-static/range {v30 .. v33}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v7, v30

    move-object v8, v2

    invoke-static {v6, v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v6

    .line 63
    move-object v6, v5

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v25

    const v28, 0x82e

    const v26, 0xa5

    const v27, 0xb

    invoke-static/range {v25 .. v28}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v7, v25

    move-object v8, v3

    invoke-static {v6, v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v6

    .line 64
    move-object v6, v5

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v22

    const v25, 0x861

    const v23, 0xb0

    const v24, 0xa

    invoke-static/range {v22 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v7, v22

    move-object v8, v4

    invoke-static {v6, v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۨۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v6

    .line 65
    invoke-static {}, Ladrt/ADRTSender;->ۦۧۦ()Landroid/content/Context;

    move-result-object v6

    move-object v7, v5

    invoke-static {v6, v7}, Ladrt/ۣۡ۟۟;->ۣۤ۠۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 66
    return-void
.end method

.method public static sendLogcatLines([Ljava/lang/String;)V
    .locals 57

    move-object/from16 v6, p0

    .prologue
    .line 70
    move-object v0, v6

    new-instance v2, Landroid/content/Intent;

    move-object v5, v2

    move-object v2, v5

    move-object v3, v5

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    move-object v1, v2

    .line 71
    move-object v2, v1

    invoke-static {}, Ladrt/ADRTSender;->۠ۥۨۧ()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۥ۠(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 72
    move-object v2, v1

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v25

    const v28, 0x1c0

    const v26, 0xba

    const v27, 0x17

    invoke-static/range {v25 .. v28}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v3, v25

    invoke-static {v2, v3}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۟ۨۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 73
    move-object v2, v1

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v45

    const v48, 0xb97

    const v46, 0xd1

    const v47, 0x5

    invoke-static/range {v45 .. v48}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v3, v45

    move-object v4, v0

    invoke-static {v2, v3, v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۠۠ۨۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 74
    invoke-static {}, Ladrt/ADRTSender;->ۦۧۦ()Landroid/content/Context;

    move-result-object v2

    move-object v3, v1

    invoke-static {v2, v3}, Ladrt/ۣۡ۟۟;->ۣۤ۠۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    return-void
.end method

.method public static sendStop(Ljava/lang/String;)V
    .locals 57

    move-object/from16 v6, p0

    .prologue
    .line 29
    move-object v0, v6

    new-instance v2, Landroid/content/Intent;

    move-object v5, v2

    move-object v2, v5

    move-object v3, v5

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    move-object v1, v2

    .line 30
    move-object v2, v1

    invoke-static {}, Ladrt/ADRTSender;->۠ۥۨۧ()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۥ۠(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 31
    move-object v2, v1

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v45

    const v48, 0x5f6

    const v46, 0xd6

    const v47, 0xd

    invoke-static/range {v45 .. v48}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v3, v45

    invoke-static {v2, v3}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۟ۨۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 32
    move-object v2, v1

    invoke-static/range {}, Ladrt/ADRTSender;->۟۟ۧ۟۠()[S

    move-result-object v18

    const v21, 0x2fd

    const v19, 0xe3

    const v20, 0x7

    invoke-static/range {v18 .. v21}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v3, v18

    move-object v4, v0

    invoke-static {v2, v3, v4}, Ladrt/ۡ۟ۡۢ;->۟۠ۢ۟ۧ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    .line 33
    invoke-static {}, Ladrt/ADRTSender;->ۦۧۦ()Landroid/content/Context;

    move-result-object v2

    move-object v3, v1

    invoke-static {v2, v3}, Ladrt/ۣۡ۟۟;->ۣۤ۠۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 34
    return-void
.end method

.method public static ۟۟ۧ۟۠()[S
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    sget-object v0, Ladrt/ADRTSender;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۠ۥۨۧ()Ljava/lang/String;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    sget-object v0, Ladrt/ADRTSender;->debuggerPackageName:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۦۧۦ()Landroid/content/Context;
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    sget-object v0, Ladrt/ADRTSender;->context:Landroid/content/Context;

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

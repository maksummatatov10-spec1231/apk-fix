.class public Luk/lgl/modmenu/Preferences;
.super Ljava/lang/Object;
.source "Preferences.java"


# static fields
.field private static final DEFAULT_BOOLEAN_VALUE:Z = false

.field private static final DEFAULT_DOUBLE_VALUE:D = 0.0

.field private static final DEFAULT_FLOAT_VALUE:F = 0.0f

.field private static final DEFAULT_INT_VALUE:I = 0x0

.field private static final DEFAULT_LONG_VALUE:J = 0x0L

.field private static final DEFAULT_STRING_VALUE:Ljava/lang/String; = ""

.field private static final LENGTH:Ljava/lang/String;

.field public static context:Landroid/content/Context;

.field public static isExpanded:Z

.field public static loadPref:Z

.field private static prefsInstance:Luk/lgl/modmenu/Preferences;

.field private static sharedPreferences:Landroid/content/SharedPreferences;

.field private static final short:[S


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x53

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/Preferences;->short:[S

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v23

    const v26, 0x79e

    const v24, 0x0

    const v25, 0x7

    invoke-static/range {v23 .. v26}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v23

    sput-object v0, Luk/lgl/modmenu/Preferences;->LENGTH:Ljava/lang/String;

    return-void

    :array_0
    .array-data 2
        0x7c1s
        0x7f2s
        0x7fbs
        0x7f0s
        0x7f9s
        0x7eas
        0x7f6s
        0x3d7s
        0x3f8s
        0x3fas
        0x3eds
        0x3ees
        0x3eds
        0x3fas
        0x3eds
        0x3e6s
        0x3ebs
        0x3eds
        0x3fbs
        0xa50s
        0xa63s
        0xa6as
        0xa61s
        0xa68s
        0xa7bs
        0xa67s
        0xcecs
        0xcdfs
        0xcd6s
        0xcdds
        0xcd4s
        0xcc7s
        0xcdbs
        0x32bs
        0x18ds
        0xb51s
        0xb62s
        0xb6bs
        0xb60s
        0xb69s
        0xb7as
        0xb66s
        0x9f6s
        0x9c5s
        0x9ccs
        0x9c7s
        0x9ces
        0x9dds
        0x9c1s
        0x909s
        0x93as
        0x933s
        0x938s
        0x931s
        0x922s
        0x93es
        0x9d7s
        0x1c9s
        0xa5cs
        0x47ds
        0x3dcs
        0x3efs
        0x3e6s
        0x3eds
        0x3e4s
        0x3f7s
        0x3ebs
        0x30fs
        0x33cs
        0x335s
        0x33es
        0x337s
        0x324s
        0x338s
        0xb36s
        0xb05s
        0xb0cs
        0xb07s
        0xb0es
        0xb1ds
        0xb01s
        0x5ees
        0xa8es
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 58

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 80
    move-object v0, v7

    move-object v1, v8

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 81
    move-object v3, v1

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۨ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v1

    invoke-static {v5}, Ladrt/ۡ۟ۡۢ;->ۨۤۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v15

    const v18, 0x388

    const v16, 0x7

    const v17, 0xc

    invoke-static/range {v15 .. v18}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v5, v15

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Ladrt/ۣۡ۟۟;->۠ۤۤۡ(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/content/SharedPreferences;

    move-result-object v3

    sput-object v3, Luk/lgl/modmenu/Preferences;->sharedPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 58

    move-object/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 87
    move-object v0, v7

    move-object v1, v8

    move-object v2, v9

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 88
    move-object v4, v1

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۨ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v4

    move-object v5, v2

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Ladrt/ۣۡ۟۟;->۠ۤۤۡ(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/content/SharedPreferences;

    move-result-object v4

    sput-object v4, Luk/lgl/modmenu/Preferences;->sharedPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static native Changes(Landroid/content/Context;ILjava/lang/String;IZLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/String;",
            "IZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method

.method public static changeFeatureBool(Ljava/lang/String;IZ)V
    .locals 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "IZ)V"
        }
    .end annotation

    move/from16 v13, p2

    move/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 42
    move-object v0, v11

    move v1, v12

    move v2, v13

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v5

    move v6, v1

    move v7, v2

    invoke-static {v5, v6, v7}, Ladrt/ۡ۟ۡۢ;->۟ۥۧۨۧ(Ljava/lang/Object;IZ)V

    .line 43
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    move v6, v1

    move-object v7, v0

    const/4 v8, 0x0

    move v9, v2

    const/4 v10, 0x0

    check-cast v10, Ljava/lang/String;

    invoke-static/range {v5 .. v10}, Ladrt/ۡ۟ۡۢ;->ۥۣۨۧ(Ljava/lang/Object;ILjava/lang/Object;IZLjava/lang/Object;)V

    return-void
.end method

.method public static changeFeatureInt(Ljava/lang/String;II)V
    .locals 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    move/from16 v13, p2

    move/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 32
    move-object v0, v11

    move v1, v12

    move v2, v13

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v5

    move v6, v1

    move v7, v2

    invoke-static {v5, v6, v7}, Ladrt/ۣۡ۟۟;->۟ۤۦۧۧ(Ljava/lang/Object;II)V

    .line 33
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    move v6, v1

    move-object v7, v0

    move v8, v2

    const/4 v9, 0x0

    const/4 v10, 0x0

    check-cast v10, Ljava/lang/String;

    invoke-static/range {v5 .. v10}, Ladrt/ۡ۟ۡۢ;->ۥۣۨۧ(Ljava/lang/Object;ILjava/lang/Object;IZLjava/lang/Object;)V

    return-void
.end method

.method public static changeFeatureString(Ljava/lang/String;ILjava/lang/String;)V
    .locals 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v13, p2

    move/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 37
    move-object v0, v11

    move v1, v12

    move-object v2, v13

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v5

    move v6, v1

    move-object v7, v2

    invoke-static {v5, v6, v7}, Ladrt/ۣۡ۟۟;->ۦۤۨۥ(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 38
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    move v6, v1

    move-object v7, v0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v10, v2

    invoke-static/range {v5 .. v10}, Ladrt/ۡ۟ۡۢ;->ۥۣۨۧ(Ljava/lang/Object;ILjava/lang/Object;IZLjava/lang/Object;)V

    return-void
.end method

.method public static loadPrefBool(Ljava/lang/String;IZ)Z
    .locals 63

    move/from16 v14, p2

    move/from16 v13, p1

    move-object/from16 v12, p0

    .prologue
    .line 56
    move-object v0, v12

    move v1, v13

    move v2, v14

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v6

    move v7, v1

    move v8, v2

    invoke-static {v6, v7, v8}, Ladrt/ۣۡ۟۟;->ۦۣۣ۠(Ljava/lang/Object;IZ)Z

    move-result v6

    move v4, v6

    .line 57
    move v6, v1

    const/4 v7, -0x1

    if-ne v6, v7, :cond_0

    .line 58
    move v6, v4

    sput-boolean v6, Luk/lgl/modmenu/Preferences;->loadPref:Z

    .line 60
    :cond_0
    move v6, v1

    const/4 v7, -0x3

    if-ne v6, v7, :cond_1

    .line 61
    move v6, v4

    sput-boolean v6, Luk/lgl/modmenu/Preferences;->isExpanded:Z

    .line 63
    :cond_1
    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۧۥۦۥ()Z

    move-result v6

    if-nez v6, :cond_2

    move v6, v1

    const/4 v7, 0x0

    if-ge v6, v7, :cond_3

    .line 64
    :cond_2
    move v6, v4

    move v2, v6

    .line 67
    :cond_3
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v6

    move v7, v1

    move-object v8, v0

    const/4 v9, 0x0

    move v10, v2

    const/4 v11, 0x0

    check-cast v11, Ljava/lang/String;

    invoke-static/range {v6 .. v11}, Ladrt/ۡ۟ۡۢ;->ۥۣۨۧ(Ljava/lang/Object;ILjava/lang/Object;IZLjava/lang/Object;)V

    .line 68
    move v6, v2

    move v0, v6

    return v0
.end method

.method public static loadPrefInt(Ljava/lang/String;I)I
    .locals 62

    move/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 47
    move-object v0, v11

    move v1, v12

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۧۥۦۥ()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 48
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v5

    move v6, v1

    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->ۦۡۦ۟(Ljava/lang/Object;I)I

    move-result v5

    move v3, v5

    .line 49
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    move v6, v1

    move-object v7, v0

    move v8, v3

    const/4 v9, 0x0

    const/4 v10, 0x0

    check-cast v10, Ljava/lang/String;

    invoke-static/range {v5 .. v10}, Ladrt/ۡ۟ۡۢ;->ۥۣۨۧ(Ljava/lang/Object;ILjava/lang/Object;IZLjava/lang/Object;)V

    .line 50
    move v5, v3

    move v0, v5

    .line 52
    :goto_0
    return v0

    :cond_0
    const/4 v5, 0x0

    move v0, v5

    goto :goto_0
.end method

.method public static loadPrefString(Ljava/lang/String;I)Ljava/lang/String;
    .locals 62

    move/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 72
    move-object v0, v11

    move v1, v12

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۧۥۦۥ()Z

    move-result v5

    if-nez v5, :cond_0

    move v5, v1

    const/4 v6, 0x0

    if-gt v5, v6, :cond_1

    .line 73
    :cond_0
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ladrt/ۡ۟ۡۢ;->ۧ۟ۦ۟(Ljava/lang/Object;)Luk/lgl/modmenu/Preferences;

    move-result-object v5

    move v6, v1

    invoke-static {v5, v6}, Ladrt/ۣۡ۟۟;->ۨۤۢۡ(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 74
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۢۧۡۦ()Landroid/content/Context;

    move-result-object v5

    move v6, v1

    move-object v7, v0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v10, v3

    invoke-static/range {v5 .. v10}, Ladrt/ۡ۟ۡۢ;->ۥۣۨۧ(Ljava/lang/Object;ILjava/lang/Object;IZLjava/lang/Object;)V

    .line 75
    move-object v5, v3

    move-object v0, v5

    .line 77
    :goto_0
    return-object v0

    :cond_1
    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    goto :goto_0
.end method

.method public static with(Landroid/content/Context;)Luk/lgl/modmenu/Preferences;
    .locals 58

    move-object/from16 v7, p0

    .prologue
    .line 99
    move-object v0, v7

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۧۧ۠()Luk/lgl/modmenu/Preferences;

    move-result-object v3

    if-nez v3, :cond_0

    .line 100
    new-instance v3, Luk/lgl/modmenu/Preferences;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Luk/lgl/modmenu/Preferences;-><init>(Landroid/content/Context;)V

    sput-object v3, Luk/lgl/modmenu/Preferences;->prefsInstance:Luk/lgl/modmenu/Preferences;

    .line 102
    :cond_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۧۧ۠()Luk/lgl/modmenu/Preferences;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static with(Landroid/content/Context;Ljava/lang/String;)Luk/lgl/modmenu/Preferences;
    .locals 60

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    .prologue
    .line 123
    move-object v0, v9

    move-object v1, v10

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۧۧ۠()Luk/lgl/modmenu/Preferences;

    move-result-object v4

    if-nez v4, :cond_0

    .line 124
    new-instance v4, Luk/lgl/modmenu/Preferences;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    move-object v6, v0

    move-object v7, v1

    invoke-direct {v5, v6, v7}, Luk/lgl/modmenu/Preferences;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v4, Luk/lgl/modmenu/Preferences;->prefsInstance:Luk/lgl/modmenu/Preferences;

    .line 126
    :cond_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۧۧ۠()Luk/lgl/modmenu/Preferences;

    move-result-object v4

    move-object v0, v4

    return-object v0
.end method

.method public static with(Landroid/content/Context;Ljava/lang/String;Z)Luk/lgl/modmenu/Preferences;
    .locals 61

    move/from16 v12, p2

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 137
    move-object v0, v10

    move-object v1, v11

    move v2, v12

    move v5, v2

    if-eqz v5, :cond_0

    .line 138
    new-instance v5, Luk/lgl/modmenu/Preferences;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    move-object v8, v1

    invoke-direct {v6, v7, v8}, Luk/lgl/modmenu/Preferences;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v5, Luk/lgl/modmenu/Preferences;->prefsInstance:Luk/lgl/modmenu/Preferences;

    .line 140
    :cond_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۧۧ۠()Luk/lgl/modmenu/Preferences;

    move-result-object v5

    move-object v0, v5

    return-object v0
.end method

.method public static with(Landroid/content/Context;Z)Luk/lgl/modmenu/Preferences;
    .locals 59

    move/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 111
    move-object v0, v8

    move v1, v9

    move v4, v1

    if-eqz v4, :cond_0

    .line 112
    new-instance v4, Luk/lgl/modmenu/Preferences;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    invoke-direct {v5, v6}, Luk/lgl/modmenu/Preferences;-><init>(Landroid/content/Context;)V

    sput-object v4, Luk/lgl/modmenu/Preferences;->prefsInstance:Luk/lgl/modmenu/Preferences;

    .line 114
    :cond_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۧۧ۠()Luk/lgl/modmenu/Preferences;

    move-result-object v4

    move-object v0, v4

    return-object v0
.end method

.method public static ۣ۟ۦ۠ۧ()[S
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/Preferences;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۧۧ۠()Luk/lgl/modmenu/Preferences;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/Preferences;->prefsInstance:Luk/lgl/modmenu/Preferences;

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۦۨ۠ۨ()Landroid/content/SharedPreferences;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/Preferences;->sharedPreferences:Landroid/content/SharedPreferences;

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public clear()V
    .locals 54
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v3, p0

    .prologue
    .line 486
    move-object v0, v3

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-static {v2}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۨ۟(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-static {v2}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 56

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    .prologue
    .line 479
    move-object v0, v5

    move-object v1, v6

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v3

    move-object v4, v1

    invoke-static {v3, v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟۠ۨۨۧ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    move v0, v3

    return v0
.end method

.method public getOrderedStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .locals 66
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v17, p2

    move-object/from16 v16, p1

    move-object/from16 v15, p0

    .prologue
    .line 442
    move-object v0, v15

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object v8, v0

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v14, v9

    move-object v9, v14

    move-object v10, v14

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move-object v10, v1

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v38

    const v41, 0xa0f

    const v39, 0x13

    const v40, 0x7

    invoke-static/range {v38 .. v41}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v10, v38

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static {v9}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->ۦ۟ۢۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 443
    new-instance v8, Ljava/util/LinkedHashSet;

    move-object v14, v8

    move-object v8, v14

    move-object v9, v14

    invoke-direct {v9}, Ljava/util/LinkedHashSet;-><init>()V

    move-object v4, v8

    .line 444
    move-object v8, v0

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v14, v9

    move-object v9, v14

    move-object v10, v14

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move-object v10, v1

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v24

    const v27, 0xcb3

    const v25, 0x1a

    const v26, 0x7

    invoke-static/range {v24 .. v27}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v10, v24

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static {v9}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->ۧ۠ۧۡ(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v8

    move v5, v8

    .line 445
    move v8, v5

    const/4 v9, 0x0

    if-lt v8, v9, :cond_0

    .line 446
    const/4 v8, 0x0

    move v6, v8

    :goto_0
    move v8, v6

    move v9, v5

    if-lt v8, v9, :cond_1

    .line 450
    :cond_0
    move-object v8, v4

    move-object v0, v8

    .line 452
    :goto_1
    return-object v0

    .line 447
    :cond_1
    move-object v8, v4

    move-object v9, v0

    new-instance v10, Ljava/lang/StringBuffer;

    move-object v14, v10

    move-object v10, v14

    move-object v11, v14

    invoke-direct {v11}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v14, v11

    move-object v11, v14

    move-object v12, v14

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v12, Ljava/lang/StringBuffer;

    move-object v14, v12

    move-object v12, v14

    move-object v13, v14

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    move-object v13, v1

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v51

    const v54, 0x370

    const v52, 0x21

    const v53, 0x1

    invoke-static/range {v51 .. v54}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v13, v51

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static {v12}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    move v12, v6

    invoke-static {v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v37

    const v40, 0x1d0

    const v38, 0x22

    const v39, 0x1

    invoke-static/range {v37 .. v40}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v11, v37

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-static {v10}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۨۢ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟ۦۤۡۢ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .line 446
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 452
    :cond_2
    move-object v8, v2

    move-object v0, v8

    goto :goto_1
.end method

.method public getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .locals 58
    .annotation runtime Landroid/annotation/TargetApi;
        value = 0xb
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 428
    move-object v0, v7

    move-object v1, v8

    move-object v2, v9

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v4

    const/16 v5, 0xb

    if-lt v4, v5, :cond_0

    .line 429
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    move-object v5, v1

    move-object v6, v2

    invoke-static {v4, v5, v6}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    move-object v0, v4

    .line 432
    :goto_0
    return-object v0

    :cond_0
    move-object v4, v0

    move-object v5, v1

    move-object v6, v2

    invoke-static {v4, v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۥۦۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    move-object v0, v4

    goto :goto_0
.end method

.method public putOrderedStringSet(Ljava/lang/String;Ljava/util/Set;)V
    .locals 67
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v18, p2

    move-object/from16 v17, p1

    move-object/from16 v16, p0

    .prologue
    .line 404
    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, v18

    const/4 v10, 0x0

    move v4, v10

    .line 405
    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v15, v11

    move-object v11, v15

    move-object v12, v15

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    move-object v12, v1

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v25

    const v28, 0xb0e

    const v26, 0x23

    const v27, 0x7

    invoke-static/range {v25 .. v28}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v12, v25

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->۟۠ۨۨۧ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 407
    move-object v10, v0

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v15, v11

    move-object v11, v15

    move-object v12, v15

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    move-object v12, v1

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v48

    const v51, 0x9a9

    const v49, 0x2a

    const v50, 0x7

    invoke-static/range {v48 .. v51}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v12, v48

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->ۧ۠ۧۡ(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v10

    move v4, v10

    .line 409
    :cond_0
    move-object v10, v0

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v15, v11

    move-object v11, v15

    move-object v12, v15

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    move-object v12, v1

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v53

    const v56, 0x956

    const v54, 0x31

    const v55, 0x7

    invoke-static/range {v53 .. v56}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v12, v53

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    move-object v12, v2

    invoke-static {v12}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۤۡ۠ۡ(Ljava/lang/Object;)I

    move-result v12

    invoke-static {v10, v11, v12}, Ladrt/۟ۡۢ۟ۤ;->ۣۣۢۡ(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 410
    const/4 v10, 0x0

    move v5, v10

    .line 411
    move-object v10, v2

    check-cast v10, Ljava/util/Collection;

    invoke-static {v10}, Ladrt/ۣۡ۟۟;->ۣۧۥۧ(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v10

    move-object v6, v10

    .line 413
    :goto_0
    move-object v10, v6

    invoke-static {v10}, Ladrt/ۡ۟ۡۢ;->ۥۦۡ(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    .line 415
    :goto_1
    move v10, v5

    move v11, v4

    if-lt v10, v11, :cond_2

    return-void

    .line 411
    :cond_1
    move-object v10, v6

    invoke-static {v10}, Ladrt/ۣۡ۟۟;->۟ۡۨ۟ۨ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    move-object v8, v10

    .line 412
    move-object v10, v0

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v15, v11

    move-object v11, v15

    move-object v12, v15

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v12, Ljava/lang/StringBuffer;

    move-object v15, v12

    move-object v12, v15

    move-object v13, v15

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v13, Ljava/lang/StringBuffer;

    move-object v15, v13

    move-object v13, v15

    move-object v14, v15

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    move-object v14, v1

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v25

    const v28, 0x98c

    const v26, 0x38

    const v27, 0x1

    invoke-static/range {v25 .. v28}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v14, v25

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static {v13}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    move v13, v5

    invoke-static {v12, v13}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static {v12}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v39

    const v42, 0x194

    const v40, 0x39

    const v41, 0x1

    invoke-static/range {v39 .. v42}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v12, v39

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    move-object v12, v8

    invoke-static {v10, v11, v12}, Ladrt/۟ۡۢ۟ۤ;->ۦۢۡ۟(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 413
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 417
    :cond_2
    move-object v10, v0

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v15, v11

    move-object v11, v15

    move-object v12, v15

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v12, Ljava/lang/StringBuffer;

    move-object v15, v12

    move-object v12, v15

    move-object v13, v15

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v13, Ljava/lang/StringBuffer;

    move-object v15, v13

    move-object v13, v15

    move-object v14, v15

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    move-object v14, v1

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v46

    const v49, 0xa07

    const v47, 0x3a

    const v48, 0x1

    invoke-static/range {v46 .. v49}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v14, v46

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static {v13}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    move v13, v5

    invoke-static {v12, v13}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static {v12}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v52

    const v55, 0x420

    const v53, 0x3b

    const v54, 0x1

    invoke-static/range {v52 .. v55}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v52

    move-object/from16 v12, v52

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ladrt/ۣۡ۟۟;->۟ۦۢ۠ۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 415
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1
.end method

.method public putStringSet(Ljava/lang/String;Ljava/util/Set;)V
    .locals 58
    .annotation runtime Landroid/annotation/TargetApi;
        value = 0xb
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 391
    move-object v0, v7

    move-object v1, v8

    move-object v2, v9

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v4

    const/16 v5, 0xb

    if-lt v4, v5, :cond_0

    .line 392
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move-object v5, v1

    move-object v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۡ۟ۡۢ;->ۦ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    .line 395
    :goto_0
    return-void

    :cond_0
    move-object v4, v0

    move-object v5, v1

    move-object v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۣۡ۟۟;->ۡۢۦۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public readBoolean(I)Z
    .locals 57

    move/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 338
    move-object v0, v6

    move v1, v7

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v3

    move v4, v1

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->ۣۢۡ(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۠۠ۨ(Ljava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v3

    move v0, v3

    return v0
.end method

.method public readBoolean(IZ)Z
    .locals 60

    move/from16 v11, p2

    move/from16 v10, p1

    move-object/from16 v9, p0

    .prologue
    .line 361
    move-object v0, v9

    move v1, v10

    move v2, v11

    :try_start_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v6

    move v7, v1

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣۢۡ(I)Ljava/lang/String;

    move-result-object v7

    move v8, v2

    invoke-static {v6, v7, v8}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۠۠ۨ(Ljava/lang/Object;Ljava/lang/Object;Z)Z
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v6

    move v0, v6

    .line 363
    :goto_0
    return v0

    .line 361
    :catch_0
    move-exception v6

    move-object v4, v6

    .line 363
    move v6, v2

    move v0, v6

    goto :goto_0
.end method

.method public readBoolean(Ljava/lang/String;)Z
    .locals 57

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 330
    move-object v0, v6

    move-object v1, v7

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v3

    move-object v4, v1

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۠۠ۨ(Ljava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v3

    move v0, v3

    return v0
.end method

.method public readBoolean(Ljava/lang/String;Z)Z
    .locals 58

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 349
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    move-object v5, v1

    move v6, v2

    invoke-static {v4, v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟۠۠ۨ(Ljava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v4

    move v0, v4

    return v0
.end method

.method public readDouble(Ljava/lang/String;)D
    .locals 57

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 245
    move-object v1, v6

    move-object v2, v7

    move-object v4, v1

    move-object v5, v2

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->ۦ۟ۢۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 246
    const-wide/16 v4, 0x0

    move-wide v1, v4

    .line 247
    :goto_0
    return-wide v1

    :cond_0
    move-object v4, v1

    move-object v5, v2

    invoke-static {v4, v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣۧۨۢ(Ljava/lang/Object;Ljava/lang/Object;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ladrt/ۣۡ۟۟;->۟ۥۨۨ۟(J)D

    move-result-wide v4

    move-wide v1, v4

    goto :goto_0
.end method

.method public readDouble(Ljava/lang/String;D)D
    .locals 59

    move-wide/from16 v10, p2

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 256
    move-object v1, v8

    move-object v2, v9

    move-wide v3, v10

    move-object v6, v1

    move-object v7, v2

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->ۦ۟ۢۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 257
    move-wide v6, v3

    move-wide v1, v6

    .line 258
    :goto_0
    return-wide v1

    :cond_0
    move-object v6, v1

    move-object v7, v2

    invoke-static {v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣۧۨۢ(Ljava/lang/Object;Ljava/lang/Object;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ladrt/ۣۡ۟۟;->۟ۥۨۨ۟(J)D

    move-result-wide v6

    move-wide v1, v6

    goto :goto_0
.end method

.method public readFloat(Ljava/lang/String;)F
    .locals 57

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 276
    move-object v0, v6

    move-object v1, v7

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v3

    move-object v4, v1

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۤۧۤ(Ljava/lang/Object;Ljava/lang/Object;F)F

    move-result v3

    move v0, v3

    return v0
.end method

.method public readFloat(Ljava/lang/String;F)F
    .locals 58

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 285
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    move-object v5, v1

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۤۧۤ(Ljava/lang/Object;Ljava/lang/Object;F)F

    move-result v4

    move v0, v4

    return v0
.end method

.method public readInt(I)I
    .locals 59

    move/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 207
    move-object v0, v8

    move v1, v9

    :try_start_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v5

    move v6, v1

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۣۢۡ(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۨۡۦۥ(Ljava/lang/Object;Ljava/lang/Object;I)I
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v5

    move v0, v5

    .line 209
    :goto_0
    return v0

    .line 207
    :catch_0
    move-exception v5

    move-object v3, v5

    .line 209
    const/4 v5, 0x0

    move v0, v5

    goto :goto_0
.end method

.method public readInt(Ljava/lang/String;)I
    .locals 57

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 197
    move-object v0, v6

    move-object v1, v7

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v3

    move-object v4, v1

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۨۡۦۥ(Ljava/lang/Object;Ljava/lang/Object;I)I

    move-result v3

    move v0, v3

    return v0
.end method

.method public readInt(Ljava/lang/String;I)I
    .locals 58

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 219
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    move-object v5, v1

    move v6, v2

    invoke-static {v4, v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->ۨۡۦۥ(Ljava/lang/Object;Ljava/lang/Object;I)I

    move-result v4

    move v0, v4

    return v0
.end method

.method public readLong(Ljava/lang/String;)J
    .locals 59

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 303
    move-object v1, v8

    move-object v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    move-object v5, v2

    const-wide/16 v6, 0x0

    invoke-static {v4, v5, v6, v7}, Ladrt/ۡ۟ۡۢ;->۟ۢ۠ۥۡ(Ljava/lang/Object;Ljava/lang/Object;J)J

    move-result-wide v4

    move-wide v1, v4

    return-wide v1
.end method

.method public readLong(Ljava/lang/String;J)J
    .locals 61

    move-wide/from16 v12, p2

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 312
    move-object v0, v10

    move-object v1, v11

    move-wide v2, v12

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v5

    move-object v6, v1

    move-wide v7, v2

    invoke-static {v5, v6, v7, v8}, Ladrt/ۡ۟ۡۢ;->۟ۢ۠ۥۡ(Ljava/lang/Object;Ljava/lang/Object;J)J

    move-result-wide v5

    move-wide v0, v5

    return-wide v0
.end method

.method public readString(I)Ljava/lang/String;
    .locals 59

    move/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 159
    move-object v0, v8

    move v1, v9

    :try_start_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v5

    move v6, v1

    invoke-static {v6}, Ladrt/۟ۡۢ۟ۤ;->ۣۢۡ(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۦۦۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v5

    move-object v0, v5

    .line 161
    :goto_0
    return-object v0

    .line 159
    :catch_0
    move-exception v5

    move-object v3, v5

    .line 161
    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    goto :goto_0
.end method

.method public readString(Ljava/lang/String;)Ljava/lang/String;
    .locals 57

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 150
    move-object v0, v6

    move-object v1, v7

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v3

    move-object v4, v1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۦۦۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 58

    move-object/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 171
    move-object v0, v7

    move-object v1, v8

    move-object v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    move-object v5, v1

    move-object v6, v2

    invoke-static {v4, v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۦۦۡ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    return-object v0
.end method

.method public remove(Ljava/lang/String;)V
    .locals 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v13, p1

    move-object/from16 v12, p0

    .prologue
    .line 461
    move-object v0, v12

    move-object v1, v13

    move-object v6, v0

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    move-object v8, v1

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v30

    const v33, 0x383

    const v31, 0x3c

    const v32, 0x7

    invoke-static/range {v30 .. v33}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v8, v30

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->ۦ۟ۢۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 463
    move-object v6, v0

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    move-object v8, v1

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v21

    const v24, 0x350

    const v22, 0x43

    const v23, 0x7

    invoke-static/range {v21 .. v24}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v8, v21

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۧ۠ۧۡ(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v6

    move v3, v6

    .line 464
    move v6, v3

    const/4 v7, 0x0

    if-lt v6, v7, :cond_0

    .line 465
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    move-object v8, v1

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v48

    const v51, 0xb69

    const v49, 0x4a

    const v50, 0x7

    invoke-static/range {v48 .. v51}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v8, v48

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۦۨۡ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    .line 466
    const/4 v6, 0x0

    move v4, v6

    :goto_0
    move v6, v4

    move v7, v3

    if-lt v6, v7, :cond_1

    .line 471
    :cond_0
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    move-object v7, v1

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۦۨۡ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void

    .line 467
    :cond_1
    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    move-object v11, v8

    move-object v8, v11

    move-object v9, v11

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v11, v9

    move-object v9, v11

    move-object v10, v11

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move-object v10, v1

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v26

    const v29, 0x5b5

    const v27, 0x51

    const v28, 0x1

    invoke-static/range {v26 .. v29}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v10, v26

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-static {v9}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v8

    move v9, v4

    invoke-static {v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-static {v8}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static/range {}, Luk/lgl/modmenu/Preferences;->ۣ۟ۦ۠ۧ()[S

    move-result-object v26

    const v29, 0xad3

    const v27, 0x52

    const v28, 0x1

    invoke-static/range {v26 .. v29}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v8, v26

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-static {v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۦۨۡ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    .line 466
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0
.end method

.method public writeBoolean(IZ)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)V"
        }
    .end annotation

    move/from16 v9, p2

    move/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 380
    move-object v0, v7

    move v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move v5, v1

    invoke-static {v5}, Ladrt/۟ۡۢ۟ۤ;->ۣۢۡ(I)Ljava/lang/String;

    move-result-object v5

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۣۡ۟۟;->۟ۤۨ۟ۧ(Ljava/lang/Object;Ljava/lang/Object;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public writeBoolean(Ljava/lang/String;Z)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 372
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move-object v5, v1

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۣۡ۟۟;->۟ۤۨ۟ۧ(Ljava/lang/Object;Ljava/lang/Object;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public writeDouble(Ljava/lang/String;D)V
    .locals 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D)V"
        }
    .end annotation

    move-wide/from16 v12, p2

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 266
    move-object v1, v10

    move-object v2, v11

    move-wide v3, v12

    move-object v6, v1

    move-object v7, v2

    move-wide v8, v3

    invoke-static {v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢ۠۟۠(D)J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->۟۠ۥۦۧ(Ljava/lang/Object;Ljava/lang/Object;J)V

    return-void
.end method

.method public writeFloat(Ljava/lang/String;F)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "F)V"
        }
    .end annotation

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 293
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move-object v5, v1

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۡ۟ۡۢ;->ۣۧۡۢ(Ljava/lang/Object;Ljava/lang/Object;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public writeInt(II)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    move/from16 v9, p2

    move/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 235
    move-object v0, v7

    move v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move v5, v1

    invoke-static {v5}, Ladrt/۟ۡۢ۟ۤ;->ۣۢۡ(I)Ljava/lang/String;

    move-result-object v5

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۥۣۡ(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public writeInt(Ljava/lang/String;I)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 227
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move-object v5, v1

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۥۣۡ(Ljava/lang/Object;Ljava/lang/Object;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public writeLong(Ljava/lang/String;J)V
    .locals 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    move-wide/from16 v12, p2

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 320
    move-object v0, v10

    move-object v1, v11

    move-wide v2, v12

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    move-object v6, v1

    move-wide v7, v2

    invoke-static {v5, v6, v7, v8}, Ladrt/ۣۡ۟۟;->ۣ۟ۡۨۦ(Ljava/lang/Object;Ljava/lang/Object;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-static {v5}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public writeString(ILjava/lang/String;)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v9, p2

    move/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 187
    move-object v0, v7

    move v1, v8

    move-object v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move v5, v1

    invoke-static {v5}, Ladrt/۟ۡۢ۟ۤ;->ۣۢۡ(I)Ljava/lang/String;

    move-result-object v5

    move-object v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۣۡ۟۟;->۟ۢۦۡۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

.method public writeString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 179
    move-object v0, v7

    move-object v1, v8

    move-object v2, v9

    invoke-static {}, Luk/lgl/modmenu/Preferences;->ۦۨ۠ۨ()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۧۥۣ(Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    move-object v5, v1

    move-object v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۣۡ۟۟;->۟ۢۦۡۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥ۟(Ljava/lang/Object;)V

    return-void
.end method

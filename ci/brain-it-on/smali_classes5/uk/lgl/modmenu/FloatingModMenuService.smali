.class public Luk/lgl/modmenu/FloatingModMenuService;
.super Landroid/app/Service;
.source "FloatingModMenuService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Luk/lgl/modmenu/FloatingModMenuService$100000000;,
        Luk/lgl/modmenu/FloatingModMenuService$100000001;,
        Luk/lgl/modmenu/FloatingModMenuService$100000002;,
        Luk/lgl/modmenu/FloatingModMenuService$100000003;,
        Luk/lgl/modmenu/FloatingModMenuService$100000004;,
        Luk/lgl/modmenu/FloatingModMenuService$100000005;,
        Luk/lgl/modmenu/FloatingModMenuService$100000006;,
        Luk/lgl/modmenu/FloatingModMenuService$100000007;,
        Luk/lgl/modmenu/FloatingModMenuService$100000008;,
        Luk/lgl/modmenu/FloatingModMenuService$100000009;,
        Luk/lgl/modmenu/FloatingModMenuService$100000010;,
        Luk/lgl/modmenu/FloatingModMenuService$100000011;,
        Luk/lgl/modmenu/FloatingModMenuService$100000012;,
        Luk/lgl/modmenu/FloatingModMenuService$100000013;,
        Luk/lgl/modmenu/FloatingModMenuService$EditTextString;,
        Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;,
        Luk/lgl/modmenu/FloatingModMenuService$100000017;,
        Luk/lgl/modmenu/FloatingModMenuService$100000018;,
        Luk/lgl/modmenu/FloatingModMenuService$100000019;,
        Luk/lgl/modmenu/FloatingModMenuService$100000020;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String;

.field private static final short:[S


# instance fields
.field BTN_COLOR:I

.field BtnOFF:I

.field BtnON:I

.field CategoryBG:I

.field CheckBoxColor:I

.field ICON_ALPHA:F

.field ICON_SIZE:I

.field MENU_BG_COLOR:I

.field MENU_CORNER:F

.field MENU_FEATURE_BG_COLOR:I

.field MENU_HEIGHT:I

.field MENU_WIDTH:I

.field NumberTxtColor:Ljava/lang/String;

.field RadioColor:I

.field SeekBarColor:I

.field SeekBarProgressColor:I

.field TEXT_COLOR:I

.field TEXT_COLOR_2:I

.field ToggleOFF:I

.field ToggleON:I

.field mCollapse:Landroid/widget/LinearLayout;

.field mCollapsed:Landroid/widget/RelativeLayout;

.field mExpanded:Landroid/widget/LinearLayout;

.field mRootContainer:Landroid/widget/RelativeLayout;

.field mSettings:Landroid/widget/LinearLayout;

.field mWindowManager:Landroid/view/WindowManager;

.field params:Landroid/view/WindowManager$LayoutParams;

.field patches:Landroid/widget/LinearLayout;

.field rootFrame:Landroid/widget/FrameLayout;

.field scrlLL:Landroid/widget/LinearLayout$LayoutParams;

.field scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

.field scrollView:Landroid/widget/ScrollView;

.field startimage:Landroid/widget/ImageView;

.field stopChecking:Z


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x24f

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService;->short:[S

    invoke-static {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v6

    const v9, 0xa6c

    const v7, 0x0

    const v8, 0x8

    invoke-static/range {v6 .. v9}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v0, v6

    sput-object v0, Luk/lgl/modmenu/FloatingModMenuService;->TAG:Ljava/lang/String;

    return-void

    :array_0
    .array-data 2
        0xa21s
        0xa03s
        0xa08s
        0xa33s
        0xa21s
        0xa09s
        0xa02s
        0xa19s
        0x674s
        0x611s
        0x611s
        0x611s
        0x611s
        0x611s
        0x611s
        0x16as
        0x10fs
        0x10fs
        0x10fs
        0x10fs
        0x10fs
        0x10fs
        0x6c6s
        0x6d4s
        0x6a6s
        0x6d7s
        0x6d3s
        0x6d7s
        0x6a1s
        0x7cas
        0x7acs
        0x7acs
        0x7d8s
        0x7aas
        0x7dbs
        0x7a8s
        0x7das
        0x7dcs
        0x91fs
        0x978s
        0x978s
        0x90ds
        0x908s
        0x90ds
        0x97fs
        0x90es
        0x90es
        0x2d0s
        0x2c2s
        0x291s
        0x2c6s
        0x296s
        0x2c1s
        0x2c3s
        0x3f0s
        0x3e4s
        0x3b5s
        0x3e3s
        0x3e3s
        0x3e3s
        0x3e3s
        0x8ads
        0x8bcs
        0x8c8s
        0x8bds
        0x8cas
        0x8bas
        0x8cds
        0x2d1s
        0x2cas
        0x2c2s
        0x2b1s
        0x2b0s
        0x2b1s
        0x2c6s
        0xbfas
        0xbe1s
        0xbe9s
        0xb9as
        0xb9bs
        0xb9as
        0xbeds
        0x5c3s
        0x5d8s
        0x5d0s
        0x5a3s
        0x5a2s
        0x5a3s
        0x5d4s
        0xc98s
        0xcfds
        0xcfds
        0xcfds
        0xcfds
        0xcfds
        0xcfds
        0x69es
        0x689s
        0x68cs
        0x6des
        0x68es
        0x68ds
        0x68ds
        0xa43s
        0xa62s
        0xa43s
        0xa6as
        0xa6as
        0xa53s
        0xaa8s
        0xab2s
        0xadds
        0xadcs
        0x9c3s
        0x9d9s
        0x9b6s
        0x9bfs
        0x9bfs
        0xbd2s
        0xbc3s
        0xbc3s
        0xbc3s
        0xbb5s
        0xbc2s
        0xbc9s
        0x2e06s
        0xb9bs
        0x9a0s
        0x2c3ds
        0xad4s
        0x440s
        0x3dcs
        0x3c6s
        0x3das
        0x380s
        0x389s
        0x388s
        0x392s
        0x3c6s
        0x385s
        0x389s
        0x38as
        0x389s
        0x394s
        0x3dbs
        0x3c1s
        0x870s
        0x869s
        0x765s
        0x774s
        0x769s
        0x765s
        0x73es
        0x779s
        0x765s
        0x77cs
        0x77ds
        0x8bcs
        0x8bds
        0x8afs
        0x8e4s
        0x8f1s
        0x3d4s
        0x3ces
        0x3d2s
        0x388s
        0x381s
        0x380s
        0x39as
        0x3ces
        0x38ds
        0x381s
        0x382s
        0x381s
        0x39cs
        0x3d3s
        0x3c9s
        0x70cs
        0x715s
        0x7e4s
        0x7c6s
        0x7cds
        0x7f6s
        0x7e4s
        0x7ccs
        0x7c7s
        0x7dcs
        0x751s
        0x752s
        0x74bs
        0x74cs
        0x74cs
        0x747s
        0x750s
        0x702s
        0x8a8s
        0xb59s
        0x53bs
        0x648s
        0x652s
        0x64es
        0x614s
        0x61ds
        0x61cs
        0x606s
        0x652s
        0x611s
        0x61ds
        0x61es
        0x61ds
        0x600s
        0x64fs
        0x655s
        0x42bs
        0x432s
        0x448s
        0x45bs
        0x412s
        0x41bs
        0x41as
        0x400s
        0x44as
        0x297s
        0x28ds
        0x291s
        0x2cbs
        0x2c2s
        0x2c3s
        0x2d9s
        0x28ds
        0x2ces
        0x2c2s
        0x2c1s
        0x2c2s
        0x2dfs
        0x290s
        0x28as
        0x45as
        0x443s
        0xbf8s
        0xbebs
        0xba2s
        0xbabs
        0xbaas
        0xbb0s
        0xbfas
        0x180s
        0x1a6s
        0x1a1s
        0x1b1s
        0x18bs
        0x6bcs
        0x69as
        0x69ds
        0x68ds
        0x6b7s
        0x957s
        0x97bs
        0x978s
        0x978s
        0x975s
        0x964s
        0x967s
        0x971s
        0x955s
        0x970s
        0x970s
        0x94bs
        0xc6es
        0xc42s
        0xc41s
        0xc41s
        0xc4cs
        0xc5ds
        0xc5es
        0xc48s
        0xc6cs
        0xc49s
        0xc49s
        0xc72s
        0xbeas
        0x3dbs
        0x3ads
        0x3c6s
        0x3dbs
        0x3cfs
        0x3abs
        0x3dcs
        0x60es
        0x387s
        0x5f7s
        0x5ccs
        0x5c4s
        0x5c4s
        0x5cfs
        0x5c6s
        0xcc4s
        0xcf2s
        0xcf2s
        0xcfcs
        0xcd5s
        0xcf6s
        0xce5s
        0x623s
        0x614s
        0x615s
        0x615s
        0x60es
        0x60fs
        0x76es
        0x759s
        0x758s
        0x758s
        0x743s
        0x742s
        0x763s
        0x742s
        0x763s
        0x74as
        0x74as
        0x774s
        0x757s
        0x74es
        0x749s
        0x749s
        0x742s
        0x755s
        0x863s
        0x844s
        0x85as
        0x85fs
        0x85es
        0x87es
        0x84fs
        0x852s
        0x85es
        0xb9es
        0xbb9s
        0xba7s
        0xba2s
        0xba3s
        0xb81s
        0xbb6s
        0xbbbs
        0xba2s
        0xbb2s
        0xbc1s
        0xbeas
        0xbe7s
        0xbe1s
        0xbe9s
        0xbc0s
        0xbeds
        0xbfas
        0xaa3s
        0xa90s
        0xa95s
        0xa98s
        0xa9es
        0xab3s
        0xa84s
        0xa85s
        0xa85s
        0xa9es
        0xa9fs
        0x984s
        0x9a8s
        0x9abs
        0x9abs
        0x9a6s
        0x9b7s
        0x9b4s
        0x9a2s
        0xa6cs
        0xa5bs
        0xa5as
        0xa5as
        0xa41s
        0xa40s
        0xa62s
        0xa47s
        0xa40s
        0xa45s
        0x43fs
        0x41ds
        0x408s
        0x419s
        0x41bs
        0x413s
        0x40es
        0x405s
        0x357s
        0x36cs
        0x366s
        0x36ds
        0x351s
        0x360s
        0x37ds
        0x371s
        0x353s
        0x36cs
        0x360s
        0x372s
        0xb9ds
        0xba6s
        0xbacs
        0xba7s
        0xb98s
        0xbaas
        0xbads
        0xb99s
        0xba6s
        0xbaas
        0xbb8s
        0xb77s
        0xb67s
        0xb66s
        0xb37s
        0xb36s
        0xb64s
        0xb64s
        0xaafs
        0xafbs
        0xae7s
        0xafes
        0xaffs
        0xaads
        0x93cs
        0x968s
        0x965s
        0x961s
        0x964s
        0x93es
        0x93cs
        0x92fs
        0x968s
        0x965s
        0x961s
        0x964s
        0x93es
        0x962s
        0x93cs
        0x931s
        0x93as
        0x927s
        0x97es
        0x92ds
        0x92as
        0x927s
        0x932s
        0x93bs
        0x963s
        0x97cs
        0x933s
        0x93fs
        0x92cs
        0x939s
        0x937s
        0x930s
        0x964s
        0x97es
        0x96es
        0x965s
        0x97es
        0x92es
        0x93fs
        0x93as
        0x93as
        0x937s
        0x930s
        0x939s
        0x964s
        0x97es
        0x96es
        0x97cs
        0x960s
        0x810s
        0x845s
        0x841s
        0x84bs
        0x80cs
        0x85fs
        0x85es
        0x84fs
        0x811s
        0x80es
        0x97ds
        0x97fs
        0x928s
        0x936s
        0x93bs
        0x92bs
        0x937s
        0x962s
        0x97ds
        0x5bas
        0x5b8s
        0x5f0s
        0x5fds
        0x5f1s
        0x5ffs
        0x5f0s
        0x5ecs
        0x5a5s
        0x5bas
        0x9d3s
        0x9d1s
        0x9cfs
        0x7ecs
        0x7ffs
        0x7b2s
        0x7bfs
        0x7b4s
        0x7a9s
        0x7ees
        0x889s
        0x89as
        0x8dds
        0x8c1s
        0x8d8s
        0x8d9s
        0x88bs
        0x8cfs
        0x8des
        0x8c3s
        0x8cfs
        0x894s
        0x8d3s
        0x8cfs
        0x8d6s
        0x8d7s
        0x3cds
        0x3ccs
        0x3des
        0x395s
        0x380s
        0x22ecs
        0x867s
        0x866s
        0x86bs
        0x86as
        0x800s
        0x864s
        0x866s
        0x863s
        0x863s
        0x80fs
        0x807s
        0x867s
        0x840s
        0x843s
        0x84bs
        0x806s
        0x589s
        0x58ds
        0x58as
        0x58ds
        0x589s
        0x58ds
        0x59es
        0x581s
        0x71cs
        0x702s
        0x705s
        0x70fs
        0x704s
        0x71cs
        -0x2500s
        -0x21e6s
        0x773s
        0x77fs
        0x77ds
        0x73es
        0x771s
        0x779s
        0x774s
        0x775s
        0x73es
        0x765s
        0x779s
        0x73es
        0x773s
        0x762s
        0x765s
        0x763s
        0x764s
        0x771s
        0x773s
        0x775s
        0x771s
        0x77es
    .end array-data
.end method

.method public constructor <init>()V
    .locals 55

    move-object/from16 v4, p0

    .prologue
    .line 1052
    move-object v0, v4

    move-object v2, v0

    invoke-direct {v2}, Landroid/app/Service;-><init>()V

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v24

    const v27, 0x657

    const v25, 0x8

    const v26, 0x7

    invoke-static/range {v24 .. v27}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v3, v24

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->TEXT_COLOR:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v20

    const v23, 0x149

    const v21, 0xf

    const v22, 0x7

    invoke-static/range {v20 .. v23}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v3, v20

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->TEXT_COLOR_2:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v13

    const v16, 0x6e5

    const v14, 0x16

    const v15, 0x7

    invoke-static/range {v13 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v3, v13

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->BTN_COLOR:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v32

    const v35, 0x7e9

    const v33, 0x1d

    const v34, 0x9

    invoke-static/range {v32 .. v35}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v3, v32

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->MENU_BG_COLOR:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v13

    const v16, 0x93c

    const v14, 0x26

    const v15, 0x9

    invoke-static/range {v13 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v3, v13

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->MENU_FEATURE_BG_COLOR:I

    move-object v2, v0

    const/16 v3, 0x122

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->MENU_WIDTH:I

    move-object v2, v0

    const/16 v3, 0xd2

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->MENU_HEIGHT:I

    move-object v2, v0

    const/high16 v3, 0x40800000    # 4.0f

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->MENU_CORNER:F

    move-object v2, v0

    const/16 v3, 0x32

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->ICON_SIZE:I

    move-object v2, v0

    const v3, 0x3f333333    # 0.7f

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->ICON_ALPHA:F

    move-object v2, v0

    const v3, -0xff0100

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->ToggleON:I

    move-object v2, v0

    const/high16 v3, -0x10000

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->ToggleOFF:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v38

    const v41, 0x2f3

    const v39, 0x2f

    const v40, 0x7

    invoke-static/range {v38 .. v41}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v3, v38

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->BtnON:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v35

    const v38, 0x3d3

    const v36, 0x36

    const v37, 0x7

    invoke-static/range {v35 .. v38}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v3, v35

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->BtnOFF:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v37

    const v40, 0x88e

    const v38, 0x3d

    const v39, 0x7

    invoke-static/range {v37 .. v40}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v3, v37

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->CategoryBG:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v10

    const v13, 0x2f2

    const v11, 0x44

    const v12, 0x7

    invoke-static/range {v10 .. v13}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v3, v10

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->SeekBarColor:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v38

    const v41, 0xbd9

    const v39, 0x4b

    const v40, 0x7

    invoke-static/range {v38 .. v41}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v3, v38

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->SeekBarProgressColor:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v32

    const v35, 0x5e0

    const v33, 0x52

    const v34, 0x7

    invoke-static/range {v32 .. v35}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v3, v32

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->CheckBoxColor:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v19

    const v22, 0xcbb

    const v20, 0x59

    const v21, 0x7

    invoke-static/range {v19 .. v22}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v3, v19

    invoke-static {v3}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v3

    iput v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->RadioColor:I

    move-object v2, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v37

    const v40, 0x6bd

    const v38, 0x60

    const v39, 0x7

    invoke-static/range {v37 .. v40}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v3, v37

    iput-object v3, v2, Luk/lgl/modmenu/FloatingModMenuService;->NumberTxtColor:Ljava/lang/String;

    return-void
.end method

.method private Button(ILjava/lang/String;)Landroid/view/View;
    .locals 65

    move-object/from16 v16, p2

    move/from16 v15, p1

    move-object/from16 v14, p0

    .prologue
    .line 587
    move-object v0, v14

    move v1, v15

    move-object/from16 v2, v16

    new-instance v7, Landroid/widget/Button;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    move-object v9, v0

    invoke-direct {v8, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v4, v7

    .line 588
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    const/4 v9, -0x1

    const/4 v10, -0x1

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v5, v7

    .line 589
    move-object v7, v5

    const/4 v8, 0x7

    const/4 v9, 0x5

    const/4 v10, 0x7

    const/4 v11, 0x5

    invoke-static {v7, v8, v9, v10, v11}, Ladrt/۟ۡۢ۟ۤ;->ۥۧۨۥ(Ljava/lang/Object;IIII)V

    .line 590
    move-object v7, v4

    move-object v8, v5

    invoke-static {v7, v8}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧۧ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 591
    move-object v7, v4

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v7, v8}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۥۢۦ(Ljava/lang/Object;I)V

    .line 592
    move-object v7, v4

    const/4 v8, 0x0

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۦۤ۟ۦ(Ljava/lang/Object;Z)V

    .line 593
    move-object v7, v4

    move-object v8, v2

    invoke-static {v8}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 594
    move-object v7, v4

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۣۤۢ(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 595
    move-object v7, v4

    new-instance v8, Luk/lgl/modmenu/FloatingModMenuService$100000010;

    move-object v13, v8

    move-object v8, v13

    move-object v9, v13

    move-object v10, v0

    move v11, v1

    move-object v12, v2

    invoke-direct {v9, v10, v11, v12}, Luk/lgl/modmenu/FloatingModMenuService$100000010;-><init>(Luk/lgl/modmenu/FloatingModMenuService;ILjava/lang/String;)V

    invoke-static {v7, v8}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤ۠ۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 616
    move-object v7, v4

    move-object v0, v7

    return-object v0
.end method

.method private ButtonLink(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 64

    move-object/from16 v15, p2

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    .prologue
    .line 620
    move-object v0, v13

    move-object v1, v14

    move-object v2, v15

    new-instance v7, Landroid/widget/Button;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    move-object v9, v0

    invoke-direct {v8, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v4, v7

    .line 621
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    const/4 v9, -0x1

    const/4 v10, -0x1

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v5, v7

    .line 622
    move-object v7, v5

    const/4 v8, 0x7

    const/4 v9, 0x5

    const/4 v10, 0x7

    const/4 v11, 0x5

    invoke-static {v7, v8, v9, v10, v11}, Ladrt/۟ۡۢ۟ۤ;->ۥۧۨۥ(Ljava/lang/Object;IIII)V

    .line 623
    move-object v7, v4

    move-object v8, v5

    invoke-static {v7, v8}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧۧ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 624
    move-object v7, v4

    const/4 v8, 0x0

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۦۤ۟ۦ(Ljava/lang/Object;Z)V

    .line 625
    move-object v7, v4

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v7, v8}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۥۢۦ(Ljava/lang/Object;I)V

    .line 626
    move-object v7, v4

    move-object v8, v1

    invoke-static {v8}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 627
    move-object v7, v4

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۣۤۢ(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 628
    move-object v7, v4

    new-instance v8, Luk/lgl/modmenu/FloatingModMenuService$100000011;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    move-object v10, v0

    move-object v11, v2

    invoke-direct {v9, v10, v11}, Luk/lgl/modmenu/FloatingModMenuService$100000011;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Ljava/lang/String;)V

    invoke-static {v7, v8}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤ۠ۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 636
    move-object v7, v4

    move-object v0, v7

    return-object v0
.end method

.method private ButtonOnOff(ILjava/lang/String;Z)Landroid/view/View;
    .locals 71

    move/from16 v23, p3

    move-object/from16 v22, p2

    move/from16 v21, p1

    move-object/from16 v20, p0

    .prologue
    .line 640
    move-object/from16 v0, v20

    move/from16 v1, v21

    move-object/from16 v2, v22

    move/from16 v3, v23

    new-instance v11, Landroid/widget/Button;

    move-object/from16 v19, v11

    move-object/from16 v11, v19

    move-object/from16 v12, v19

    move-object v13, v0

    invoke-direct {v12, v13}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v5, v11

    .line 641
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v11

    move-object/from16 v11, v19

    move-object/from16 v12, v19

    const/4 v13, -0x1

    const/4 v14, -0x1

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v6, v11

    .line 642
    move-object v11, v6

    const/4 v12, 0x7

    const/4 v13, 0x5

    const/4 v14, 0x7

    const/4 v15, 0x5

    invoke-static {v11, v12, v13, v14, v15}, Ladrt/۟ۡۢ۟ۤ;->ۥۧۨۥ(Ljava/lang/Object;IIII)V

    .line 643
    move-object v11, v5

    move-object v12, v6

    invoke-static {v11, v12}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧۧ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 644
    move-object v11, v5

    move-object v12, v0

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v12

    invoke-static {v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۥۢۦ(Ljava/lang/Object;I)V

    .line 645
    move-object v11, v5

    const/4 v12, 0x0

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->ۦۤ۟ۦ(Ljava/lang/Object;Z)V

    .line 647
    move-object v11, v2

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v32

    const v35, 0xa0c

    const v33, 0x67

    const v34, 0x6

    invoke-static/range {v32 .. v35}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v12, v32

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v12, v13}, Ladrt/۟ۡۢ۟ۤ;->ۣۡۨۤ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    move-object v7, v11

    .line 648
    move-object v11, v2

    move v12, v1

    move v13, v3

    invoke-static {v11, v12, v13}, Ladrt/ۣۡ۟۟;->۟ۢ۟ۧۨ(Ljava/lang/Object;IZ)Z

    move-result v11

    move v8, v11

    .line 649
    move v11, v8

    if-eqz v11, :cond_0

    .line 650
    move-object v11, v5

    new-instance v12, Ljava/lang/StringBuffer;

    move-object/from16 v19, v12

    move-object/from16 v12, v19

    move-object/from16 v13, v19

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    move-object v13, v7

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v43

    const v46, 0xa92

    const v44, 0x6d

    const v45, 0x4

    invoke-static/range {v43 .. v46}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v43

    move-object/from16 v13, v43

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static {v12}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 651
    move-object v11, v5

    move-object v12, v0

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۦۣۧ۠(Ljava/lang/Object;)I

    move-result v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 652
    const/4 v11, 0x0

    move v8, v11

    .line 658
    :goto_0
    move v11, v8

    move v9, v11

    .line 659
    move-object v11, v5

    new-instance v12, Luk/lgl/modmenu/FloatingModMenuService$100000012;

    move-object/from16 v19, v12

    move-object/from16 v12, v19

    move-object/from16 v13, v19

    move-object v14, v0

    move v15, v9

    move-object/from16 v16, v7

    move/from16 v17, v1

    move-object/from16 v18, v5

    invoke-direct/range {v13 .. v18}, Luk/lgl/modmenu/FloatingModMenuService$100000012;-><init>(Luk/lgl/modmenu/FloatingModMenuService;ZLjava/lang/String;ILandroid/widget/Button;)V

    invoke-static {v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤ۠ۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 676
    move-object v11, v5

    move-object v0, v11

    return-object v0

    .line 654
    :cond_0
    move-object v11, v5

    new-instance v12, Ljava/lang/StringBuffer;

    move-object/from16 v19, v12

    move-object/from16 v12, v19

    move-object/from16 v13, v19

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    move-object v13, v7

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v31

    const v34, 0x9f9

    const v32, 0x71

    const v33, 0x5

    invoke-static/range {v31 .. v34}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v13, v31

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static {v12}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 655
    move-object v11, v5

    move-object v12, v0

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۦۥۦۤ(Ljava/lang/Object;)I

    move-result v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 656
    const/4 v11, 0x1

    move v8, v11

    goto :goto_0
.end method

.method private Category(Ljava/lang/String;)Landroid/view/View;
    .locals 62

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 943
    move-object v0, v11

    move-object v1, v12

    new-instance v5, Landroid/widget/TextView;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v3, v5

    .line 944
    move-object v5, v3

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService;->ۢۡ۟ۢ(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۨۥۦ(Ljava/lang/Object;I)V

    .line 945
    move-object v5, v3

    move-object v6, v1

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v6

    invoke-static {v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 946
    move-object v5, v3

    const/16 v6, 0x11

    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->۟ۥۣ۟ۤ(Ljava/lang/Object;I)V

    .line 947
    move-object v5, v3

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v5, v6}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 948
    move-object v5, v3

    const/4 v6, 0x0

    check-cast v6, Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-static {v5, v6, v7}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤۡۤۢ(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 949
    move-object v5, v3

    const/4 v6, 0x0

    const/4 v7, 0x5

    const/4 v8, 0x0

    const/4 v9, 0x5

    invoke-static {v5, v6, v7, v8, v9}, Ladrt/ۣۡ۟۟;->ۣۤۧۢ(Ljava/lang/Object;IIII)V

    .line 950
    move-object v5, v3

    move-object v0, v5

    return-object v0
.end method

.method private CheckBox(ILjava/lang/String;Z)Landroid/view/View;
    .locals 66

    move/from16 v18, p3

    move-object/from16 v17, p2

    move/from16 v16, p1

    move-object/from16 v15, p0

    .prologue
    .line 837
    move-object v0, v15

    move/from16 v1, v16

    move-object/from16 v2, v17

    move/from16 v3, v18

    new-instance v7, Landroid/widget/CheckBox;

    move-object v14, v7

    move-object v7, v14

    move-object v8, v14

    move-object v9, v0

    invoke-direct {v8, v9}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    move-object v5, v7

    .line 838
    move-object v7, v5

    move-object v8, v2

    invoke-static {v7, v8}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۥۢۡۦ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 839
    move-object v7, v5

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v7, v8}, Ladrt/ۡ۟ۡۢ;->۟ۡۢ۟ۥ(Ljava/lang/Object;I)V

    .line 840
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v7

    const/16 v8, 0x15

    if-lt v7, v8, :cond_0

    .line 841
    move-object v7, v5

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۦۨ(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v8}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۤۤ(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-static {v7, v8}, Ladrt/ۡ۟ۡۢ;->ۦ۠ۢۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 842
    :cond_0
    move-object v7, v5

    move-object v8, v2

    move v9, v1

    move v10, v3

    invoke-static {v8, v9, v10}, Ladrt/ۣۡ۟۟;->۟ۢ۟ۧۨ(Ljava/lang/Object;IZ)Z

    move-result v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۧۧۡۡ(Ljava/lang/Object;Z)V

    .line 843
    move-object v7, v5

    new-instance v8, Luk/lgl/modmenu/FloatingModMenuService$100000018;

    move-object v14, v8

    move-object v8, v14

    move-object v9, v14

    move-object v10, v0

    move-object v11, v5

    move-object v12, v2

    move v13, v1

    invoke-direct {v9, v10, v11, v12, v13}, Luk/lgl/modmenu/FloatingModMenuService$100000018;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/CheckBox;Ljava/lang/String;I)V

    invoke-static {v7, v8}, Ladrt/ۡ۟ۡۢ;->ۣۡۦۦ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 853
    move-object v7, v5

    move-object v0, v7

    return-object v0
.end method

.method private Collapse(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 68
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v19, p2

    move-object/from16 v18, p1

    move-object/from16 v17, p0

    .prologue
    .line 897
    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    const/4 v11, -0x1

    const/4 v12, -0x1

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v4, v9

    .line 898
    move-object v9, v4

    const/4 v10, 0x0

    const/4 v11, 0x5

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static {v9, v10, v11, v12, v13}, Ladrt/۟ۡۢ۟ۤ;->ۥۧۨۥ(Ljava/lang/Object;IIII)V

    .line 900
    new-instance v9, Landroid/widget/LinearLayout;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v5, v9

    .line 901
    move-object v9, v5

    move-object v10, v4

    invoke-static {v9, v10}, Ladrt/ۣۡ۟۟;->۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 902
    move-object v9, v5

    const/16 v10, 0x10

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۢ۟ۨۨ(Ljava/lang/Object;I)V

    .line 903
    move-object v9, v5

    const/4 v10, 0x1

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 905
    new-instance v9, Landroid/widget/LinearLayout;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v6, v9

    .line 906
    move-object v9, v6

    const/16 v10, 0x10

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۢ۟ۨۨ(Ljava/lang/Object;I)V

    .line 907
    move-object v9, v6

    const/4 v10, 0x0

    const/4 v11, 0x5

    const/4 v12, 0x0

    const/4 v13, 0x5

    invoke-static {v9, v10, v11, v12, v13}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۥ(Ljava/lang/Object;IIII)V

    .line 908
    move-object v9, v6

    const/4 v10, 0x1

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 909
    move-object v9, v6

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v35

    const v38, 0xbf1

    const v36, 0x76

    const v37, 0x7

    invoke-static/range {v35 .. v38}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v10, v35

    invoke-static {v10}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v10

    invoke-static {v9, v10}, Ladrt/ۡ۟ۡۢ;->۟۠ۦۤۦ(Ljava/lang/Object;I)V

    .line 910
    move-object v9, v6

    const/16 v10, 0x8

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۡۡ۠ۢ(Ljava/lang/Object;I)V

    .line 911
    move-object v9, v0

    move-object v10, v6

    iput-object v10, v9, Luk/lgl/modmenu/FloatingModMenuService;->mCollapse:Landroid/widget/LinearLayout;

    .line 913
    new-instance v9, Landroid/widget/TextView;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v7, v9

    .line 914
    move-object v9, v7

    move-object v10, v0

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService;->ۢۡ۟ۢ(Ljava/lang/Object;)I

    move-result v10

    invoke-static {v9, v10}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۨۥۦ(Ljava/lang/Object;I)V

    .line 915
    move-object v9, v7

    new-instance v10, Ljava/lang/StringBuffer;

    move-object/from16 v16, v10

    move-object/from16 v10, v16

    move-object/from16 v11, v16

    invoke-direct {v11}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v11, Ljava/lang/StringBuffer;

    move-object/from16 v16, v11

    move-object/from16 v11, v16

    move-object/from16 v12, v16

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v31

    const v34, 0xbbb

    const v32, 0x7d

    const v33, 0x2

    invoke-static/range {v31 .. v34}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v12, v31

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    move-object v12, v2

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-static {v11}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v33

    const v36, 0x980

    const v34, 0x7f

    const v35, 0x2

    invoke-static/range {v33 .. v36}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v33

    move-object/from16 v11, v33

    invoke-static {v10, v11}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-static {v10}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 916
    move-object v9, v7

    const/16 v10, 0x11

    invoke-static {v9, v10}, Ladrt/ۡ۟ۡۢ;->۟ۥۣ۟ۤ(Ljava/lang/Object;I)V

    .line 917
    move-object v9, v7

    move-object v10, v0

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v10

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 918
    move-object v9, v7

    const/4 v10, 0x0

    check-cast v10, Landroid/graphics/Typeface;

    const/4 v11, 0x1

    invoke-static {v9, v10, v11}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤۡۤۢ(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 919
    move-object v9, v7

    const/4 v10, 0x0

    const/16 v11, 0x14

    const/4 v12, 0x0

    const/16 v13, 0x14

    invoke-static {v9, v10, v11, v12, v13}, Ladrt/ۣۡ۟۟;->ۣۤۧۢ(Ljava/lang/Object;IIII)V

    .line 920
    move-object v9, v7

    new-instance v10, Luk/lgl/modmenu/FloatingModMenuService$100000020;

    move-object/from16 v16, v10

    move-object/from16 v10, v16

    move-object/from16 v11, v16

    move-object v12, v0

    move-object v13, v6

    move-object v14, v7

    move-object v15, v2

    invoke-direct {v11, v12, v13, v14, v15}, Luk/lgl/modmenu/FloatingModMenuService$100000020;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۤۥۣ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 937
    move-object v9, v5

    move-object v10, v7

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 938
    move-object v9, v5

    move-object v10, v6

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 939
    move-object v9, v1

    move-object v10, v5

    invoke-static {v9, v10}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private RadioButton(ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 76

    move-object/from16 v28, p3

    move-object/from16 v27, p2

    move/from16 v26, p1

    move-object/from16 v25, p0

    .prologue
    .line 858
    move-object/from16 v1, v25

    move/from16 v2, v26

    move-object/from16 v3, v27

    move-object/from16 v4, v28

    new-instance v15, Ljava/util/LinkedList;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    move-object/from16 v17, v4

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v58

    const v61, 0xaf8

    const v59, 0x81

    const v60, 0x1

    invoke-static/range {v58 .. v61}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v58

    move-object/from16 v18, v58

    invoke-static/range {v17 .. v18}, Luk/lgl/modmenu/ۥۥۧ۠;->ۧۢۤ۟(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ladrt/ۣۡ۟۟;->ۤۤۢۢ(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v17

    invoke-direct/range {v16 .. v17}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    move-object v6, v15

    .line 860
    new-instance v15, Landroid/widget/TextView;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    move-object/from16 v17, v1

    invoke-direct/range {v16 .. v17}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v7, v15

    .line 861
    move-object v15, v7

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v24, v16

    move-object/from16 v16, v24

    move-object/from16 v17, v24

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v17, v3

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v36

    const v39, 0x47a

    const v37, 0x82

    const v38, 0x1

    invoke-static/range {v36 .. v39}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v17, v36

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 862
    move-object v15, v7

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v16, v0

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 864
    new-instance v15, Landroid/widget/RadioGroup;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    move-object/from16 v17, v1

    invoke-direct/range {v16 .. v17}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    move-object v8, v15

    .line 865
    move-object v15, v8

    const/16 v16, 0xa

    const/16 v17, 0x5

    const/16 v18, 0xa

    const/16 v19, 0x5

    invoke-static/range {v15 .. v19}, Ladrt/ۣۡ۟۟;->ۣ۟۠ۥۡ(Ljava/lang/Object;IIII)V

    .line 866
    move-object v15, v8

    const/16 v16, 0x1

    invoke-static/range {v15 .. v16}, Ladrt/ۣۡ۟۟;->۟ۤۨۨ۟(Ljava/lang/Object;I)V

    .line 867
    move-object v15, v8

    move-object/from16 v16, v7

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->۟۠ۨۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 869
    const/4 v15, 0x0

    move v9, v15

    :goto_0
    move v15, v9

    move-object/from16 v16, v6

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۢۡۡ(Ljava/lang/Object;)I

    move-result v16

    move/from16 v0, v16

    if-lt v15, v0, :cond_1

    .line 887
    move-object v15, v3

    move/from16 v16, v2

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۠۠ۧ(Ljava/lang/Object;I)I

    move-result v15

    move v9, v15

    .line 888
    move v15, v9

    const/16 v16, 0x0

    move/from16 v0, v16

    if-le v15, v0, :cond_0

    .line 889
    move-object v15, v7

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v24, v16

    move-object/from16 v16, v24

    move-object/from16 v17, v24

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v17, Ljava/lang/StringBuffer;

    move-object/from16 v24, v17

    move-object/from16 v17, v24

    move-object/from16 v18, v24

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v19, Ljava/lang/StringBuffer;

    move-object/from16 v24, v19

    move-object/from16 v19, v24

    move-object/from16 v20, v24

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v20, v3

    invoke-static/range {v19 .. v20}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v55

    const v58, 0x3e6

    const v56, 0x83

    const v57, 0xf

    invoke-static/range {v55 .. v58}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v55

    move-object/from16 v20, v55

    invoke-static/range {v19 .. v20}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v18 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    move-object/from16 v19, v1

    move-object/from16 v0, v19

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    invoke-static/range {v18 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v39

    const v42, 0x857

    const v40, 0x92

    const v41, 0x2

    invoke-static/range {v39 .. v42}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v18, v39

    invoke-static/range {v17 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    move-object/from16 v17, v6

    move/from16 v18, v9

    const/16 v19, 0x1

    add-int/lit8 v18, v18, -0x1

    invoke-static/range {v17 .. v18}, Ladrt/ۣۡ۟۟;->ۣۥ۟ۡ(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 890
    move-object v15, v8

    move/from16 v16, v9

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۨ۠ۢ(Ljava/lang/Object;I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/RadioButton;

    const/16 v16, 0x1

    invoke-static/range {v15 .. v16}, Ladrt/ۡ۟ۡۢ;->۟ۦۥۧ۟(Ljava/lang/Object;Z)V

    .line 893
    :cond_0
    move-object v15, v8

    move-object v1, v15

    return-object v1

    .line 870
    :cond_1
    new-instance v15, Landroid/widget/RadioButton;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    move-object/from16 v17, v1

    invoke-direct/range {v16 .. v17}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    move-object v10, v15

    .line 871
    move-object v15, v3

    move-object v11, v15

    move-object v15, v6

    move/from16 v16, v9

    invoke-static/range {v15 .. v16}, Ladrt/ۣۡ۟۟;->ۣۥ۟ۡ(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    move-object v12, v15

    .line 872
    new-instance v15, Luk/lgl/modmenu/FloatingModMenuService$100000019;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    move-object/from16 v17, v1

    move-object/from16 v18, v7

    move-object/from16 v19, v11

    move-object/from16 v20, v12

    move/from16 v21, v2

    move-object/from16 v22, v8

    move-object/from16 v23, v10

    invoke-direct/range {v16 .. v23}, Luk/lgl/modmenu/FloatingModMenuService$100000019;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ILandroid/widget/RadioGroup;Landroid/widget/RadioButton;)V

    move-object v13, v15

    .line 878
    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->ۦۤۧۨ()Ljava/io/PrintStream;

    move-result-object v15

    move-object/from16 v16, v6

    move/from16 v17, v9

    invoke-static/range {v16 .. v17}, Ladrt/ۣۡ۟۟;->ۣۥ۟ۡ(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    invoke-static/range {v15 .. v16}, Ladrt/ۣۡ۟۟;->۠ۡ۟ۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 879
    move-object v15, v10

    move-object/from16 v16, v6

    move/from16 v17, v9

    invoke-static/range {v16 .. v17}, Ladrt/ۣۡ۟۟;->ۣۥ۟ۡ(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    invoke-static/range {v15 .. v16}, Ladrt/ۣۡ۟۟;->۠۟۠۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 880
    move-object v15, v10

    const v16, -0x333334

    invoke-static/range {v15 .. v16}, Ladrt/ۡ۟ۡۢ;->ۣ۠۠۠(Ljava/lang/Object;I)V

    .line 881
    invoke-static/range {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v15

    const/16 v16, 0x15

    move/from16 v0, v16

    if-lt v15, v0, :cond_2

    .line 882
    move-object v15, v10

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۣۢۡ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v16, v0

    invoke-static/range {v16 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۤۤ(I)Landroid/content/res/ColorStateList;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/ۡ۟ۡۢ;->۟۠۠ۥۣ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 883
    :cond_2
    move-object v15, v10

    move-object/from16 v16, v13

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟ۧۧۥ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 884
    move-object v15, v8

    move-object/from16 v16, v10

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->۟۠ۨۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 869
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0
.end method

.method private RichTextView(Ljava/lang/String;)Landroid/view/View;
    .locals 62

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 954
    move-object v0, v11

    move-object v1, v12

    new-instance v5, Landroid/widget/TextView;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v3, v5

    .line 955
    move-object v5, v3

    move-object v6, v1

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v6

    invoke-static {v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 956
    move-object v5, v3

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v5, v6}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 957
    move-object v5, v3

    const/16 v6, 0xa

    const/4 v7, 0x5

    const/16 v8, 0xa

    const/4 v9, 0x5

    invoke-static {v5, v6, v7, v8, v9}, Ladrt/ۣۡ۟۟;->ۣۤۧۢ(Ljava/lang/Object;IIII)V

    .line 958
    move-object v5, v3

    move-object v0, v5

    return-object v0
.end method

.method private RichWebView(Ljava/lang/String;)Landroid/view/View;
    .locals 62

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    .prologue
    .line 962
    move-object v0, v11

    move-object v1, v12

    new-instance v5, Landroid/webkit/WebView;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    invoke-direct {v6, v7}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    move-object v3, v5

    .line 963
    move-object v5, v3

    move-object v6, v1

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v46

    const v49, 0x711

    const v47, 0x94

    const v48, 0x9

    invoke-static/range {v46 .. v49}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v7, v46

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v35

    const v38, 0x8c9

    const v36, 0x9d

    const v37, 0x5

    invoke-static/range {v35 .. v38}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v8, v35

    invoke-static {v5, v6, v7, v8}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۧۡۦ۠(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 964
    move-object v5, v3

    const/4 v6, 0x0

    invoke-static {v5, v6}, Luk/lgl/modmenu/ۥۥۧ۠;->۟۟ۡ۟ۢ(Ljava/lang/Object;I)V

    .line 965
    move-object v5, v3

    const/4 v6, 0x0

    const/4 v7, 0x5

    const/4 v8, 0x0

    const/4 v9, 0x5

    invoke-static {v5, v6, v7, v8, v9}, Ladrt/ۡ۟ۡۢ;->ۨۡ۠۠(Ljava/lang/Object;IIII)V

    .line 966
    move-object v5, v3

    invoke-static {v5}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۢ۠(Ljava/lang/Object;)Landroid/webkit/WebSettings;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۨۨ(Ljava/lang/Object;Z)V

    .line 967
    move-object v5, v3

    move-object v0, v5

    return-object v0
.end method

.method private SeekBar(ILjava/lang/String;II)Landroid/view/View;
    .locals 73

    move/from16 v26, p4

    move/from16 v25, p3

    move-object/from16 v24, p2

    move/from16 v23, p1

    move-object/from16 v22, p0

    .prologue
    .line 548
    move-object/from16 v0, v22

    move/from16 v1, v23

    move-object/from16 v2, v24

    move/from16 v3, v25

    move/from16 v4, v26

    move-object v11, v2

    move v12, v1

    invoke-static {v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۠۠ۧ(Ljava/lang/Object;I)I

    move-result v11

    move v6, v11

    .line 549
    new-instance v11, Landroid/widget/LinearLayout;

    move-object/from16 v21, v11

    move-object/from16 v11, v21

    move-object/from16 v12, v21

    move-object v13, v0

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v7, v11

    .line 550
    move-object v11, v7

    const/16 v12, 0xa

    const/4 v13, 0x5

    const/4 v14, 0x0

    const/4 v15, 0x5

    invoke-static {v11, v12, v13, v14, v15}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۥ(Ljava/lang/Object;IIII)V

    .line 551
    move-object v11, v7

    const/4 v12, 0x1

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 552
    move-object v11, v7

    const/16 v12, 0x11

    invoke-static {v11, v12}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧ۟ۧ(Ljava/lang/Object;I)V

    .line 554
    new-instance v11, Landroid/widget/TextView;

    move-object/from16 v21, v11

    move-object/from16 v11, v21

    move-object/from16 v12, v21

    move-object v13, v0

    invoke-direct {v12, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v8, v11

    .line 555
    move-object v11, v8

    new-instance v12, Ljava/lang/StringBuffer;

    move-object/from16 v21, v12

    move-object/from16 v12, v21

    move-object/from16 v13, v21

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v13, Ljava/lang/StringBuffer;

    move-object/from16 v21, v13

    move-object/from16 v13, v21

    move-object/from16 v14, v21

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v14, Ljava/lang/StringBuffer;

    move-object/from16 v21, v14

    move-object/from16 v14, v21

    move-object/from16 v15, v21

    invoke-direct {v15}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v16, v2

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v50

    const v53, 0x3ee

    const v51, 0xa2

    const v52, 0xf

    invoke-static/range {v50 .. v53}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v50

    move-object/from16 v16, v50

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v14

    move-object v15, v0

    invoke-static/range {v15 .. v15}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v14

    invoke-static {v14}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v34

    const v37, 0x72b

    const v35, 0xb1

    const v36, 0x2

    invoke-static/range {v34 .. v37}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v14, v34

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static {v13}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    move v13, v6

    const/4 v14, 0x0

    if-ne v13, v14, :cond_1

    move v13, v3

    :goto_0
    invoke-static {v12, v13}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static {v12}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v12

    invoke-static {v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 556
    move-object v11, v8

    move-object v12, v0

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v12

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 558
    new-instance v11, Landroid/widget/SeekBar;

    move-object/from16 v21, v11

    move-object/from16 v11, v21

    move-object/from16 v12, v21

    move-object v13, v0

    invoke-direct {v12, v13}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    move-object v9, v11

    .line 559
    move-object v11, v9

    const/16 v12, 0x19

    const/16 v13, 0xa

    const/16 v14, 0x23

    const/16 v15, 0xa

    invoke-static {v11, v12, v13, v14, v15}, Ladrt/ۡ۟ۡۢ;->۟ۥۤۡ(Ljava/lang/Object;IIII)V

    .line 560
    move-object v11, v9

    move v12, v4

    invoke-static {v11, v12}, Ladrt/ۡ۟ۡۢ;->۠ۡۧۢ(Ljava/lang/Object;I)V

    .line 561
    invoke-static/range {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v11

    const/16 v12, 0x1a

    if-lt v11, v12, :cond_0

    .line 562
    move-object v11, v9

    move v12, v3

    invoke-static {v11, v12}, Ladrt/ۣۡ۟۟;->۟ۤۨ۟۟(Ljava/lang/Object;I)V

    .line 563
    :cond_0
    move-object v11, v9

    move v12, v6

    const/4 v13, 0x0

    if-ne v12, v13, :cond_2

    move v12, v3

    :goto_1
    invoke-static {v11, v12}, Ladrt/ۡ۟ۡۢ;->۟ۤۧۨۧ(Ljava/lang/Object;I)V

    .line 564
    move-object v11, v9

    invoke-static {v11}, Ladrt/ۡ۟ۡۢ;->۟۟ۡۦۡ(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    move-object v12, v0

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService;->۟۟ۡ(Ljava/lang/Object;)I

    move-result v12

    invoke-static/range {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۡ۠۠()Landroid/graphics/PorterDuff$Mode;

    move-result-object v13

    invoke-static {v11, v12, v13}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟ۨۦ(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 565
    move-object v11, v9

    invoke-static {v11}, Luk/lgl/modmenu/ۥۥۧ۠;->۠۟ۧۤ(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    move-object v12, v0

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService;->ۨۡۧ(Ljava/lang/Object;)I

    move-result v12

    invoke-static/range {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۡ۠۠()Landroid/graphics/PorterDuff$Mode;

    move-result-object v13

    invoke-static {v11, v12, v13}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟ۨۦ(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 566
    move-object v11, v9

    new-instance v12, Luk/lgl/modmenu/FloatingModMenuService$100000009;

    move-object/from16 v21, v12

    move-object/from16 v12, v21

    move-object/from16 v13, v21

    move-object v14, v0

    move v15, v3

    move-object/from16 v16, v2

    move/from16 v17, v1

    move-object/from16 v18, v8

    invoke-direct/range {v13 .. v18}, Luk/lgl/modmenu/FloatingModMenuService$100000009;-><init>(Luk/lgl/modmenu/FloatingModMenuService;ILjava/lang/String;ILandroid/widget/TextView;)V

    invoke-static {v11, v12}, Ladrt/ۣۡ۟۟;->۟ۢۨ۠ۦ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 580
    move-object v11, v7

    move-object v12, v8

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 581
    move-object v11, v7

    move-object v12, v9

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 583
    move-object v11, v7

    move-object v0, v11

    return-object v0

    .line 555
    :cond_1
    move v13, v6

    goto/16 :goto_0

    .line 563
    :cond_2
    move v12, v6

    goto :goto_1
.end method

.method private Spinner(ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 70

    move-object/from16 v22, p3

    move-object/from16 v21, p2

    move/from16 v20, p1

    move-object/from16 v19, p0

    .prologue
    .line 680
    move-object/from16 v0, v19

    move/from16 v1, v20

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v45

    const v48, 0x7a9

    const v46, 0xb3

    const v47, 0x8

    invoke-static/range {v45 .. v48}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v11, v45

    new-instance v12, Ljava/lang/StringBuffer;

    move-object/from16 v18, v12

    move-object/from16 v12, v18

    move-object/from16 v13, v18

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v13, Ljava/lang/StringBuffer;

    move-object/from16 v18, v13

    move-object/from16 v13, v18

    move-object/from16 v14, v18

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v14, Ljava/lang/StringBuffer;

    move-object/from16 v18, v14

    move-object/from16 v14, v18

    move-object/from16 v15, v18

    invoke-direct {v15}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v18, v15

    move-object/from16 v15, v18

    move-object/from16 v16, v18

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v18, v16

    move-object/from16 v16, v18

    move-object/from16 v17, v18

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v42

    const v45, 0x722

    const v43, 0xbb

    const v44, 0x8

    invoke-static/range {v42 .. v45}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v17, v42

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    move/from16 v17, v1

    invoke-static/range {v16 .. v17}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v38

    const v41, 0x888

    const v39, 0xc3

    const v40, 0x1

    invoke-static/range {v38 .. v41}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v16, v38

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v14

    move-object v15, v2

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v14

    invoke-static {v14}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v42

    const v45, 0xb79

    const v43, 0xc4

    const v44, 0x1

    invoke-static/range {v42 .. v45}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v14, v42

    invoke-static {v13, v14}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-static {v13}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    move-object v13, v3

    invoke-static {v12, v13}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-static {v12}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Ladrt/ۡ۟ۡۢ;->ۣۤۢۥ(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v11

    .line 681
    new-instance v11, Ljava/util/LinkedList;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    move-object v13, v3

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v35

    const v38, 0x517

    const v36, 0xc5

    const v37, 0x1

    invoke-static/range {v35 .. v38}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v14, v35

    invoke-static {v13, v14}, Luk/lgl/modmenu/ۥۥۧ۠;->ۧۢۤ۟(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ladrt/ۣۡ۟۟;->ۤۤۢۢ(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    move-object v5, v11

    .line 685
    new-instance v11, Landroid/widget/LinearLayout;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    move-object v13, v0

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v6, v11

    .line 686
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    const/4 v13, -0x1

    const/4 v14, -0x1

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v7, v11

    .line 687
    move-object v11, v7

    const/16 v12, 0xa

    const/4 v13, 0x2

    const/16 v14, 0xa

    const/4 v15, 0x5

    invoke-static {v11, v12, v13, v14, v15}, Ladrt/۟ۡۢ۟ۤ;->ۥۧۨۥ(Ljava/lang/Object;IIII)V

    .line 688
    move-object v11, v6

    const/4 v12, 0x1

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 689
    move-object v11, v6

    move-object v12, v0

    invoke-static/range {v12 .. v12}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۣۤۢ(Ljava/lang/Object;)I

    move-result v12

    invoke-static {v11, v12}, Ladrt/ۡ۟ۡۢ;->۟۠ۦۤۦ(Ljava/lang/Object;I)V

    .line 690
    move-object v11, v6

    move-object v12, v7

    invoke-static {v11, v12}, Ladrt/ۣۡ۟۟;->۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 692
    new-instance v11, Landroid/widget/Spinner;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    move-object v13, v0

    const/4 v14, 0x1

    invoke-direct {v12, v13, v14}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    move-object v8, v11

    .line 693
    move-object v11, v8

    const/4 v12, 0x5

    const/16 v13, 0xa

    const/4 v14, 0x5

    const/16 v15, 0x8

    invoke-static {v11, v12, v13, v14, v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۤۡ۟(Ljava/lang/Object;IIII)V

    .line 694
    move-object v11, v8

    move-object v12, v7

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۧۧۤۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 695
    move-object v11, v8

    invoke-static {v11}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣۣ۟ۢۢ(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    const/4 v12, 0x1

    invoke-static/range {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۡ۠۠()Landroid/graphics/PorterDuff$Mode;

    move-result-object v13

    invoke-static {v11, v12, v13}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟ۨۦ(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 697
    new-instance v11, Landroid/widget/ArrayAdapter;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    move-object v13, v0

    const v14, 0x1090008

    move-object v15, v5

    invoke-direct {v12, v13, v14, v15}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    move-object v9, v11

    .line 698
    move-object v11, v9

    const v12, 0x1090009

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->ۣۣ۟۠۠(Ljava/lang/Object;I)V

    .line 700
    move-object v11, v8

    move-object v12, v9

    invoke-static {v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤۥۢۦ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 701
    move-object v11, v8

    move-object v12, v2

    move v13, v1

    invoke-static {v12, v13}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۠۠ۧ(Ljava/lang/Object;I)I

    move-result v12

    invoke-static {v11, v12}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۥۤ(Ljava/lang/Object;I)V

    .line 702
    move-object v11, v8

    new-instance v12, Luk/lgl/modmenu/FloatingModMenuService$100000013;

    move-object/from16 v18, v12

    move-object/from16 v12, v18

    move-object/from16 v13, v18

    move-object v14, v0

    move-object v15, v8

    move/from16 v16, v1

    invoke-direct/range {v13 .. v16}, Luk/lgl/modmenu/FloatingModMenuService$100000013;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/Spinner;I)V

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۧ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 713
    move-object v11, v6

    move-object v12, v8

    invoke-static {v11, v12}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 714
    move-object v11, v6

    move-object v0, v11

    return-object v0
.end method

.method private Switch(ILjava/lang/String;Z)Landroid/view/View;
    .locals 69

    move/from16 v21, p3

    move-object/from16 v20, p2

    move/from16 v19, p1

    move-object/from16 v18, p0

    .prologue
    .line 506
    move-object/from16 v0, v18

    move/from16 v1, v19

    move-object/from16 v2, v20

    move/from16 v3, v21

    new-instance v8, Landroid/widget/Switch;

    move-object/from16 v17, v8

    move-object/from16 v8, v17

    move-object/from16 v9, v17

    move-object v10, v0

    invoke-direct {v9, v10}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    move-object v5, v8

    .line 507
    new-instance v8, Landroid/content/res/ColorStateList;

    move-object/from16 v17, v8

    move-object/from16 v8, v17

    move-object/from16 v9, v17

    const/4 v10, 0x3

    new-array v10, v10, [[I

    move-object/from16 v17, v10

    move-object/from16 v10, v17

    move-object/from16 v11, v17

    const/4 v12, 0x0

    const/4 v13, 0x1

    new-array v13, v13, [I

    move-object/from16 v17, v13

    move-object/from16 v13, v17

    move-object/from16 v14, v17

    const/4 v15, 0x0

    const v16, -0x101009e

    aput v16, v14, v15

    aput-object v13, v11, v12

    move-object/from16 v17, v10

    move-object/from16 v10, v17

    move-object/from16 v11, v17

    const/4 v12, 0x1

    const/4 v13, 0x1

    new-array v13, v13, [I

    move-object/from16 v17, v13

    move-object/from16 v13, v17

    move-object/from16 v14, v17

    const/4 v15, 0x0

    const v16, 0x10100a0

    aput v16, v14, v15

    aput-object v13, v11, v12

    move-object/from16 v17, v10

    move-object/from16 v10, v17

    move-object/from16 v11, v17

    const/4 v12, 0x2

    const/4 v13, 0x0

    new-array v13, v13, [I

    aput-object v13, v11, v12

    const/4 v11, 0x3

    new-array v11, v11, [I

    move-object/from16 v17, v11

    move-object/from16 v11, v17

    move-object/from16 v12, v17

    const/4 v13, 0x0

    const v14, -0xffff01

    aput v14, v12, v13

    move-object/from16 v17, v11

    move-object/from16 v11, v17

    move-object/from16 v12, v17

    const/4 v13, 0x1

    move-object v14, v0

    invoke-static/range {v14 .. v14}, Luk/lgl/modmenu/FloatingModMenuService;->ۨ۟ۤۤ(Ljava/lang/Object;)I

    move-result v14

    aput v14, v12, v13

    move-object/from16 v17, v11

    move-object/from16 v11, v17

    move-object/from16 v12, v17

    const/4 v13, 0x2

    move-object v14, v0

    invoke-static/range {v14 .. v14}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۡۨۦ(Ljava/lang/Object;)I

    move-result v14

    aput v14, v12, v13

    invoke-direct {v9, v10, v11}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    move-object v6, v8

    .line 520
    invoke-static {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v8

    const/16 v9, 0x15

    if-lt v8, v9, :cond_0

    .line 521
    move-object v8, v5

    invoke-static {v8}, Ladrt/۟ۡۢ۟ۤ;->ۣۣ۠ۢ(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    move-object v9, v6

    invoke-static {v8, v9}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۢۡ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 522
    move-object v8, v5

    invoke-static {v8}, Ladrt/ۡ۟ۡۢ;->ۣ۟۠ۢۢ(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    move-object v9, v6

    invoke-static {v8, v9}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۢۡ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 524
    :cond_0
    move-object v8, v5

    move-object v9, v2

    invoke-static {v8, v9}, Ladrt/ۣۡ۟۟;->ۥۣ۟ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 525
    move-object v8, v5

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v9

    invoke-static {v8, v9}, Ladrt/ۣۡ۟۟;->۟ۥۨ(Ljava/lang/Object;I)V

    .line 526
    move-object v8, v5

    const/16 v9, 0xa

    const/4 v10, 0x5

    const/4 v11, 0x0

    const/4 v12, 0x5

    invoke-static {v8, v9, v10, v11, v12}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۥۣۨ(Ljava/lang/Object;IIII)V

    .line 527
    move-object v8, v5

    move-object v9, v2

    move v10, v1

    move v11, v3

    invoke-static {v9, v10, v11}, Ladrt/ۣۡ۟۟;->۟ۢ۟ۧۨ(Ljava/lang/Object;IZ)Z

    move-result v9

    invoke-static {v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۥۧۡۧ(Ljava/lang/Object;Z)V

    .line 528
    move-object v8, v5

    new-instance v9, Luk/lgl/modmenu/FloatingModMenuService$100000008;

    move-object/from16 v17, v9

    move-object/from16 v9, v17

    move-object/from16 v10, v17

    move-object v11, v0

    move-object v12, v2

    move v13, v1

    move-object v14, v5

    invoke-direct {v10, v11, v12, v13, v14}, Luk/lgl/modmenu/FloatingModMenuService$100000008;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Ljava/lang/String;ILandroid/widget/Switch;)V

    invoke-static {v8, v9}, Luk/lgl/modmenu/ۥۥۧ۠;->ۨۥۧ۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 544
    move-object v8, v5

    move-object v0, v8

    return-object v0
.end method

.method private TextField(ILjava/lang/String;ZI)Landroid/view/View;
    .locals 81

    move/from16 v34, p4

    move/from16 v33, p3

    move-object/from16 v32, p2

    move/from16 v31, p1

    move-object/from16 v30, p0

    .prologue
    .line 718
    move-object/from16 v2, v30

    move/from16 v3, v31

    move-object/from16 v4, v32

    move/from16 v5, v33

    move/from16 v6, v34

    new-instance v15, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    move-object/from16 v29, v15

    move-object/from16 v15, v29

    move-object/from16 v16, v29

    move-object/from16 v17, v2

    invoke-direct/range {v16 .. v17}, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    move-object v8, v15

    .line 719
    new-instance v15, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    move-object/from16 v29, v15

    move-object/from16 v15, v29

    move-object/from16 v16, v29

    move-object/from16 v17, v2

    invoke-direct/range {v16 .. v17}, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    move-object v9, v15

    .line 720
    new-instance v15, Landroid/widget/LinearLayout;

    move-object/from16 v29, v15

    move-object/from16 v15, v29

    move-object/from16 v16, v29

    move-object/from16 v17, v2

    invoke-direct/range {v16 .. v17}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v15

    .line 721
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v29, v15

    move-object/from16 v15, v29

    move-object/from16 v16, v29

    const/16 v17, -0x1

    const/16 v18, -0x1

    invoke-direct/range {v16 .. v18}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v11, v15

    .line 722
    move-object v15, v11

    const/16 v16, 0x7

    const/16 v17, 0x5

    const/16 v18, 0x7

    const/16 v19, 0x5

    invoke-static/range {v15 .. v19}, Ladrt/۟ۡۢ۟ۤ;->ۥۧۨۥ(Ljava/lang/Object;IIII)V

    .line 724
    new-instance v15, Landroid/widget/Button;

    move-object/from16 v29, v15

    move-object/from16 v15, v29

    move-object/from16 v16, v29

    move-object/from16 v17, v2

    invoke-direct/range {v16 .. v17}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v12, v15

    .line 725
    move v15, v5

    if-eqz v15, :cond_2

    .line 726
    move-object v15, v4

    move/from16 v16, v3

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۠۠ۧ(Ljava/lang/Object;I)I

    move-result v15

    move v13, v15

    .line 727
    move-object v15, v9

    move/from16 v16, v13

    const/16 v17, 0x0

    move/from16 v0, v16

    move/from16 v1, v17

    if-ne v0, v1, :cond_0

    const/16 v16, 0x1

    :goto_0
    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/FloatingModMenuService;->۟۠۠ۦۦ(Ljava/lang/Object;I)V

    .line 728
    move-object v15, v12

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v29, v16

    move-object/from16 v16, v29

    move-object/from16 v17, v29

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v17, Ljava/lang/StringBuffer;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v19, Ljava/lang/StringBuffer;

    move-object/from16 v29, v19

    move-object/from16 v19, v29

    move-object/from16 v20, v29

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v20, Ljava/lang/StringBuffer;

    move-object/from16 v29, v20

    move-object/from16 v20, v29

    move-object/from16 v21, v29

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v21, v4

    invoke-static/range {v20 .. v21}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v20

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v62

    const v65, 0x672

    const v63, 0xc6

    const v64, 0xf

    invoke-static/range {v62 .. v65}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v62

    move-object/from16 v21, v62

    invoke-static/range {v20 .. v21}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v19 .. v20}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v20, v0

    invoke-static/range {v19 .. v20}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v18 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v53

    const v56, 0x40c

    const v54, 0xd5

    const v55, 0x2

    invoke-static/range {v53 .. v56}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v19, v53

    invoke-static/range {v18 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v17

    move/from16 v18, v13

    const/16 v19, 0x0

    move/from16 v0, v18

    move/from16 v1, v19

    if-ne v0, v1, :cond_1

    const/16 v18, 0x1

    :goto_1
    invoke-static/range {v17 .. v18}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v49

    const v52, 0x474

    const v50, 0xd7

    const v51, 0x7

    invoke-static/range {v49 .. v52}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v49

    move-object/from16 v17, v49

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 734
    :goto_2
    move-object v15, v12

    const/16 v16, 0x0

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۦۤ۟ۦ(Ljava/lang/Object;Z)V

    .line 735
    move-object v15, v12

    move-object/from16 v16, v11

    invoke-static/range {v15 .. v16}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧۧ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 736
    move-object v15, v12

    move-object/from16 v16, v2

    move-object/from16 v0, v16

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۣۤۢ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v16, v0

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 737
    move-object v15, v12

    move-object/from16 v16, v2

    move-object/from16 v0, v16

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۤۦۡ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v16, v0

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۥۢۦ(Ljava/lang/Object;I)V

    .line 738
    move-object v15, v12

    new-instance v16, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-object/from16 v29, v16

    move-object/from16 v16, v29

    move-object/from16 v17, v29

    move-object/from16 v18, v2

    move/from16 v19, v6

    move/from16 v20, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v23, v12

    move-object/from16 v24, v4

    move/from16 v25, v3

    invoke-direct/range {v17 .. v25}, Luk/lgl/modmenu/FloatingModMenuService$100000017;-><init>(Luk/lgl/modmenu/FloatingModMenuService;IZLuk/lgl/modmenu/FloatingModMenuService$EditTextString;Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;Landroid/widget/Button;Ljava/lang/String;I)V

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤ۠ۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 832
    move-object v15, v10

    move-object/from16 v16, v12

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 833
    move-object v15, v10

    move-object v2, v15

    return-object v2

    .line 727
    :cond_0
    move/from16 v16, v13

    goto/16 :goto_0

    .line 728
    :cond_1
    move/from16 v18, v13

    goto/16 :goto_1

    .line 730
    :cond_2
    move-object v15, v4

    move/from16 v16, v3

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/ۥۥۧ۠;->۠۟۟ۢ(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v15

    move-object v13, v15

    .line 731
    move-object v15, v8

    move-object/from16 v16, v13

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    if-ne v0, v1, :cond_3

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v16

    :goto_3
    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/FloatingModMenuService;->۟۠ۦ۟۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 732
    move-object v15, v12

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v29, v16

    move-object/from16 v16, v29

    move-object/from16 v17, v29

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v17, Ljava/lang/StringBuffer;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v19, Ljava/lang/StringBuffer;

    move-object/from16 v29, v19

    move-object/from16 v19, v29

    move-object/from16 v20, v29

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v20, Ljava/lang/StringBuffer;

    move-object/from16 v29, v20

    move-object/from16 v20, v29

    move-object/from16 v21, v29

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v21, v4

    invoke-static/range {v20 .. v21}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v20

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v64

    const v67, 0x2ad

    const v65, 0xde

    const v66, 0xf

    invoke-static/range {v64 .. v67}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v64

    move-object/from16 v21, v64

    invoke-static/range {v20 .. v21}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v19 .. v20}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v20, v0

    invoke-static/range {v19 .. v20}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v18 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v44

    const v47, 0x47d

    const v45, 0xed

    const v46, 0x2

    invoke-static/range {v44 .. v47}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v44

    move-object/from16 v19, v44

    invoke-static/range {v18 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v17

    move-object/from16 v18, v13

    invoke-static/range {v17 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v60

    const v63, 0xbc4

    const v61, 0xef

    const v62, 0x7

    invoke-static/range {v60 .. v63}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v60

    move-object/from16 v17, v60

    invoke-static/range {v16 .. v17}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ladrt/ۡ۟ۡۢ;->ۨۥ۟ۡ(Ljava/lang/Object;)Landroid/text/Spanned;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 731
    :cond_3
    move-object/from16 v16, v13

    goto/16 :goto_3
.end method

.method private Thread()V
    .locals 55
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v4, p0

    .prologue
    .line 1015
    move-object v0, v4

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v2

    if-nez v2, :cond_0

    .line 1021
    :goto_0
    return-void

    .line 1018
    :cond_0
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۦۥۨۢ(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1019
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v2, v3}, Ladrt/ۣۡ۟۟;->۟ۤۡ۠(Ljava/lang/Object;I)V

    .line 1021
    :goto_1
    goto :goto_0

    :cond_1
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ladrt/ۣۡ۟۟;->۟ۤۡ۠(Ljava/lang/Object;I)V

    goto :goto_1
.end method

.method static synthetic access$1000018(Luk/lgl/modmenu/FloatingModMenuService;[Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 59

    move-object/from16 v10, p2

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v2, v10

    move-object v5, v0

    move-object v6, v1

    move-object v7, v2

    invoke-static {v5, v6, v7}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۣۤۦ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$1000026(Luk/lgl/modmenu/FloatingModMenuService;ILjava/lang/String;)Landroid/view/View;
    .locals 59

    move-object/from16 v10, p2

    move/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move v1, v9

    move-object v2, v10

    move-object v5, v0

    move v6, v1

    move-object v7, v2

    invoke-static {v5, v6, v7}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۥ۟ۤ(Ljava/lang/Object;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v5

    move-object v0, v5

    return-object v0
.end method

.method static synthetic access$1000047(Luk/lgl/modmenu/FloatingModMenuService;Ljava/lang/String;)Landroid/view/View;
    .locals 57

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v4, v0

    move-object v5, v1

    invoke-static {v4, v5}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۤۥۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    move-object v0, v4

    return-object v0
.end method

.method static synthetic access$1000050(Luk/lgl/modmenu/FloatingModMenuService;)Z
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۢۤ(Ljava/lang/Object;)Z

    move-result v3

    move v0, v3

    return v0
.end method

.method static synthetic access$1000051(Luk/lgl/modmenu/FloatingModMenuService;I)I
    .locals 57

    move/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move v1, v7

    move-object v4, v0

    move v5, v1

    invoke-static {v4, v5}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۨۡ۠(Ljava/lang/Object;I)I

    move-result v4

    move v0, v4

    return v0
.end method

.method static synthetic access$1000054(Luk/lgl/modmenu/FloatingModMenuService;)V
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۤ۟ۢ(Ljava/lang/Object;)V

    return-void
.end method

.method private convertDipToPixels(I)I
    .locals 56

    move/from16 v6, p1

    move-object/from16 v5, p0

    .prologue
    .line 981
    move-object v0, v5

    move v1, v6

    move v3, v1

    int-to-float v3, v3

    move-object v4, v0

    invoke-static {v4}, Ladrt/ۣۡ۟۟;->۟۠ۦۢۦ(Ljava/lang/Object;)Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۧۢۧ۠(Ljava/lang/Object;)Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣۤۡۥ(Ljava/lang/Object;)F

    move-result v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-int v3, v3

    move v0, v3

    return v0
.end method

.method private dp(I)I
    .locals 57

    move/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 985
    move-object v0, v6

    move v1, v7

    const/4 v3, 0x1

    move v4, v1

    int-to-float v4, v4

    move-object v5, v0

    invoke-static {v5}, Ladrt/ۣۡ۟۟;->۟۠ۦۢۦ(Ljava/lang/Object;)Landroid/content/res/Resources;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۧۢۧ۠(Ljava/lang/Object;)Landroid/util/DisplayMetrics;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ladrt/۟ۡۢ۟ۤ;->ۡۨ۟(IFLjava/lang/Object;)F

    move-result v3

    float-to-int v3, v3

    move v0, v3

    return v0
.end method

.method private featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 73
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Landroid/widget/LinearLayout;",
            ")V"
        }
    .end annotation

    move-object/from16 v24, p2

    move-object/from16 v23, p1

    move-object/from16 v22, p0

    .prologue
    .line 419
    move-object/from16 v0, v22

    move-object/from16 v1, v23

    move-object/from16 v2, v24

    const/4 v14, 0x0

    move v5, v14

    .line 420
    move-object v14, v2

    move-object v6, v14

    .line 422
    const/4 v14, 0x0

    move v7, v14

    :goto_0
    move v14, v7

    move-object v15, v1

    array-length v15, v15

    if-lt v14, v15, :cond_0

    return-void

    .line 423
    :cond_0
    const/4 v14, 0x0

    move v8, v14

    .line 425
    move-object v14, v1

    move v15, v7

    aget-object v14, v14, v15

    move-object v9, v14

    .line 426
    move-object v14, v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v57

    const v60, 0x1d4

    const v58, 0xf6

    const v59, 0x5

    invoke-static/range {v57 .. v60}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v57

    move-object/from16 v15, v57

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->ۡۧۢۨ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    .line 427
    const/4 v14, 0x1

    move v8, v14

    .line 428
    move-object v14, v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v57

    const v60, 0x6e8

    const v58, 0xfb

    const v59, 0x5

    invoke-static/range {v57 .. v60}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v57

    move-object/from16 v15, v57

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Ladrt/ۡ۟ۡۢ;->ۤۡۦۢ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    .line 431
    :cond_1
    move-object v14, v6

    move-object v2, v14

    .line 432
    move-object v14, v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v47

    const v50, 0x914

    const v48, 0x100

    const v49, 0xc

    invoke-static/range {v47 .. v50}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v15, v47

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->ۡۧۢۨ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2

    .line 434
    move-object v14, v0

    invoke-static/range {v14 .. v14}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۦ۠ۧ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v14

    move-object v2, v14

    .line 435
    move-object v14, v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v36

    const v39, 0xc2d

    const v37, 0x10c

    const v38, 0xc

    invoke-static/range {v36 .. v39}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v15, v36

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Ladrt/ۡ۟ۡۢ;->ۤۡۦۢ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    .line 437
    :cond_2
    move-object v14, v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v56

    const v59, 0xbb5

    const v57, 0x118

    const v58, 0x1

    invoke-static/range {v56 .. v59}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v56

    move-object/from16 v15, v56

    invoke-static {v14, v15}, Luk/lgl/modmenu/ۥۥۧ۠;->ۧۢۤ۟(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v14

    move-object v10, v14

    .line 440
    move-object v14, v10

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-static {v14}, Ladrt/ۡ۟ۡۢ;->ۦۨۦۥ(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_3

    move-object v14, v10

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v30

    const v33, 0x3f6

    const v31, 0x119

    const v32, 0x7

    invoke-static/range {v30 .. v33}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v15, v30

    invoke-static {v14, v15}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۢۥۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 441
    :cond_3
    move-object v14, v10

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-static {v14}, Ladrt/۟ۡۢ۟ۤ;->۟۟۟ۥۣ(Ljava/lang/Object;)I

    move-result v14

    move v4, v14

    .line 442
    move-object v14, v9

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v16, v10

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v61

    const v64, 0x651

    const v62, 0x120

    const v63, 0x1

    invoke-static/range {v61 .. v64}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v61

    move-object/from16 v16, v61

    invoke-static/range {v15 .. v16}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-static {v15}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۧۥۥ()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Ladrt/ۡ۟ۡۢ;->ۤۡۦۢ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    .line 443
    add-int/lit8 v5, v5, 0x1

    .line 448
    :goto_1
    move-object v14, v9

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v32

    const v35, 0x3d8

    const v33, 0x121

    const v34, 0x1

    invoke-static/range {v32 .. v35}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v15, v32

    invoke-static {v14, v15}, Luk/lgl/modmenu/ۥۥۧ۠;->ۧۢۤ۟(Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v14

    move-object v11, v14

    .line 449
    move-object v14, v11

    const/4 v15, 0x0

    aget-object v14, v14, v15

    move-object v12, v14

    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v34

    const v37, 0x5a3

    const v35, 0x122

    const v36, 0x6

    invoke-static/range {v34 .. v37}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v15, v34

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_6

    .line 451
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move/from16 v18, v8

    invoke-static/range {v15 .. v18}, Luk/lgl/modmenu/FloatingModMenuService;->۟۟ۨۧۦ(Ljava/lang/Object;ILjava/lang/Object;Z)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 422
    :cond_4
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 446
    :cond_5
    move v14, v7

    move v15, v5

    sub-int/2addr v14, v15

    move v4, v14

    goto :goto_1

    .line 452
    :cond_6
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v52

    const v55, 0xc97

    const v53, 0x128

    const v54, 0x7

    invoke-static/range {v52 .. v55}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v52

    move-object/from16 v15, v52

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_7

    .line 454
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move-object/from16 v18, v11

    const/16 v19, 0x2

    aget-object v18, v18, v19

    invoke-static/range {v18 .. v18}, Ladrt/۟ۡۢ۟ۤ;->۟۟۟ۥۣ(Ljava/lang/Object;)I

    move-result v18

    move-object/from16 v19, v11

    const/16 v20, 0x3

    aget-object v19, v19, v20

    invoke-static/range {v19 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۟۟ۥۣ(Ljava/lang/Object;)I

    move-result v19

    invoke-static/range {v15 .. v19}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۥۣۢ(Ljava/lang/Object;ILjava/lang/Object;II)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 455
    goto :goto_2

    :cond_7
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v42

    const v45, 0x661

    const v43, 0x12f

    const v44, 0x6

    invoke-static/range {v42 .. v45}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v15, v42

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_8

    .line 457
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    invoke-static/range {v15 .. v17}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۥ۟ۤ(Ljava/lang/Object;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 458
    goto :goto_2

    :cond_8
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v59

    const v62, 0x72c

    const v60, 0x135

    const v61, 0xb

    invoke-static/range {v59 .. v62}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v59

    move-object/from16 v15, v59

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_9

    .line 460
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move/from16 v18, v8

    invoke-static/range {v15 .. v18}, Luk/lgl/modmenu/FloatingModMenuService;->ۤۢۢ۟(Ljava/lang/Object;ILjava/lang/Object;Z)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 461
    goto/16 :goto_2

    :cond_9
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v38

    const v41, 0x727

    const v39, 0x140

    const v40, 0x7

    invoke-static/range {v38 .. v41}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v15, v38

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_a

    .line 463
    move-object v14, v2

    move-object v15, v0

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۤۢۧۥ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 464
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move-object/from16 v18, v11

    const/16 v19, 0x2

    aget-object v18, v18, v19

    invoke-static/range {v15 .. v18}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۡۢ۠(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 465
    goto/16 :goto_2

    :cond_a
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v54

    const v57, 0x82a

    const v55, 0x147

    const v56, 0x9

    invoke-static/range {v54 .. v57}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v54

    move-object/from16 v15, v54

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_b

    .line 467
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v15 .. v19}, Luk/lgl/modmenu/FloatingModMenuService;->ۥ۠۠ۥ(Ljava/lang/Object;ILjava/lang/Object;ZI)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 468
    goto/16 :goto_2

    :cond_b
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v36

    const v39, 0xbd7

    const v37, 0x150

    const v38, 0xa

    invoke-static/range {v36 .. v39}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v15, v36

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_e

    .line 470
    move-object v14, v11

    array-length v14, v14

    const/4 v15, 0x3

    if-ne v14, v15, :cond_c

    .line 471
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x2

    aget-object v17, v17, v18

    const/16 v18, 0x1

    move-object/from16 v19, v11

    const/16 v20, 0x1

    aget-object v19, v19, v20

    invoke-static/range {v19 .. v19}, Ladrt/۟ۡۢ۟ۤ;->۟۟۟ۥۣ(Ljava/lang/Object;)I

    move-result v19

    invoke-static/range {v15 .. v19}, Luk/lgl/modmenu/FloatingModMenuService;->ۥ۠۠ۥ(Ljava/lang/Object;ILjava/lang/Object;ZI)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 472
    :cond_c
    move-object v14, v11

    array-length v14, v14

    const/4 v15, 0x2

    if-ne v14, v15, :cond_d

    .line 473
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    const/16 v18, 0x1

    const/16 v19, 0x0

    invoke-static/range {v15 .. v19}, Luk/lgl/modmenu/FloatingModMenuService;->ۥ۠۠ۥ(Ljava/lang/Object;ILjava/lang/Object;ZI)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 474
    :cond_d
    goto/16 :goto_2

    :cond_e
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v55

    const v58, 0xb82

    const v56, 0x15a

    const v57, 0x8

    invoke-static/range {v55 .. v58}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v55

    move-object/from16 v15, v55

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_f

    .line 476
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move/from16 v18, v8

    invoke-static/range {v15 .. v18}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۧۤ۠(Ljava/lang/Object;ILjava/lang/Object;Z)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 477
    goto/16 :goto_2

    :cond_f
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v30

    const v33, 0xaf1

    const v31, 0x162

    const v32, 0xb

    invoke-static/range {v30 .. v33}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v15, v30

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_10

    .line 479
    move-object v14, v2

    move-object v15, v0

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move-object/from16 v18, v11

    const/16 v19, 0x2

    aget-object v18, v18, v19

    invoke-static/range {v15 .. v18}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۡۦۦ(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 480
    goto/16 :goto_2

    :cond_10
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v56

    const v59, 0x9c7

    const v57, 0x16d

    const v58, 0x8

    invoke-static/range {v56 .. v59}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v56

    move-object/from16 v15, v56

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_11

    .line 482
    move-object v14, v0

    move-object v15, v2

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-static/range {v14 .. v16}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۣۣۨ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 483
    add-int/lit8 v5, v5, 0x1

    .line 484
    goto/16 :goto_2

    :cond_11
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v54

    const v57, 0xa2e

    const v55, 0x175

    const v56, 0xa

    invoke-static/range {v54 .. v57}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v54

    move-object/from16 v15, v54

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_12

    .line 486
    add-int/lit8 v5, v5, 0x1

    .line 487
    move-object v14, v2

    move-object v15, v0

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    move-object/from16 v17, v11

    const/16 v18, 0x2

    aget-object v17, v17, v18

    invoke-static/range {v15 .. v17}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۤۨۧ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 488
    goto/16 :goto_2

    :cond_12
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v44

    const v47, 0x47c

    const v45, 0x17f

    const v46, 0x8

    invoke-static/range {v44 .. v47}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v44

    move-object/from16 v15, v44

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_13

    .line 490
    add-int/lit8 v5, v5, 0x1

    .line 491
    move-object v14, v2

    move-object v15, v0

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۤۥۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 492
    goto/16 :goto_2

    :cond_13
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v47

    const v50, 0x305

    const v48, 0x187

    const v49, 0xc

    invoke-static/range {v47 .. v50}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v15, v47

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_14

    .line 494
    add-int/lit8 v5, v5, 0x1

    .line 495
    move-object v14, v2

    move-object v15, v0

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۤۢۧۥ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 496
    goto/16 :goto_2

    :cond_14
    move-object v14, v12

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v49

    const v52, 0xbcf

    const v50, 0x193

    const v51, 0xb

    invoke-static/range {v49 .. v52}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v49

    move-object/from16 v15, v49

    invoke-static {v14, v15}, Ladrt/ۣۡ۟۟;->۟۟ۤ۠ۥ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_4

    .line 498
    add-int/lit8 v5, v5, 0x1

    .line 499
    move-object v14, v2

    move-object v15, v0

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-static/range {v15 .. v16}, Luk/lgl/modmenu/FloatingModMenuService;->ۤ۟(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v15

    invoke-static {v14, v15}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 500
    goto/16 :goto_2
.end method

.method private initFloating()V
    .locals 89
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v38, p0

    .prologue
    .line 139
    move-object/from16 v3, v38

    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/FrameLayout;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->rootFrame:Landroid/widget/FrameLayout;

    .line 140
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    invoke-static/range {v25 .. v25}, Luk/lgl/modmenu/FloatingModMenuService;->ۨۤ۟ۧ(Ljava/lang/Object;)Landroid/view/View$OnTouchListener;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۧۢ۟ۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 141
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/RelativeLayout;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->mRootContainer:Landroid/widget/RelativeLayout;

    .line 142
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/RelativeLayout;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->mCollapsed:Landroid/widget/RelativeLayout;

    .line 143
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۢۦ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣۦ۠ۥ(Ljava/lang/Object;I)V

    .line 144
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۢۦ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۦۤۦ(Ljava/lang/Object;)F

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۤ(Ljava/lang/Object;F)V

    .line 147
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->mExpanded:Landroid/widget/LinearLayout;

    .line 148
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x8

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۡۡ۠ۢ(Ljava/lang/Object;I)V

    .line 149
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۢۡۥۨ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟۠ۦۤۦ(Ljava/lang/Object;I)V

    .line 150
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 152
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    new-instance v25, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    move-object/from16 v28, v3

    move-object/from16 v0, v28

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۠ۡۧۥ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v28, v0

    invoke-static/range {v27 .. v28}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۢۧۥ(Ljava/lang/Object;I)I

    move-result v27

    const/16 v28, -0x2

    invoke-direct/range {v26 .. v28}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 153
    new-instance v24, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    invoke-direct/range {v25 .. v25}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v5, v24

    .line 154
    move-object/from16 v24, v5

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۦۤۦ(Ljava/lang/Object;)F

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟۟ۦ۠(Ljava/lang/Object;F)V

    .line 155
    move-object/from16 v24, v5

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۢۡۥۨ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣۣ۟ۨۨ(Ljava/lang/Object;I)V

    .line 156
    move-object/from16 v24, v5

    const/16 v25, 0x1

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v46

    const v49, 0xb54

    const v47, 0x19e

    const v48, 0x7

    invoke-static/range {v46 .. v49}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v26, v46

    invoke-static/range {v26 .. v26}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۨۦۦ(Ljava/lang/Object;)I

    move-result v26

    invoke-static/range {v24 .. v26}, Ladrt/ۡ۟ۡۢ;->۟ۥۦۡ۠(Ljava/lang/Object;II)V

    .line 160
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/ImageView;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->startimage:Landroid/widget/ImageView;

    .line 161
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    new-instance v25, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    const/16 v27, -0x2

    const/16 v28, -0x2

    invoke-direct/range {v26 .. v28}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۡۦۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 162
    const/16 v24, 0x1

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۢۨ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    move-object/from16 v26, v3

    invoke-static/range {v26 .. v26}, Ladrt/ۣۡ۟۟;->۟۠ۦۢۦ(Ljava/lang/Object;)Landroid/content/res/Resources;

    move-result-object v26

    invoke-static/range {v26 .. v26}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۧۢۧ۠(Ljava/lang/Object;)Landroid/util/DisplayMetrics;

    move-result-object v26

    invoke-static/range {v24 .. v26}, Ladrt/۟ۡۢ۟ۤ;->ۡۨ۟(IFLjava/lang/Object;)F

    move-result v24

    move/from16 v0, v24

    float-to-int v0, v0

    move/from16 v24, v0

    move/from16 v6, v24

    .line 163
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    invoke-static/range {v24 .. v24}, Ladrt/۟ۡۢ۟ۤ;->۟ۧ۟ۨ۟(Ljava/lang/Object;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v24

    move/from16 v25, v6

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 164
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    invoke-static/range {v24 .. v24}, Ladrt/۟ۡۢ۟ۤ;->۟ۧ۟ۨ۟(Ljava/lang/Object;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v24

    move/from16 v25, v6

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 166
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->ۤۧۦ۠()Landroid/widget/ImageView$ScaleType;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۤ۠ۦۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 167
    move-object/from16 v24, v3

    invoke-static/range {v24 .. v24}, Luk/lgl/modmenu/FloatingModMenuService;->ۦۨۨۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۦۣۧ(Ljava/lang/Object;I)[B

    move-result-object v24

    move-object/from16 v7, v24

    .line 168
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v7

    const/16 v26, 0x0

    move-object/from16 v27, v7

    move-object/from16 v0, v27

    array-length v0, v0

    move/from16 v27, v0

    invoke-static/range {v25 .. v27}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۢۤۢ(Ljava/lang/Object;II)Landroid/graphics/Bitmap;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۥۥۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 169
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    invoke-static/range {v24 .. v24}, Ladrt/۟ۡۢ۟ۤ;->۟ۧ۟ۨ۟(Ljava/lang/Object;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v24

    check-cast v24, Landroid/view/ViewGroup$MarginLayoutParams;

    move-object/from16 v25, v3

    const/16 v26, 0xa

    invoke-static/range {v25 .. v26}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۨۡ۠(Ljava/lang/Object;I)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 171
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    invoke-static/range {v25 .. v25}, Luk/lgl/modmenu/FloatingModMenuService;->ۨۤ۟ۧ(Ljava/lang/Object;)Landroid/view/View$OnTouchListener;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۦۤۥۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 172
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v24, v0

    new-instance v25, Luk/lgl/modmenu/FloatingModMenuService$100000001;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Luk/lgl/modmenu/FloatingModMenuService$100000001;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۥۤ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 180
    new-instance v24, Landroid/webkit/WebView;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, v24

    .line 181
    move-object/from16 v24, v8

    new-instance v25, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    const/16 v27, -0x2

    const/16 v28, -0x2

    invoke-direct/range {v26 .. v28}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۧۥۤۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 182
    const/16 v24, 0x1

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۢۨ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    move-object/from16 v26, v3

    invoke-static/range {v26 .. v26}, Ladrt/ۣۡ۟۟;->۟۠ۦۢۦ(Ljava/lang/Object;)Landroid/content/res/Resources;

    move-result-object v26

    invoke-static/range {v26 .. v26}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۧۢۧ۠(Ljava/lang/Object;)Landroid/util/DisplayMetrics;

    move-result-object v26

    invoke-static/range {v24 .. v26}, Ladrt/۟ۡۢ۟ۤ;->ۡۨ۟(IFLjava/lang/Object;)F

    move-result v24

    move/from16 v0, v24

    float-to-int v0, v0

    move/from16 v24, v0

    move/from16 v9, v24

    .line 183
    move-object/from16 v24, v8

    invoke-static/range {v24 .. v24}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۡۥ۠(Ljava/lang/Object;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v24

    move/from16 v25, v9

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 184
    move-object/from16 v24, v8

    invoke-static/range {v24 .. v24}, Luk/lgl/modmenu/ۥۥۧ۠;->ۦۡۥ۠(Ljava/lang/Object;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v24

    move/from16 v25, v9

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 185
    move-object/from16 v24, v8

    new-instance v25, Ljava/lang/StringBuffer;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v26, Ljava/lang/StringBuffer;

    move-object/from16 v37, v26

    move-object/from16 v26, v37

    move-object/from16 v27, v37

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v27, Ljava/lang/StringBuffer;

    move-object/from16 v37, v27

    move-object/from16 v27, v37

    move-object/from16 v28, v37

    invoke-direct/range {v28 .. v28}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v28, Ljava/lang/StringBuffer;

    move-object/from16 v37, v28

    move-object/from16 v28, v37

    move-object/from16 v29, v37

    invoke-direct/range {v29 .. v29}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v29, Ljava/lang/StringBuffer;

    move-object/from16 v37, v29

    move-object/from16 v29, v37

    move-object/from16 v30, v37

    invoke-direct/range {v30 .. v30}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v30, Ljava/lang/StringBuffer;

    move-object/from16 v37, v30

    move-object/from16 v30, v37

    move-object/from16 v31, v37

    invoke-direct/range {v31 .. v31}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v31, Ljava/lang/StringBuffer;

    move-object/from16 v37, v31

    move-object/from16 v31, v37

    move-object/from16 v32, v37

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v32, Ljava/lang/StringBuffer;

    move-object/from16 v37, v32

    move-object/from16 v32, v37

    move-object/from16 v33, v37

    invoke-direct/range {v33 .. v33}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v33, Ljava/lang/StringBuffer;

    move-object/from16 v37, v33

    move-object/from16 v33, v37

    move-object/from16 v34, v37

    invoke-direct/range {v34 .. v34}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v34, Ljava/lang/StringBuffer;

    move-object/from16 v37, v34

    move-object/from16 v34, v37

    move-object/from16 v35, v37

    invoke-direct/range {v35 .. v35}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v35, Ljava/lang/StringBuffer;

    move-object/from16 v37, v35

    move-object/from16 v35, v37

    move-object/from16 v36, v37

    invoke-direct/range {v36 .. v36}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v60

    const v63, 0xa93

    const v61, 0x1a5

    const v62, 0x6

    invoke-static/range {v60 .. v63}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v60

    move-object/from16 v36, v60

    invoke-static/range {v35 .. v36}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v35

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v67

    const v70, 0x900

    const v68, 0x1ab

    const v69, 0xd

    invoke-static/range {v67 .. v70}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧ([SIII)Ljava/lang/String;

    move-result-object v67

    move-object/from16 v36, v67

    invoke-static/range {v35 .. v36}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v35

    invoke-static/range {v35 .. v35}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v35

    invoke-static/range {v34 .. v35}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v34

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v67

    const v70, 0x95e

    const v68, 0x1b8

    const v69, 0x24

    invoke-static/range {v67 .. v70}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v67

    move-object/from16 v35, v67

    invoke-static/range {v34 .. v35}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v34

    invoke-static/range {v34 .. v34}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v34

    invoke-static/range {v33 .. v34}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v33

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v73

    const v76, 0x82c

    const v74, 0x1dc

    const v75, 0xa

    invoke-static/range {v73 .. v76}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v73

    move-object/from16 v34, v73

    invoke-static/range {v33 .. v34}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v33

    invoke-static/range {v33 .. v33}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v33

    invoke-static/range {v32 .. v33}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v32

    move-object/from16 v33, v3

    invoke-static/range {v33 .. v33}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۧۤۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v33

    invoke-static/range {v32 .. v33}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v32

    invoke-static/range {v32 .. v32}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v32

    invoke-static/range {v31 .. v32}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v31

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v66

    const v69, 0x95f

    const v67, 0x1e6

    const v68, 0x9

    invoke-static/range {v66 .. v69}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v66

    move-object/from16 v32, v66

    invoke-static/range {v31 .. v32}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v31

    invoke-static/range {v31 .. v31}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v31

    invoke-static/range {v30 .. v31}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v30

    move-object/from16 v31, v3

    move-object/from16 v0, v31

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۢۨ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v31, v0

    invoke-static/range {v30 .. v31}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v30

    invoke-static/range {v30 .. v30}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v30

    invoke-static/range {v29 .. v30}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v29

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v44

    const v47, 0x598

    const v45, 0x1ef

    const v46, 0xa

    invoke-static/range {v44 .. v47}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v44

    move-object/from16 v30, v44

    invoke-static/range {v29 .. v30}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v29

    invoke-static/range {v29 .. v29}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v29

    invoke-static/range {v28 .. v29}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v28

    move-object/from16 v29, v3

    move-object/from16 v0, v29

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۢۨ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v29, v0

    invoke-static/range {v28 .. v29}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۡۨ(Ljava/lang/Object;I)Ljava/lang/StringBuffer;

    move-result-object v28

    invoke-static/range {v28 .. v28}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v28

    invoke-static/range {v27 .. v28}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v27

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v53

    const v56, 0x9f1

    const v54, 0x1f9

    const v55, 0x3

    invoke-static/range {v53 .. v56}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v28, v53

    invoke-static/range {v27 .. v28}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v27

    invoke-static/range {v27 .. v27}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v27

    invoke-static/range {v26 .. v27}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v26

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v50

    const v53, 0x7d0

    const v51, 0x1fc

    const v52, 0x7

    invoke-static/range {v50 .. v53}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v50

    move-object/from16 v27, v50

    invoke-static/range {v26 .. v27}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v26

    invoke-static/range {v26 .. v26}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v26

    invoke-static/range {v25 .. v26}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v25

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v66

    const v69, 0x8b5

    const v67, 0x203

    const v68, 0x7

    invoke-static/range {v66 .. v69}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v66

    move-object/from16 v26, v66

    invoke-static/range {v25 .. v26}, Ladrt/۟ۡۢ۟ۤ;->۟۠ۢۤۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v25

    invoke-static/range {v25 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟ۧۤۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v25

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v60

    const v63, 0x8bb

    const v61, 0x20a

    const v62, 0x9

    invoke-static/range {v60 .. v63}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v60

    move-object/from16 v26, v60

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v64

    const v67, 0x3b8

    const v65, 0x213

    const v66, 0x5

    invoke-static/range {v64 .. v67}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v64

    move-object/from16 v27, v64

    invoke-static/range {v24 .. v27}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۧۡۦ۠(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 191
    move-object/from16 v24, v8

    const/16 v25, 0x0

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->۟۟ۡ۟ۢ(Ljava/lang/Object;I)V

    .line 192
    move-object/from16 v24, v8

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۦۤۦ(Ljava/lang/Object;)F

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۤ۟ۥ۟(Ljava/lang/Object;F)V

    .line 193
    move-object/from16 v24, v8

    invoke-static/range {v24 .. v24}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۡۢ۠(Ljava/lang/Object;)Landroid/webkit/WebSettings;

    move-result-object v24

    const/16 v25, 0x1

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۨۨ(Ljava/lang/Object;Z)V

    .line 194
    move-object/from16 v24, v8

    move-object/from16 v25, v3

    invoke-static/range {v25 .. v25}, Luk/lgl/modmenu/FloatingModMenuService;->ۨۤ۟ۧ(Ljava/lang/Object;)Landroid/view/View$OnTouchListener;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 197
    new-instance v24, Landroid/widget/TextView;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v10, v24

    .line 198
    move-object/from16 v24, v10

    invoke-static/range {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v25

    const/16 v26, 0x17

    move/from16 v0, v25

    move/from16 v1, v26

    if-lt v0, v1, :cond_0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v77

    const v80, 0x475

    const v78, 0x218

    const v79, 0x1

    invoke-static/range {v77 .. v80}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v77

    move-object/from16 v25, v77

    :goto_0
    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۢۡۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 199
    move-object/from16 v24, v10

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۥۤۥ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 200
    move-object/from16 v24, v10

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->ۦ۠ۧۦ()Landroid/graphics/Typeface;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->۟ۦۤ۟ۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 201
    move-object/from16 v24, v10

    const/high16 v25, 0x41a00000    # 20.0f

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۡۤۥ(Ljava/lang/Object;F)V

    .line 202
    new-instance v24, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    const/16 v26, -0x2

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object/from16 v11, v24

    .line 203
    move-object/from16 v24, v11

    const/16 v25, 0xb

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣۧۢۧ(Ljava/lang/Object;I)V

    .line 204
    move-object/from16 v24, v10

    move-object/from16 v25, v11

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->ۣۣ۠ۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 205
    move-object/from16 v24, v10

    new-instance v25, Luk/lgl/modmenu/FloatingModMenuService$100000002;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Luk/lgl/modmenu/FloatingModMenuService$100000002;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۤۥۣ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 226
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->mSettings:Landroid/widget/LinearLayout;

    .line 227
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۣۧۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 228
    move-object/from16 v24, v3

    move-object/from16 v25, v3

    invoke-static/range {v25 .. v25}, Luk/lgl/modmenu/FloatingModMenuService;->ۤ۟ۨۤ(Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v25

    move-object/from16 v26, v3

    move-object/from16 v0, v26

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۣۧۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v26, v0

    invoke-static/range {v24 .. v26}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۣۤۦ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 231
    new-instance v24, Landroid/widget/RelativeLayout;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v12, v24

    .line 232
    move-object/from16 v24, v12

    const/16 v25, 0xa

    const/16 v26, 0x5

    const/16 v27, 0xa

    const/16 v28, 0x5

    invoke-static/range {v24 .. v28}, Ladrt/۟ۡۢ۟ۤ;->۠ۤۦ(Ljava/lang/Object;IIII)V

    .line 233
    move-object/from16 v24, v12

    const/16 v25, 0x10

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟۟ۦۢ(Ljava/lang/Object;I)V

    .line 235
    new-instance v24, Landroid/widget/TextView;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v13, v24

    .line 236
    move-object/from16 v24, v13

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۥۤۥ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 237
    move-object/from16 v24, v13

    const/high16 v25, 0x41900000    # 18.0f

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۡۤۥ(Ljava/lang/Object;F)V

    .line 238
    move-object/from16 v24, v13

    const/16 v25, 0x11

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۣ۟ۤ(Ljava/lang/Object;I)V

    .line 239
    new-instance v24, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    const/16 v26, -0x2

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object/from16 v14, v24

    .line 240
    move-object/from16 v24, v14

    const/16 v25, 0xe

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣۧۢۧ(Ljava/lang/Object;I)V

    .line 241
    move-object/from16 v24, v13

    move-object/from16 v25, v14

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->ۣۣ۠ۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 242
    move-object/from16 v24, v3

    move-object/from16 v25, v13

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/FloatingModMenuService;->ۦۦۤۡ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 245
    new-instance v24, Landroid/widget/TextView;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v15, v24

    .line 247
    move-object/from16 v24, v15

    invoke-static/range {}, Ladrt/۟ۡۢ۟ۤ;->۟ۧۢۧۤ()Landroid/text/TextUtils$TruncateAt;

    move-result-object v25

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->۠ۦ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 248
    move-object/from16 v24, v15

    const/16 v25, -0x1

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۥۦۡ(Ljava/lang/Object;I)V

    .line 249
    move-object/from16 v24, v15

    const/16 v25, 0x1

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۨۦۨ(Ljava/lang/Object;Z)V

    .line 250
    move-object/from16 v24, v15

    const/16 v25, 0x1

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->ۣ۠ۤۧ(Ljava/lang/Object;Z)V

    .line 251
    move-object/from16 v24, v15

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۥۤۥ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    .line 252
    move-object/from16 v24, v15

    const/high16 v25, 0x41200000    # 10.0f

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۡۤۥ(Ljava/lang/Object;F)V

    .line 253
    move-object/from16 v24, v15

    const/16 v25, 0x11

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۣ۟ۤ(Ljava/lang/Object;I)V

    .line 254
    move-object/from16 v24, v15

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x5

    invoke-static/range {v24 .. v28}, Ladrt/ۣۡ۟۟;->ۣۤۧۢ(Ljava/lang/Object;IIII)V

    .line 255
    move-object/from16 v24, v3

    move-object/from16 v25, v15

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۤۧۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 258
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/ScrollView;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->scrollView:Landroid/widget/ScrollView;

    .line 260
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    const/16 v27, -0x1

    move-object/from16 v28, v3

    move-object/from16 v29, v3

    move-object/from16 v0, v29

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۡۨۧ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v29, v0

    invoke-static/range {v28 .. v29}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۢۧۥ(Ljava/lang/Object;I)I

    move-result v28

    invoke-direct/range {v26 .. v28}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    .line 261
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    move-object/from16 v0, v27

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v27, v0

    invoke-static/range {v27 .. v27}, Ladrt/ۡ۟ۡۢ;->۟ۥ۟ۢۦ(Ljava/lang/Object;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    .line 262
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۡۢۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    move-object/from16 v24, v0

    const/high16 v25, 0x3f800000    # 1.0f

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 263
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۥۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v0

    move-object/from16 v24, v0

    invoke-static/range {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۡۨۦ۠()Z

    move-result v25

    if-eqz v25, :cond_1

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۡۢۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    move-object/from16 v25, v0

    :goto_1
    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۤۨۦۦ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 264
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۥۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۨۢ۠(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->ۣ۟ۦۥۧ(Ljava/lang/Object;I)V

    .line 265
    move-object/from16 v24, v3

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->patches:Landroid/widget/LinearLayout;

    .line 266
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۠ۨۤۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣۦۥ(Ljava/lang/Object;I)V

    .line 269
    new-instance v24, Landroid/widget/RelativeLayout;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v16, v24

    .line 270
    move-object/from16 v24, v16

    const/16 v25, 0xa

    const/16 v26, 0x3

    const/16 v27, 0xa

    const/16 v28, 0x3

    invoke-static/range {v24 .. v28}, Ladrt/۟ۡۢ۟ۤ;->۠ۤۦ(Ljava/lang/Object;IIII)V

    .line 271
    move-object/from16 v24, v16

    const/16 v25, 0x11

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۣ۟۟ۦۢ(Ljava/lang/Object;I)V

    .line 274
    new-instance v24, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    const/16 v26, -0x2

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object/from16 v17, v24

    .line 275
    move-object/from16 v24, v17

    const/16 v25, 0x9

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣۧۢۧ(Ljava/lang/Object;I)V

    .line 277
    new-instance v24, Landroid/widget/Button;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v18, v24

    .line 278
    move-object/from16 v24, v18

    move-object/from16 v25, v17

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧۧ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 279
    move-object/from16 v24, v18

    const/16 v25, 0x0

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 280
    move-object/from16 v24, v18

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v57

    const v60, 0x82f

    const v58, 0x219

    const v59, 0x10

    invoke-static/range {v57 .. v60}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦ۠([SIII)Ljava/lang/String;

    move-result-object v57

    move-object/from16 v25, v57

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 281
    move-object/from16 v24, v18

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۥۤۥ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۥۢۦ(Ljava/lang/Object;I)V

    .line 282
    move-object/from16 v24, v18

    new-instance v25, Luk/lgl/modmenu/FloatingModMenuService$100000003;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Luk/lgl/modmenu/FloatingModMenuService$100000003;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤ۠ۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 290
    move-object/from16 v24, v18

    new-instance v25, Luk/lgl/modmenu/FloatingModMenuService$100000004;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Luk/lgl/modmenu/FloatingModMenuService$100000004;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۡۥۦۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 299
    new-instance v24, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    const/16 v26, -0x2

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object/from16 v19, v24

    .line 300
    move-object/from16 v24, v19

    const/16 v25, 0xb

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣۧۢۧ(Ljava/lang/Object;I)V

    .line 302
    new-instance v24, Landroid/widget/Button;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v20, v24

    .line 303
    move-object/from16 v24, v20

    move-object/from16 v25, v19

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۧۧ۟(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 304
    move-object/from16 v24, v20

    const/16 v25, 0x0

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->ۧۦۢ(Ljava/lang/Object;I)V

    .line 305
    move-object/from16 v24, v20

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v63

    const v66, 0x5c4

    const v64, 0x229

    const v65, 0x8

    invoke-static/range {v63 .. v66}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v63

    move-object/from16 v25, v63

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۥۣ۠ۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 306
    move-object/from16 v24, v20

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۥۤۥ(Ljava/lang/Object;)I

    move-result v0

    move/from16 v25, v0

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->ۥۥۢۦ(Ljava/lang/Object;I)V

    .line 307
    move-object/from16 v24, v20

    new-instance v25, Luk/lgl/modmenu/FloatingModMenuService$100000005;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Luk/lgl/modmenu/FloatingModMenuService$100000005;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    invoke-static/range {v24 .. v25}, Luk/lgl/modmenu/ۥۥۧ۠;->ۤ۠ۥۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 317
    invoke-static/range {}, Ladrt/ۡ۟ۡۢ;->ۧۡۤۡ()I

    move-result v24

    const/16 v25, 0x1a

    move/from16 v0, v24

    move/from16 v1, v25

    if-lt v0, v1, :cond_2

    const/16 v24, 0x7f6

    :goto_2
    move/from16 v21, v24

    .line 318
    move-object/from16 v24, v3

    new-instance v25, Landroid/view/WindowManager$LayoutParams;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    const/16 v27, -0x2

    const/16 v28, -0x2

    move/from16 v29, v21

    const/16 v30, 0x8

    const/16 v31, -0x3

    invoke-direct/range {v26 .. v31}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->params:Landroid/view/WindowManager$LayoutParams;

    .line 319
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۣ۟۠ۡ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x33

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 320
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۣ۟۠ۡ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x0

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 321
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۣ۟۠ۡ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    move-object/from16 v24, v0

    const/16 v25, 0x64

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 324
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۡ۠۠(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->ۥۤۧ۠(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 325
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۡ۠۠(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۢۦ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 326
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۡۡ۠۠(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 327
    move-object/from16 v24, v3

    invoke-static/range {v24 .. v24}, Luk/lgl/modmenu/FloatingModMenuService;->ۥۧۤۢ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v24

    if-eqz v24, :cond_3

    .line 328
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۢۦ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v8

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 332
    :goto_3
    move-object/from16 v24, v12

    move-object/from16 v25, v13

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 333
    move-object/from16 v24, v12

    move-object/from16 v25, v10

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 334
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v12

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 335
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v15

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 336
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۥۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۠ۨۤۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 337
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۡۥۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v0

    move-object/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 338
    move-object/from16 v24, v16

    move-object/from16 v25, v18

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 339
    move-object/from16 v24, v16

    move-object/from16 v25, v20

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 340
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v16

    invoke-static/range {v24 .. v25}, Ladrt/۟ۡۢ۟ۤ;->۟ۤۢۡۥ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 341
    move-object/from16 v24, v3

    move-object/from16 v25, v3

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v48

    const v51, 0x76b

    const v49, 0x231

    const v50, 0x6

    invoke-static/range {v48 .. v51}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v26, v48

    invoke-static/range {v25 .. v26}, Ladrt/ۡ۟ۡۢ;->ۣۤ۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Landroid/view/WindowManager;

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Luk/lgl/modmenu/FloatingModMenuService;->mWindowManager:Landroid/view/WindowManager;

    .line 342
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۣ۟ۧۤ(Ljava/lang/Object;)Landroid/view/WindowManager;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v0

    move-object/from16 v25, v0

    move-object/from16 v26, v3

    move-object/from16 v0, v26

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۣ۟۠ۡ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    move-object/from16 v26, v0

    invoke-static/range {v24 .. v26}, Ladrt/۟ۡۢ۟ۤ;->ۢۥۦۢ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 344
    new-instance v24, Landroid/os/Handler;

    move-object/from16 v37, v24

    move-object/from16 v24, v37

    move-object/from16 v25, v37

    invoke-direct/range {v25 .. v25}, Landroid/os/Handler;-><init>()V

    move-object/from16 v22, v24

    .line 345
    move-object/from16 v24, v22

    new-instance v25, Luk/lgl/modmenu/FloatingModMenuService$100000006;

    move-object/from16 v37, v25

    move-object/from16 v25, v37

    move-object/from16 v26, v37

    move-object/from16 v27, v3

    move-object/from16 v28, v22

    invoke-direct/range {v26 .. v28}, Luk/lgl/modmenu/FloatingModMenuService$100000006;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/os/Handler;)V

    const/16 v26, 0x1f4

    move/from16 v0, v26

    int-to-long v0, v0

    move-wide/from16 v26, v0

    invoke-static/range {v24 .. v27}, Ladrt/ۣۡ۟۟;->ۣۣۦ۟(Ljava/lang/Object;Ljava/lang/Object;J)Z

    move-result v24

    return-void

    .line 198
    :cond_0
    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v70

    const v73, 0x33d

    const v71, 0x237

    const v72, 0x2

    invoke-static/range {v70 .. v73}, Ladrt/ۣۡ۟۟;->ۣۢۦ۠([SIII)Ljava/lang/String;

    move-result-object v70

    move-object/from16 v25, v70

    goto/16 :goto_0

    .line 263
    :cond_1
    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۢۡۨ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    move-object/from16 v25, v0

    goto/16 :goto_1

    .line 317
    :cond_2
    const/16 v24, 0x7d2

    goto/16 :goto_2

    .line 330
    :cond_3
    move-object/from16 v24, v3

    move-object/from16 v0, v24

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۢۦ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v0

    move-object/from16 v24, v0

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    invoke-static {v0}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;

    move-result-object v0

    move-object/from16 v25, v0

    invoke-static/range {v24 .. v25}, Ladrt/ۡ۟ۡۢ;->۟ۥۢۧۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_3
.end method

.method private isNotInGame()Z
    .locals 58

    move-object/from16 v7, p0

    .prologue
    .line 990
    move-object v0, v7

    new-instance v4, Landroid/app/ActivityManager$RunningAppProcessInfo;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    move-object v2, v4

    .line 991
    move-object v4, v2

    invoke-static {v4}, Ladrt/ۡ۟ۡۢ;->ۢۨۡۤ(Ljava/lang/Object;)V

    .line 992
    move-object v4, v2

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->۟۟۠ۤۨ(Ljava/lang/Object;)I

    move-result v4

    const/16 v5, 0x64

    if-ne v4, v5, :cond_0

    const/4 v4, 0x0

    :goto_0
    move v0, v4

    return v0

    :cond_0
    const/4 v4, 0x1

    goto :goto_0
.end method

.method private isViewCollapsed()Z
    .locals 55

    move-object/from16 v4, p0

    .prologue
    .line 976
    move-object v0, v4

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v2

    if-eqz v2, :cond_0

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۤۢۦ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v2

    invoke-static {v2}, Ladrt/ۣۡ۟۟;->ۣ۟ۢ۟۟(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, 0x0

    if-eq v2, v3, :cond_0

    const/4 v2, 0x0

    :goto_0
    move v0, v2

    return v0

    :cond_0
    const/4 v2, 0x1

    goto :goto_0
.end method

.method private onTouchListener()Landroid/view/View$OnTouchListener;
    .locals 57

    move-object/from16 v6, p0

    .prologue
    .line 368
    move-object v0, v6

    new-instance v2, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    move-object v5, v2

    move-object v2, v5

    move-object v3, v5

    move-object v4, v0

    invoke-direct {v3, v4}, Luk/lgl/modmenu/FloatingModMenuService$100000007;-><init>(Luk/lgl/modmenu/FloatingModMenuService;)V

    move-object v0, v2

    return-object v0
.end method

.method public static ۟۟ۡ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->SeekBarColor:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟۟ۨۧۦ(Ljava/lang/Object;ILjava/lang/Object;Z)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    invoke-direct/range {p0 .. p3}, Luk/lgl/modmenu/FloatingModMenuService;->Switch(ILjava/lang/String;Z)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟۠۠ۦۦ(Ljava/lang/Object;I)V
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    invoke-virtual/range {p0 .. p1}, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->setNum(I)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۣ۟۠ۢۤ(Ljava/lang/Object;)Z
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-direct {p0}, Luk/lgl/modmenu/FloatingModMenuService;->isViewCollapsed()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣ۟۠ۨۡ(Ljava/lang/Object;)Landroid/widget/ImageView;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->startimage:Landroid/widget/ImageView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟۠ۦ۟۠(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    check-cast p1, Ljava/lang/String;

    invoke-virtual/range {p0 .. p1}, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->setString(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۟ۡۡ۠۠(Ljava/lang/Object;)Landroid/widget/RelativeLayout;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mRootContainer:Landroid/widget/RelativeLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۥۤۥ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->TEXT_COLOR:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۧۤ۠(Ljava/lang/Object;ILjava/lang/Object;Z)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    invoke-direct/range {p0 .. p3}, Luk/lgl/modmenu/FloatingModMenuService;->CheckBox(ILjava/lang/String;Z)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۢ۟۟(Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-direct {p0}, Luk/lgl/modmenu/FloatingModMenuService;->initFloating()V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۣ۟ۢۧۥ(Ljava/lang/Object;I)I
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-direct/range {p0 .. p1}, Luk/lgl/modmenu/FloatingModMenuService;->dp(I)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->rootFrame:Landroid/widget/FrameLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۣ۟۠ۡ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->params:Landroid/view/WindowManager$LayoutParams;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۢۡۨ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۤ۟ۢ(Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-direct {p0}, Luk/lgl/modmenu/FloatingModMenuService;->Thread()V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۣ۟ۦۤۦ(Ljava/lang/Object;)F
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->MENU_CORNER:F

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۣ۟ۧۤ(Ljava/lang/Object;)Landroid/view/WindowManager;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mWindowManager:Landroid/view/WindowManager;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۤۢۧۥ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Ljava/lang/String;

    invoke-direct/range {p0 .. p1}, Luk/lgl/modmenu/FloatingModMenuService;->RichTextView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۤۥۦ(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Luk/lgl/modmenu/FloatingModMenuService;->Category(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۤۨۧ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-direct/range {p0 .. p2}, Luk/lgl/modmenu/FloatingModMenuService;->ButtonLink(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۡۨۧ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->MENU_HEIGHT:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۣۢۡ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->RadioColor:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۢۨ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->ICON_SIZE:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۥۦ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mExpanded:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۣۧۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mSettings:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦ۠ۧ۟(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mCollapse:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۥۦۤ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->BtnOFF:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۥۨۢ(Ljava/lang/Object;)Z
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-direct {p0}, Luk/lgl/modmenu/FloatingModMenuService;->isNotInGame()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۣۧ۠(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->BtnON:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۡۧۥ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->MENU_WIDTH:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۠ۨۤۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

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

.method public static ۡۡۨۦ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->ToggleOFF:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۡۤۧۢ(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p1}, Luk/lgl/modmenu/FloatingModMenuService;->setHeadingText(Landroid/widget/TextView;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۡۥ۟ۤ(Ljava/lang/Object;ILjava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Luk/lgl/modmenu/FloatingModMenuService;->Button(ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۡۥۣۢ(Ljava/lang/Object;ILjava/lang/Object;II)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    invoke-direct/range {p0 .. p4}, Luk/lgl/modmenu/FloatingModMenuService;->SeekBar(ILjava/lang/String;II)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۡۥۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrollView:Landroid/widget/ScrollView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۢۡ۟ۢ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->CategoryBG:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۢۡۥۨ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->MENU_BG_COLOR:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۡۦۦ(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    check-cast p3, Ljava/lang/String;

    invoke-direct/range {p0 .. p3}, Luk/lgl/modmenu/FloatingModMenuService;->RadioButton(ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۣۣۣۨ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Landroid/widget/LinearLayout;

    check-cast p2, Ljava/lang/String;

    invoke-direct/range {p0 .. p2}, Luk/lgl/modmenu/FloatingModMenuService;->Collapse(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۣۤۢۦ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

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

.method public static ۣۤۨ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->NumberTxtColor:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۨۢ۠(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->MENU_FEATURE_BG_COLOR:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۤ۟(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Ljava/lang/String;

    invoke-direct/range {p0 .. p1}, Luk/lgl/modmenu/FloatingModMenuService;->RichWebView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۤ۟ۨۤ(Ljava/lang/Object;)[Ljava/lang/String;
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-virtual/range {p0 .. p0}, Luk/lgl/modmenu/FloatingModMenuService;->settingsList()[Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۤۢۢ۟(Ljava/lang/Object;ILjava/lang/Object;Z)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    invoke-direct/range {p0 .. p3}, Luk/lgl/modmenu/FloatingModMenuService;->ButtonOnOff(ILjava/lang/String;Z)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۥ۠۠ۥ(Ljava/lang/Object;ILjava/lang/Object;ZI)Landroid/view/View;
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    invoke-direct/range {p0 .. p4}, Luk/lgl/modmenu/FloatingModMenuService;->TextField(ILjava/lang/String;ZI)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۥۡۢ۠(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p2, Ljava/lang/String;

    check-cast p3, Ljava/lang/String;

    invoke-direct/range {p0 .. p3}, Luk/lgl/modmenu/FloatingModMenuService;->Spinner(ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۥۡۢۧ(Ljava/lang/Object;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥۣۤۢ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->BTN_COLOR:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥۣۤۦ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, [Ljava/lang/String;

    check-cast p2, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2}, Luk/lgl/modmenu/FloatingModMenuService;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۥۤۦۡ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->TEXT_COLOR_2:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۥۧۤۢ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-virtual/range {p0 .. p0}, Luk/lgl/modmenu/FloatingModMenuService;->IconWebViewData()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۦۤۦ(Ljava/lang/Object;)F
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->ICON_ALPHA:F

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۦۦۤۡ(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p1}, Luk/lgl/modmenu/FloatingModMenuService;->setTitleText(Landroid/widget/TextView;)V

    :goto_0
    return-void

    :cond_0
    goto :goto_0
.end method

.method public static ۦۨۨۨ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-virtual/range {p0 .. p0}, Luk/lgl/modmenu/FloatingModMenuService;->Icon()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۧۥۤۡ()[S
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Luk/lgl/modmenu/FloatingModMenuService;->short:[S

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۧۦۨ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->CheckBoxColor:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۧۨۡ۠(Ljava/lang/Object;I)I
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-direct {p0, p1}, Luk/lgl/modmenu/FloatingModMenuService;->convertDipToPixels(I)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۨ۟ۤۤ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->ToggleON:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۨۡۧ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->SeekBarProgressColor:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۨۤ۟ۧ(Ljava/lang/Object;)Landroid/view/View$OnTouchListener;
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-direct/range {p0 .. p0}, Luk/lgl/modmenu/FloatingModMenuService;->onTouchListener()Landroid/view/View$OnTouchListener;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method native Icon()Ljava/lang/String;
.end method

.method native IconWebViewData()Ljava/lang/String;
.end method

.method native getFeatureList()[Ljava/lang/String;
.end method

.method native isGameLibLoaded()Z
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 55
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    .prologue
    .line 1051
    move-object v0, v4

    move-object v1, v5

    const/4 v3, 0x0

    check-cast v3, Landroid/os/IBinder;

    move-object v0, v3

    return-object v0
.end method

.method public onCreate()V
    .locals 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v10, p0

    .prologue
    move-object v0, v10

    move-object v4, v0

    invoke-static/range {}, Luk/lgl/modmenu/FloatingModMenuService;->ۧۥۤۡ()[S

    move-result-object v16

    const v19, 0x710

    const v17, 0x239

    const v18, 0x16

    invoke-static/range {v16 .. v19}, Ladrt/ۣ۟ۤۤ۟;->۟۠ۧۥۣ([SIII)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v5, v16

    invoke-static {v4, v5}, Ladrt/ۡ۟ۡۢ;->۟ۤۡۢ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 120
    move-object v4, v0

    invoke-super {v4}, Landroid/app/Service;->onCreate()V

    .line 121
    move-object v4, v0

    sput-object v4, Luk/lgl/modmenu/Preferences;->context:Landroid/content/Context;

    .line 124
    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService;->ۣ۟ۢ۟۟(Ljava/lang/Object;)V

    .line 127
    new-instance v4, Landroid/os/Handler;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    move-object v2, v4

    .line 128
    move-object v4, v2

    new-instance v5, Luk/lgl/modmenu/FloatingModMenuService$100000000;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    move-object v8, v2

    invoke-direct {v6, v7, v8}, Luk/lgl/modmenu/FloatingModMenuService$100000000;-><init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/os/Handler;)V

    invoke-static {v4, v5}, Ladrt/۟ۡۢ۟ۤ;->ۡۦۢۡ(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    return-void
.end method

.method public onDestroy()V
    .locals 55
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v4, p0

    .prologue
    .line 997
    move-object v0, v4

    move-object v2, v0

    invoke-super {v2}, Landroid/app/Service;->onDestroy()V

    .line 998
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 999
    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService;->ۣۣ۟ۧۤ(Ljava/lang/Object;)Landroid/view/WindowManager;

    move-result-object v2

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService;->۟ۢۨ۟ۧ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-static {v2, v3}, Ladrt/۟ۡۢ۟ۤ;->ۥ۟ۧۨ(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 57

    move/from16 v9, p3

    move/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    .prologue
    .line 972
    move-object v0, v6

    move-object v1, v7

    move v2, v8

    move v3, v9

    const/4 v5, 0x2

    move v0, v5

    return v0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            ")V"
        }
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 1005
    move-object v1, v8

    move-object v2, v9

    move-object v6, v1

    move-object v7, v2

    invoke-super {v6, v7}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    .line 1007
    const/16 v6, 0x64

    int-to-long v6, v6

    :try_start_0
    invoke-static {v6, v7}, Ladrt/۟ۡۢ۟ۤ;->ۦۥ۠ۢ(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1011
    :goto_0
    move-object v6, v1

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۢۡ۟ۥ(Ljava/lang/Object;)V

    return-void

    .line 1007
    :catch_0
    move-exception v6

    move-object v4, v6

    .line 1009
    move-object v6, v4

    invoke-static {v6}, Ladrt/ۡ۟ۡۢ;->۟ۧۡۥ(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method native setHeadingText(Landroid/widget/TextView;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation
.end method

.method native setTitleText(Landroid/widget/TextView;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation
.end method

.method native settingsList()[Ljava/lang/String;
.end method

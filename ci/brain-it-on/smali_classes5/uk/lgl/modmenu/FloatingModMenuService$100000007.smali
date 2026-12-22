.class Luk/lgl/modmenu/FloatingModMenuService$100000007;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000007"
.end annotation


# instance fields
.field final collapsedView:Landroid/view/View;

.field final expandedView:Landroid/view/View;

.field private initialTouchX:F

.field private initialTouchY:F

.field private initialX:I

.field private initialY:I

.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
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

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000007;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v3, v0

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۣ۟ۤۢۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v4

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000007;->collapsedView:Landroid/view/View;

    move-object v3, v0

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۥۥ۠ۨ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000007;->expandedView:Landroid/view/View;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000007;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟۠ۥ۠(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialX:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟۠ۤ۟ۤ(Ljava/lang/Object;)Landroid/view/View;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;->expandedView:Landroid/view/View;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۢۡ۟ۡ(Ljava/lang/Object;)Z
    .locals 1

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    invoke-static {p0}, Luk/lgl/modmenu/FloatingModMenuService;->access$1000050(Luk/lgl/modmenu/FloatingModMenuService;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۤ۠ۥۣ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialY:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۤۡۦۤ(Ljava/lang/Object;)F
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialTouchX:F

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣ۟ۤۢۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mCollapsed:Landroid/widget/RelativeLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۥ۠ۨ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mExpanded:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۨۦۡ(Ljava/lang/Object;)Landroid/widget/FrameLayout;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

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

.method public static ۟ۦۦۦ(Ljava/lang/Object;)Landroid/view/WindowManager;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mWindowManager:Landroid/view/WindowManager;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۣۤ۟(Ljava/lang/Object;)Landroid/view/View;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;->collapsedView:Landroid/view/View;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۤۧۧ۠(Ljava/lang/Object;)F
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gtz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialTouchY:F

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۨۡۥۦ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->params:Landroid/view/WindowManager$LayoutParams;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 63

    move-object/from16 v14, p2

    move-object/from16 v13, p1

    move-object/from16 v12, p0

    .prologue
    .line 375
    move-object v0, v12

    move-object v1, v13

    move-object v2, v14

    move-object v8, v2

    invoke-static {v8}, Ladrt/۟ۡۢ۟ۤ;->ۣۣۧۧ(Ljava/lang/Object;)I

    move-result v8

    packed-switch v8, :pswitch_data_0

    .line 411
    const/4 v8, 0x0

    move v0, v8

    :goto_0
    return v0

    .line 377
    :pswitch_0
    move-object v8, v0

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v9

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۨۡۥۦ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v9

    invoke-static {v9}, Ladrt/ۣۡ۟۟;->ۣ۟ۥۦۦ(Ljava/lang/Object;)I

    move-result v9

    iput v9, v8, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialX:I

    .line 378
    move-object v8, v0

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v9

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۨۡۥۦ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v9

    invoke-static {v9}, Ladrt/۟ۡۢ۟ۤ;->۟۟۠ۤ۠(Ljava/lang/Object;)I

    move-result v9

    iput v9, v8, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialY:I

    .line 379
    move-object v8, v0

    move-object v9, v2

    invoke-static {v9}, Ladrt/ۣۡ۟۟;->ۤۥۢۢ(Ljava/lang/Object;)F

    move-result v9

    iput v9, v8, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialTouchX:F

    .line 380
    move-object v8, v0

    move-object v9, v2

    invoke-static {v9}, Ladrt/ۡ۟ۡۢ;->ۣ۟۠ۦۤ(Ljava/lang/Object;)F

    move-result v9

    iput v9, v8, Luk/lgl/modmenu/FloatingModMenuService$100000007;->initialTouchY:F

    .line 381
    const/4 v8, 0x1

    move v0, v8

    goto :goto_0

    .line 383
    :pswitch_1
    move-object v8, v2

    invoke-static {v8}, Ladrt/ۣۡ۟۟;->ۤۥۢۢ(Ljava/lang/Object;)F

    move-result v8

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۤۡۦۤ(Ljava/lang/Object;)F

    move-result v9

    sub-float/2addr v8, v9

    float-to-int v8, v8

    move v4, v8

    .line 384
    move-object v8, v2

    invoke-static {v8}, Ladrt/ۡ۟ۡۢ;->ۣ۟۠ۦۤ(Ljava/lang/Object;)F

    move-result v8

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۤۧۧ۠(Ljava/lang/Object;)F

    move-result v9

    sub-float/2addr v8, v9

    float-to-int v8, v8

    move v5, v8

    .line 385
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۥۥ۠ۨ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۡۨۢ(Ljava/lang/Object;F)V

    .line 386
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۣ۟ۤۢۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v8, v9}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۤ(Ljava/lang/Object;F)V

    .line 389
    move v8, v4

    const/16 v9, 0xa

    if-ge v8, v9, :cond_0

    move v8, v5

    const/16 v9, 0xa

    if-ge v8, v9, :cond_0

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۢۡ۟ۡ(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 394
    move-object v8, v0

    :try_start_0
    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۣۣۤ۟(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v8

    const/16 v9, 0x8

    invoke-static {v8, v9}, Ladrt/ۡ۟ۡۢ;->ۥۡۨۢ(Ljava/lang/Object;I)V

    .line 395
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟۠ۤ۟ۤ(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v8, v9}, Ladrt/ۡ۟ۡۢ;->ۥۡۨۢ(Ljava/lang/Object;I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 400
    :cond_0
    :goto_1
    const/4 v8, 0x1

    move v0, v8

    goto/16 :goto_0

    .line 395
    :catch_0
    move-exception v8

    move-object v6, v8

    goto :goto_1

    .line 402
    :pswitch_2
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۥۥ۠ۨ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v8

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-static {v8, v9}, Ladrt/۟ۡۢ۟ۤ;->۟ۢۡۨۢ(Ljava/lang/Object;F)V

    .line 403
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۣ۟ۤۢۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v8

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-static {v8, v9}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۤ(Ljava/lang/Object;F)V

    .line 405
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۨۡۥۦ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v8

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۣ۟۠ۥ۠(Ljava/lang/Object;)I

    move-result v9

    move-object v10, v2

    invoke-static {v10}, Ladrt/ۣۡ۟۟;->ۤۥۢۢ(Ljava/lang/Object;)F

    move-result v10

    move-object v11, v0

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۤۡۦۤ(Ljava/lang/Object;)F

    move-result v11

    sub-float/2addr v10, v11

    float-to-int v10, v10

    add-int/2addr v9, v10

    iput v9, v8, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 406
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۨۡۥۦ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v8

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۤ۠ۥۣ(Ljava/lang/Object;)I

    move-result v9

    move-object v10, v2

    invoke-static {v10}, Ladrt/ۡ۟ۡۢ;->ۣ۟۠ۦۤ(Ljava/lang/Object;)F

    move-result v10

    move-object v11, v0

    invoke-static/range {v11 .. v11}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۤۧۧ۠(Ljava/lang/Object;)F

    move-result v11

    sub-float/2addr v10, v11

    float-to-int v10, v10

    add-int/2addr v9, v10

    iput v9, v8, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 408
    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۦۦ(Ljava/lang/Object;)Landroid/view/WindowManager;

    move-result-object v8

    move-object v9, v0

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v9

    invoke-static {v9}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۥۨۦۡ(Ljava/lang/Object;)Landroid/widget/FrameLayout;

    move-result-object v9

    move-object v10, v0

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->۟ۦۨۥۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v10

    invoke-static/range {v10 .. v10}, Luk/lgl/modmenu/FloatingModMenuService$100000007;->ۨۡۥۦ(Ljava/lang/Object;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v10

    invoke-static {v8, v9, v10}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣۢۧۢ(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 409
    const/4 v8, 0x1

    move v0, v8

    goto/16 :goto_0

    .line 375
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

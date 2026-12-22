.class Lcom/zyb/modmenu/ModMenu$2;
.super Ljava/lang/Object;
.source "ModMenu.java"
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private startX:I

.field private startY:I

.field private touchX:I

.field private touchY:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
# Drag on MOVE; on ACTION_UP without movement treat as tap and toggle the menu
# (an OnTouchListener returning true consumes the event, so OnClickListener never
# fires — the tap must be handled here).
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_not_down

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->params:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_true

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v1, p0, Lcom/zyb/modmenu/ModMenu$2;->startX:I

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v1, p0, Lcom/zyb/modmenu/ModMenu$2;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/zyb/modmenu/ModMenu$2;->touchX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/zyb/modmenu/ModMenu$2;->touchY:I

    :cond_true
    const/4 v0, 0x1

    return v0

    :cond_not_down
    const/4 v1, 0x2

    if-ne v0, v1, :cond_not_move

    sget-object v0, Lcom/zyb/modmenu/ModMenu;->params:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_true

    sget-object v1, Lcom/zyb/modmenu/ModMenu;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_true

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    iget v3, p0, Lcom/zyb/modmenu/ModMenu$2;->touchX:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/zyb/modmenu/ModMenu$2;->startX:I

    add-int/2addr v2, v3

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    iget v3, p0, Lcom/zyb/modmenu/ModMenu$2;->touchY:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/zyb/modmenu/ModMenu$2;->startY:I

    add-int/2addr v2, v3

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    sget-object v2, Lcom/zyb/modmenu/ModMenu;->root:Landroid/widget/FrameLayout;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    return v0

    :cond_not_move
    const/4 v1, 0x1

    if-ne v0, v1, :cond_true2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    iget v3, p0, Lcom/zyb/modmenu/ModMenu$2;->touchX:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x19

    if-gt v2, v3, :cond_true2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    iget v3, p0, Lcom/zyb/modmenu/ModMenu$2;->touchY:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x19

    if-gt v2, v3, :cond_true2

    invoke-static {}, Lcom/zyb/modmenu/ModMenu;->toggleMenu()V

    :cond_true2
    const/4 v0, 0x1

    return v0
.end method

.class Luk/lgl/modmenu/FloatingModMenuService$100000005;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000005"
.end annotation


# instance fields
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

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000005;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000005;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟ۤۨۢۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟۠ۡ۟ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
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

.method public static ۟ۤۨۢۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000005;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000005;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۨ۟ۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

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

.method public static ۧۢ۠ۡ(Ljava/lang/Object;)F
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->ICON_ALPHA:F

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    .prologue
    .line 309
    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟ۤۨۢۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟ۨ۟ۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Ladrt/ۡ۟ۡۢ;->ۣۦ۠ۥ(Ljava/lang/Object;I)V

    .line 310
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟ۤۨۢۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟ۨ۟ۡ(Ljava/lang/Object;)Landroid/widget/RelativeLayout;

    move-result-object v3

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟ۤۨۢۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v4

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->ۧۢ۠ۡ(Ljava/lang/Object;)F

    move-result v4

    invoke-static {v3, v4}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۤ(Ljava/lang/Object;F)V

    .line 311
    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟ۤۨۢۢ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000005;->۟۠ۡ۟ۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v4, 0x8

    invoke-static {v3, v4}, Ladrt/۟ۡۢ۟ۤ;->ۡۡ۠ۢ(Ljava/lang/Object;I)V

    return-void
.end method

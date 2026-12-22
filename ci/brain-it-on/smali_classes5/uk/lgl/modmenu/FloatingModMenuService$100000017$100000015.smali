.class Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService$100000017;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000015"
.end annotation


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService$100000017;)V
    .locals 56

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;->this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;)Luk/lgl/modmenu/FloatingModMenuService$100000017;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;->۟ۥۧۨۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟ۢ۠۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    invoke-static {p0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->access$0(Luk/lgl/modmenu/FloatingModMenuService$100000017;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۧۨۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;->this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v11, p2

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    .prologue
    .line 782
    move-object v0, v9

    move-object v1, v10

    move v2, v11

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;->۟ۥۧۨۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;->ۣ۟ۢ۠۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v6

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;->۟ۥۧۨۤ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-result-object v7

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000015;->ۣ۟ۢ۠۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v7

    invoke-static {v7}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v7

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۧ۟ۡۢ()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ladrt/ۡ۟ۡۢ;->ۣۤ۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/inputmethod/InputMethodManager;

    move-object v4, v6

    .line 783
    move v6, v2

    if-eqz v6, :cond_0

    .line 784
    move-object v6, v4

    const/4 v7, 0x2

    const/4 v8, 0x1

    invoke-static {v6, v7, v8}, Ladrt/ۡ۟ۡۢ;->ۣ۠ۨۤ(Ljava/lang/Object;II)V

    .line 786
    :goto_0
    return-void

    :cond_0
    move-object v6, v4

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static {v6, v7, v8}, Ladrt/ۡ۟ۡۢ;->ۣ۠ۨۤ(Ljava/lang/Object;II)V

    goto :goto_0
.end method

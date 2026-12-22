.class Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService$100000017;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000014"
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

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;->this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;)Luk/lgl/modmenu/FloatingModMenuService$100000017;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;->۟ۦۤۤۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟ۢ۠ۦۣ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 1

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017;

    invoke-static {p0}, Luk/lgl/modmenu/FloatingModMenuService$100000017;->access$0(Luk/lgl/modmenu/FloatingModMenuService$100000017;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۤۤۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;->this$0:Luk/lgl/modmenu/FloatingModMenuService$100000017;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            ")V"
        }
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 747
    move-object v0, v8

    move-object v1, v9

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;->۟ۦۤۤۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;->۟ۢ۠ۦۣ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;->۟ۦۤۤۡ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService$100000017;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000017$100000014;->۟ۢ۠ۦۣ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v6

    invoke-static {v6}, Ladrt/ۣۡ۟۟;->ۣۣ۟ۡ(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v6

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۧ۟ۡۢ()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/ۡ۟ۡۢ;->ۣۤ۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/inputmethod/InputMethodManager;

    move-object v3, v5

    .line 748
    move-object v5, v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Ladrt/ۡ۟ۡۢ;->ۣ۠ۨۤ(Ljava/lang/Object;II)V

    return-void
.end method

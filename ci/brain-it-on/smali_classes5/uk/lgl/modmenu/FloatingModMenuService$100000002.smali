.class Luk/lgl/modmenu/FloatingModMenuService$100000002;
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
    name = "100000002"
.end annotation


# instance fields
.field settingsOpen:Z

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

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$100000002;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000002;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟۟ۥۢ(Ljava/lang/Object;)Z
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000002;

    iget-boolean v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000002;->settingsOpen:Z

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000002;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000002;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۡۦۤۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->patches:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۤۢۦۤ(Ljava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->mSettings:Landroid/widget/LinearLayout;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۧۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService;->scrollView:Landroid/widget/ScrollView;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    .prologue
    .line 211
    move-object v0, v8

    move-object v1, v9

    move-object v5, v0

    move-object v6, v0

    :try_start_0
    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۟ۥۢ(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x0

    :goto_0
    iput-boolean v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000002;->settingsOpen:Z

    .line 212
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۟ۥۢ(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 213
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣۧۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v5

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->۟ۡۦۤۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/ۣۡ۟۟;->ۣۨ۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 214
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣۧۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v5

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۤۢۦۤ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۤ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 215
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣۧۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Ladrt/ۣۡ۟۟;->ۣ۟ۨۧۥ(Ljava/lang/Object;II)V

    .line 218
    :goto_1
    return-void

    .line 211
    :cond_0
    const/4 v6, 0x1

    goto :goto_0

    .line 217
    :cond_1
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣۧۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v5

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۤۢۦۤ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/ۣۡ۟۟;->ۣۨ۠ۧ(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 218
    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v5

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣۧۦۧ(Ljava/lang/Object;)Landroid/widget/ScrollView;

    move-result-object v5

    move-object v6, v0

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->ۣ۟۠۠ۥ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v6

    invoke-static {v6}, Luk/lgl/modmenu/FloatingModMenuService$100000002;->۟ۡۦۤۢ(Ljava/lang/Object;)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-static {v5, v6}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۤ(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v5

    move-object v3, v5

    goto :goto_1
.end method

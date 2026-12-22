.class Luk/lgl/modmenu/FloatingModMenuService$100000013;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000013"
.end annotation


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$featNum:I

.field private final val$spinner:Landroid/widget/Spinner;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/Spinner;I)V
    .locals 58

    move/from16 v10, p3

    move-object/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move-object v2, v9

    move v3, v10

    move-object v5, v0

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    move-object v5, v0

    move-object v6, v1

    iput-object v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000013;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v5, v0

    move-object v6, v2

    iput-object v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000013;->val$spinner:Landroid/widget/Spinner;

    move-object v5, v0

    move v6, v3

    iput v6, v5, Luk/lgl/modmenu/FloatingModMenuService$100000013;->val$featNum:I

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000013;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000013;->ۧۢۡۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۟۟ۧۡۧ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000013;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000013;->val$featNum:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۧۡ۟ۥ(Ljava/lang/Object;)I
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

.method public static ۧۢۡۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000013;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000013;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۨۦ۠ۡ(Ljava/lang/Object;)Landroid/widget/Spinner;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000013;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000013;->val$spinner:Landroid/widget/Spinner;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-wide/from16 v14, p4

    move/from16 v13, p3

    move-object/from16 v12, p2

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    .prologue
    .line 705
    move-object v0, v10

    move-object v1, v11

    move-object v2, v12

    move v3, v13

    move-wide v4, v14

    move-object v7, v0

    invoke-static {v7}, Luk/lgl/modmenu/FloatingModMenuService$100000013;->ۨۦ۠ۡ(Ljava/lang/Object;)Landroid/widget/Spinner;

    move-result-object v7

    invoke-static {v7}, Ladrt/ۡ۟ۡۢ;->ۣۣ۟ۢۧ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Ladrt/ۣۡ۟۟;->ۣ۟۟ۢۥ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000013;->۟۟ۧۡۧ(Ljava/lang/Object;)I

    move-result v8

    move v9, v3

    invoke-static {v7, v8, v9}, Ladrt/ۣۡ۟۟;->۟۟ۧ۠۟(Ljava/lang/Object;II)V

    .line 706
    move-object v7, v1

    const/4 v8, 0x0

    invoke-static {v7, v8}, Ladrt/ۡ۟ۡۢ;->ۣ۟ۨ۟(Ljava/lang/Object;I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    move-object v8, v0

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000013;->ۧۢۡۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v8

    invoke-static {v8}, Luk/lgl/modmenu/FloatingModMenuService$100000013;->ۧۡ۟ۥ(Ljava/lang/Object;)I

    move-result v8

    invoke-static {v7, v8}, Ladrt/۟ۡۢ۟ۤ;->ۢۧۧۨ(Ljava/lang/Object;I)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 51
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method

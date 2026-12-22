.class Luk/lgl/modmenu/FloatingModMenuService$100000018;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000018"
.end annotation


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private final val$checkBox:Landroid/widget/CheckBox;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;Landroid/widget/CheckBox;Ljava/lang/String;I)V
    .locals 59

    move/from16 v12, p4

    move-object/from16 v11, p3

    move-object/from16 v10, p2

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v2, v10

    move-object v3, v11

    move v4, v12

    move-object v6, v0

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    move-object v7, v1

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000018;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    move-object v6, v0

    move-object v7, v2

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000018;->val$checkBox:Landroid/widget/CheckBox;

    move-object v6, v0

    move-object v7, v3

    iput-object v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000018;->val$featName:Ljava/lang/String;

    move-object v6, v0

    move v7, v4

    iput v7, v6, Luk/lgl/modmenu/FloatingModMenuService$100000018;->val$featNum:I

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$100000018;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$100000018;->۟ۧ۟ۨۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟۟ۤۡ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;->val$featNum:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۥۡ(Ljava/lang/Object;)Landroid/widget/CheckBox;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;->val$checkBox:Landroid/widget/CheckBox;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۦۣۣۨ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ladrt/۟ۡۢ۟ۤ;->ۣۨۤۢ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;->val$featName:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۧ۟ۨۧ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$100000018;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/CompoundButton;",
            "Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    .prologue
    .line 846
    move-object v0, v7

    move-object v1, v8

    move v2, v9

    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000018;->۟ۥۡ(Ljava/lang/Object;)Landroid/widget/CheckBox;

    move-result-object v4

    invoke-static {v4}, Ladrt/۟ۡۢ۟ۤ;->ۧ۟ۨۤ(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 847
    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000018;->۟ۦۣۣۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000018;->ۣ۟۟ۤۡ(Ljava/lang/Object;)I

    move-result v5

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۡ۟ۡۢ;->۟۟ۨۦ۠(Ljava/lang/Object;IZ)V

    .line 849
    :goto_0
    return-void

    :cond_0
    move-object v4, v0

    invoke-static {v4}, Luk/lgl/modmenu/FloatingModMenuService$100000018;->۟ۦۣۣۨ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v5, v0

    invoke-static {v5}, Luk/lgl/modmenu/FloatingModMenuService$100000018;->ۣ۟۟ۤۡ(Ljava/lang/Object;)I

    move-result v5

    move v6, v2

    invoke-static {v4, v5, v6}, Ladrt/ۡ۟ۡۢ;->۟۟ۨۦ۠(Ljava/lang/Object;IZ)V

    goto :goto_0
.end method

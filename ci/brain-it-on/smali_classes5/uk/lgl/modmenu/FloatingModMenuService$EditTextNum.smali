.class Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x22
    name = "EditTextNum"
.end annotation


# instance fields
.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;

.field private val:I


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method public constructor <init>(Luk/lgl/modmenu/FloatingModMenuService;)V
    .locals 56

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    .prologue
    .line 1046
    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->۟ۧۧۥ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟ۦ۠ۡ(Ljava/lang/Object;)I
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    iget v1, p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->val:I

    :goto_0
    return v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۟ۧۧۥ۟(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۡ۟ۡۢ;->۟ۤ۠ۢۡ()I

    move-result v0

    if-gez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public getNum()I
    .locals 54

    move-object/from16 v3, p0

    .prologue
    .line 1045
    move-object v0, v3

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->ۣ۟ۦ۠ۡ(Ljava/lang/Object;)I

    move-result v2

    move v0, v2

    return v0
.end method

.method public setNum(I)V
    .locals 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    move/from16 v6, p1

    move-object/from16 v5, p0

    .prologue
    .line 1041
    move-object v0, v5

    move v1, v6

    move-object v3, v0

    move v4, v1

    iput v4, v3, Luk/lgl/modmenu/FloatingModMenuService$EditTextNum;->val:I

    return-void
.end method

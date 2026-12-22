.class Luk/lgl/modmenu/FloatingModMenuService$EditTextString;
.super Ljava/lang/Object;
.source "FloatingModMenuService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Luk/lgl/modmenu/FloatingModMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x22
    name = "EditTextString"
.end annotation


# instance fields
.field private text:Ljava/lang/String;

.field private final this$0:Luk/lgl/modmenu/FloatingModMenuService;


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
    .line 1034
    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    return-void
.end method

.method static access$0(Luk/lgl/modmenu/FloatingModMenuService$EditTextString;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 55

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    invoke-static {v3}, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->ۣۢۨۨ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method public static ۣ۟ۡۢۡ(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Luk/lgl/modmenu/ۥۥۧ۠;->ۣ۟ۧۦۥ()I

    move-result v0

    if-lez v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->text:Ljava/lang/String;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method

.method public static ۣۢۨۨ(Ljava/lang/Object;)Luk/lgl/modmenu/FloatingModMenuService;
    .locals 2

    invoke-static {}, Ladrt/ۣۡ۟۟;->۟ۦۣۢۧ()I

    move-result v0

    if-ltz v0, :cond_0

    check-cast p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;

    iget-object v1, p0, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->this$0:Luk/lgl/modmenu/FloatingModMenuService;

    :goto_0
    return-object v1

    :cond_0
    const v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .locals 54

    move-object/from16 v3, p0

    .prologue
    .line 1033
    move-object v0, v3

    move-object v2, v0

    invoke-static {v2}, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->ۣ۟ۡۢۡ(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    return-object v0
.end method

.method public setString(Ljava/lang/String;)V
    .locals 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    .prologue
    .line 1029
    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Luk/lgl/modmenu/FloatingModMenuService$EditTextString;->text:Ljava/lang/String;

    return-void
.end method

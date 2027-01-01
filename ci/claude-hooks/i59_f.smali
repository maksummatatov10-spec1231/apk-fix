.class public final Li59/f;
.super Lg67/b;
.source "SourceFile"

# interfaces
.implements Li59/j;


# static fields
.field public static final CK:Li59/f;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Li59/f;

    const v1, 0x49bc25e2    # 1541308.2f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lg67/b;-><init>(ILjava/lang/String;)V

    sput-object v0, Li59/f;->CK:Li59/f;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "BarePath"

    return-object v0
.end method

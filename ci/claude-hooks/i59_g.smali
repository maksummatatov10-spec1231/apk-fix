.class public final Li59/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li59/j;


# instance fields
.field public final CH:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li59/g;->CH:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-eq p0, p1, :cond_1

    instance-of v0, p1, Li59/g;

    if-eqz v0, :cond_0

    check-cast p1, Li59/g;

    iget-object p0, p0, Li59/g;->CH:Ljava/lang/String;

    iget-object v0, p1, Li59/g;->CH:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public final hashCode()I
    .locals 1

    iget-object p0, p0, Li59/g;->CH:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.class public final Lj07/bw;
.super Lg67/c;
.source "SourceFile"

# interfaces
.implements Lj07/c1;


# instance fields
.field public final K7:I

.field public final K8:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lj07/bw;->K7:I

    iput-object p2, p0, Lj07/bw;->K8:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final B40()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lj07/bw;->K7:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lc67/z9;->J(II)Ljava/lang/Integer;

    move-result-object v1

    :cond_0
    iget-object p0, p0, Lj07/bw;->K8:Ljava/lang/String;

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

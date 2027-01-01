.class public final synthetic Lh24/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq29/h;


# instance fields
.field public final synthetic CH:B

.field public final synthetic CJ:Ljava/lang/String;

.field public final synthetic CK:I

.field public final synthetic CL:Lj6/w;

.field public final synthetic CM:J

.field public final synthetic CN:Z

.field public final synthetic CP:I

.field public final synthetic CQ:I

.field public final synthetic CR:Ljava/lang/Object;

.field public final synthetic CS:Ljava/lang/Object;

.field public final synthetic CT:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/String;Lk9/d;JLq29/b;ZLh24/cj;Lj6/w;I)V
    .locals 1

    const/4 v0, 0x0

    iput-byte v0, p0, Lh24/n;->CH:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lh24/n;->CK:I

    iput p2, p0, Lh24/n;->CP:I

    iput-object p3, p0, Lh24/n;->CJ:Ljava/lang/String;

    iput-object p4, p0, Lh24/n;->CR:Ljava/lang/Object;

    iput-wide p5, p0, Lh24/n;->CM:J

    iput-object p7, p0, Lh24/n;->CS:Ljava/lang/Object;

    iput-boolean p8, p0, Lh24/n;->CN:Z

    iput-object p9, p0, Lh24/n;->CT:Ljava/lang/Object;

    iput-object p10, p0, Lh24/n;->CL:Lj6/w;

    iput p11, p0, Lh24/n;->CQ:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILj6/w;JLo5/m;ZILn4/bw;Lkotlin/jvm/functions/Function1;I)V
    .locals 1

    .line 64
    const/4 v0, 0x1

    .line 65
    iput-byte v0, p0, Lh24/n;->CH:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh24/n;->CJ:Ljava/lang/String;

    iput p2, p0, Lh24/n;->CK:I

    iput-object p3, p0, Lh24/n;->CL:Lj6/w;

    iput-wide p4, p0, Lh24/n;->CM:J

    iput-object p6, p0, Lh24/n;->CR:Ljava/lang/Object;

    iput-boolean p7, p0, Lh24/n;->CN:Z

    iput p8, p0, Lh24/n;->CP:I

    iput-object p9, p0, Lh24/n;->CS:Ljava/lang/Object;

    iput-object p10, p0, Lh24/n;->CT:Ljava/lang/Object;

    iput p11, p0, Lh24/n;->CQ:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    move-object v10, p1

    iget-byte v0, p0, Lh24/n;->CH:B

    sget-object p1, Lkotlin/Unit;->B:Lkotlin/Unit;

    iget v3, p0, Lh24/n;->CQ:I

    iget-object v9, p0, Lh24/n;->CT:Ljava/lang/Object;

    iget-object v8, p0, Lh24/n;->CS:Ljava/lang/Object;

    iget-object v5, p0, Lh24/n;->CR:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    check-cast v5, Lo5/m;

    check-cast v8, Ln4/bw;

    check-cast v9, Lkotlin/jvm/functions/Function1;

    check-cast v10, Lh9/n;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    or-int/lit8 v0, v3, 0x1

    invoke-static {v0}, Lh9/k;->C4(I)I

    move-result v11

    iget-object v0, p0, Lh24/n;->CJ:Ljava/lang/String;

    iget v1, p0, Lh24/n;->CK:I

    iget-object v2, p0, Lh24/n;->CL:Lj6/w;

    iget-wide v3, p0, Lh24/n;->CM:J

    iget-boolean v6, p0, Lh24/n;->CN:Z

    iget v7, p0, Lh24/n;->CP:I

    invoke-static/range {v0 .. v11}, Lf63/k;->V(Ljava/lang/String;ILj6/w;JLo5/m;ZILn4/bw;Lkotlin/jvm/functions/Function1;Lh9/n;I)V

    return-object p1

    :pswitch_0
    check-cast v5, Lk9/d;

    check-cast v8, Lq29/b;

    check-cast v9, Lh24/cj;

    check-cast v10, Lh9/n;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    or-int/lit8 v0, v3, 0x1

    invoke-static {v0}, Lh9/k;->C4(I)I

    move-result v13

    iget v2, p0, Lh24/n;->CK:I

    iget v3, p0, Lh24/n;->CP:I

    iget-object v4, p0, Lh24/n;->CJ:Ljava/lang/String;

    iget-wide v6, p0, Lh24/n;->CM:J

    iget-boolean v0, p0, Lh24/n;->CN:Z

    iget-object v11, p0, Lh24/n;->CL:Lj6/w;

    move-object v12, v10

    move-object v10, v9

    move v9, v0

    invoke-static/range {v2 .. v13}, Lf66/l;->H(IILjava/lang/String;Lk9/d;JLq29/b;ZLh24/cj;Lj6/w;Lh9/n;I)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

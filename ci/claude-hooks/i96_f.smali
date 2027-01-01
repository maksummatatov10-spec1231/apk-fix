.class public final Li96/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final B:I

.field public final C:Ljava/lang/Object;

.field public final D:Lkotlin/jvm/functions/Function1;

.field public final F:Lq29/h;

.field public final G:Lkotlin/jvm/functions/Function1;

.field public final H:Lp53/f;

.field public volatile J:Ljava/lang/Object;

.field public volatile K:Z

.field public final synthetic L:Li96/g;


# direct methods
.method public synthetic constructor <init>(Li96/g;ILjava/lang/Object;Lkotlin/jvm/functions/Function1;Lq29/h;)V
    .locals 7

    .line 64
    new-instance v6, Le39/l2;

    const/16 v0, 0x1d

    invoke-direct {v6, v0}, Le39/l2;-><init>(B)V

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 65
    invoke-direct/range {v0 .. v6}, Li96/f;-><init>(Li96/g;ILjava/lang/Object;Lkotlin/jvm/functions/Function1;Lq29/h;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public constructor <init>(Li96/g;ILjava/lang/Object;Lkotlin/jvm/functions/Function1;Lq29/h;Lkotlin/jvm/functions/Function1;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li96/f;->L:Li96/g;

    iput p2, p0, Li96/f;->B:I

    iput-object p3, p0, Li96/f;->C:Ljava/lang/Object;

    iput-object p4, p0, Li96/f;->D:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Li96/f;->F:Lq29/h;

    iput-object p6, p0, Li96/f;->G:Lkotlin/jvm/functions/Function1;

    new-instance v0, Lp53/f;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lp53/f;-><init>(B)V

    iput-object v0, p0, Li96/f;->H:Lp53/f;

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    iget-object p1, p1, Li96/g;->B:Li95/p;

    invoke-interface {p4, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    :cond_0
    iput-object p3, p0, Li96/f;->J:Ljava/lang/Object;

    const/4 v0, 0x0

    if-ne p2, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p0, Li96/f;->K:Z

    return-void
.end method


# virtual methods
.method public final B(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Li96/f;->L:Li96/g;

    iget-object v0, v0, Li96/g;->F:Lh9/cg;

    invoke-virtual {v0}, Lh9/cg;->N()I

    iget-object v0, p0, Li96/f;->L:Li96/g;

    iget-object v0, v0, Li96/g;->C:Lf24/wf;

    invoke-virtual {v0}, Lf24/wf;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Li96/f;->C:Ljava/lang/Object;

    return-object p0

    :cond_0
    iget-boolean v0, p0, Li96/f;->K:Z

    if-nez v0, :cond_2

    iget-object v1, p0, Li96/f;->H:Lp53/f;

    iget-object v2, p0, Li96/f;->L:Li96/g;

    monitor-enter v1

    :try_start_0
    iget-boolean v0, p0, Li96/f;->K:Z

    if-nez v0, :cond_1

    iget-object v3, p0, Li96/f;->D:Lkotlin/jvm/functions/Function1;

    iget-object v0, v2, Li96/g;->D:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li95/p;

    invoke-interface {v3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Li96/f;->J:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, Li96/f;->K:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit v1

    goto :goto_2

    :goto_1
    monitor-exit v1

    throw v0

    :cond_2
    :goto_2
    iget-object v0, p0, Li96/f;->J:Ljava/lang/Object;

    return-object v0
.end method

.method public final C(Ljava/lang/Object;Lq37/h;Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Li96/f;->G:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iget-object v3, p0, Li96/f;->H:Lp53/f;

    monitor-enter v3

    :try_start_0
    iput-object p3, p0, Li96/f;->J:Ljava/lang/Object;

    const/4 v2, 0x1

    iput-boolean v2, p0, Li96/f;->K:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    iget-object v0, p0, Li96/f;->L:Li96/g;

    iget-object v0, v0, Li96/g;->F:Lh9/cg;

    invoke-static {v0, v2}, Ld1/fq;->S(Lh9/cg;I)V

    iget v0, p0, Li96/f;->B:I

    iget-object v1, p0, Li96/f;->L:Li96/g;

    if-ne v0, v2, :cond_0

    iget-object v0, v1, Li96/g;->B:Li95/p;

    goto :goto_0

    :cond_0
    iget-object v0, v1, Li96/g;->D:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li95/p;

    :goto_0
    invoke-virtual {v0}, Li95/p;->B()Li95/n;

    move-result-object v0

    iget-object p0, p0, Li96/f;->F:Lq29/h;

    invoke-interface {p0, v0, p3}, Lq29/h;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Li95/n;->B()V

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0
.end method

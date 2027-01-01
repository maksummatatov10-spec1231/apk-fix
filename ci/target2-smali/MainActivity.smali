.class public Lcom/anthropic/claude/mainactivity/MainActivity;
.super Lcom/anthropic/claude/ui/composeactivity/b;
.source "SourceFile"

# interfaces
.implements Lg32/p;
.implements Ld58/b1;


# static fields
.field public static final synthetic LL:I


# instance fields
.field public final D2:Lz7/c7;

.field public final D3:Lq12/h;

.field public final D4:Lq12/h;

.field public final D5:Lq12/h;

.field public final K7:Lq12/h;

.field public final K8:Lq12/h;

.field public final K9:Lq12/p;

.field public final KB:Lq12/p;

.field public KC:Lk21/l;

.field public final KD:Lq12/h;

.field public final KF:Lq12/h;

.field public final KG:Lq12/h;

.field public final KH:Lq12/h;

.field public final KJ:Lq12/h;

.field public final KK:Lq12/h;

.field public final KL:Lq12/h;

.field public final KM:Lq12/h;

.field public final KN:Lq12/h;

.field public final KP:Lq12/h;

.field public final KQ:Lq12/h;

.field public final KR:Lq12/h;

.field public final KS:Lc36/c;

.field public final KT:Le05/f53;

.field public KV:Z

.field public final KW:Lq12/p;

.field public KX:Ljava/lang/Boolean;

.field public KZ:Li24/bn;

.field public L0:Z

.field public L1:Lh51/fm;

.field public final L2:Le56/c1;

.field public final L3:Lg90/b2;

.field public final L4:Li24/d3;

.field public final L5:Li24/d4;

.field public final L6:Lb68/x;

.field public L7:Z

.field public L8:Ld46/q;

.field public L9:Lh51/g0;

.field public LB:Li24/cx;

.field public LC:Lh97/b;

.field public final LD:Lq12/p;

.field public final LF:Ll28/lh;

.field public LG:Li24/c1;

.field public LH:Lh92/g;

.field public LJ:I

.field public LK:I


# direct methods
.method public constructor <init>()V
    .locals 7

    invoke-direct {p0}, Lcom/anthropic/claude/ui/composeactivity/b;-><init>()V

    new-instance v3, Li05/v;

    const/16 v0, 0x16

    invoke-direct {v3, v0}, Li05/v;-><init>(B)V

    new-instance v4, Lz7/c7;

    const-class v0, Li24/dq;

    invoke-static {v0}, Lq30/b7;->B(Ljava/lang/Class;)Lq30/g;

    move-result-object v0

    new-instance v1, Li24/dg;

    const/4 v6, 0x0

    invoke-direct {v1, p0, v6}, Li24/dg;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    new-instance v2, Li24/dg;

    const/4 v5, 0x1

    invoke-direct {v2, p0, v5}, Li24/dg;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-direct {v4, v0, v1, v3, v2}, Lz7/c7;-><init>(Lq30/g;Lq29/b;Lq29/b;Lq29/b;)V

    iput-object v4, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D2:Lz7/c7;

    new-instance v0, Li24/df;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D3:Lq12/h;

    new-instance v0, Li24/df;

    const/16 v1, 0x9

    invoke-direct {v0, p0, v1}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D4:Lq12/h;

    new-instance v0, Li24/df;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D5:Lq12/h;

    new-instance v0, Li24/df;

    const/16 v1, 0xb

    invoke-direct {v0, p0, v1}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->K7:Lq12/h;

    new-instance v0, Li24/df;

    const/16 v2, 0xc

    invoke-direct {v0, p0, v2}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->K8:Lq12/h;

    new-instance v0, Li24/d5;

    invoke-direct {v0, p0, v1}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-static {v0}, Lq12/j;->H(Lq29/b;)Lq12/p;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->K9:Lq12/p;

    new-instance v0, Li24/d5;

    invoke-direct {v0, p0, v2}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-static {v0}, Lq12/j;->H(Lq29/b;)Lq12/p;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KB:Lq12/p;

    new-instance v0, Li24/df;

    const/16 v3, 0xd

    invoke-direct {v0, p0, v3}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KD:Lq12/h;

    new-instance v0, Li24/df;

    const/16 v1, 0xe

    invoke-direct {v0, p0, v1}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KF:Lq12/h;

    new-instance v0, Li24/df;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KG:Lq12/h;

    new-instance v0, Li24/df;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KH:Lq12/h;

    new-instance v0, Li24/df;

    invoke-direct {v0, p0, v6}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KJ:Lq12/h;

    new-instance v0, Li24/df;

    invoke-direct {v0, p0, v5}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KK:Lq12/h;

    new-instance v0, Li24/df;

    const/4 v4, 0x2

    invoke-direct {v0, p0, v4}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KL:Lq12/h;

    new-instance v0, Li24/df;

    const/4 v2, 0x3

    invoke-direct {v0, p0, v2}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KM:Lq12/h;

    new-instance v0, Li24/df;

    const/4 v2, 0x4

    invoke-direct {v0, p0, v2}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KN:Lq12/h;

    new-instance v0, Li24/df;

    const/4 v2, 0x5

    invoke-direct {v0, p0, v2}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KP:Lq12/h;

    new-instance v0, Li24/df;

    const/4 v2, 0x6

    invoke-direct {v0, p0, v2}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KQ:Lq12/h;

    new-instance v0, Li24/df;

    const/4 v2, 0x7

    invoke-direct {v0, p0, v2}, Li24/df;-><init>(Lg32/p;B)V

    invoke-static {v5, v0}, Lq12/j;->F(ILq29/b;)Lq12/h;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KR:Lq12/h;

    new-instance v0, Lc36/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KS:Lc36/c;

    new-instance v0, Le05/f53;

    invoke-direct {v0}, Le05/f53;-><init>()V

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KT:Le05/f53;

    new-instance v0, Li24/d5;

    invoke-direct {v0, p0, v3}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-static {v0}, Lq12/j;->H(Lq29/b;)Lq12/p;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KW:Lq12/p;

    new-instance v3, Le56/c1;

    new-instance v0, Le87/kx;

    invoke-direct {v0, p0, v1}, Le87/kx;-><init>(Ljava/lang/Object;B)V

    new-instance v1, Li24/d3;

    invoke-direct {v1, p0, v6}, Li24/d3;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    new-instance v2, Li24/d3;

    invoke-direct {v2, p0, v5}, Li24/d3;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-direct {v3, v0, v1, v2}, Le56/c1;-><init>(Lq29/h;Lq29/j;Lq29/j;)V

    iput-object v3, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L2:Le56/c1;

    new-instance v0, Lg90/b2;

    invoke-direct {v0}, Lg90/b2;-><init>()V

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L3:Lg90/b2;

    new-instance v0, Li24/d3;

    invoke-direct {v0, p0, v4}, Li24/d3;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L4:Li24/d3;

    new-instance v0, Li24/d4;

    invoke-direct {v0, p0, v6}, Li24/d4;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L5:Li24/d4;

    new-instance v0, Lb68/x;

    new-instance v1, Li24/d4;

    invoke-direct {v1, p0, v5}, Li24/d4;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lb68/x;->CJ:Ljava/lang/Object;

    iput v5, v0, Lb68/x;->CH:I

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    new-instance v0, Li05/v;

    const/16 v1, 0x17

    invoke-direct {v0, p0, v1}, Li05/v;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-static {v0}, Lq12/j;->H(Lq29/b;)Lq12/p;

    move-result-object v0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LD:Lq12/p;

    new-instance v0, Ll28/lh;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LF:Ll28/lh;

    return-void
.end method

.method public static final BJ(Lcom/anthropic/claude/mainactivity/MainActivity;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    move-result-object v0

    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/anthropic/claude/mainactivity/MainActivity;->BK(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public static BM()Ljava/lang/String;
    .locals 3

    const-class v0, Lg72/bb;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg72/bb;

    const-class v0, Lg83/z;

    invoke-static {v0, v1}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg83/z;

    invoke-virtual {v0}, Lg82/b3;->B()Lg82/b2;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg82/b2;->C:Ljava/lang/Object;

    check-cast v0, Ll02/c;

    if-eqz v0, :cond_0

    iget-object v1, v0, Ll02/c;->B:Ljava/lang/String;

    :cond_0
    invoke-static {v2, v1}, Lg03/bj;->P(Lg72/g;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static BQ(Lk96/m;)Ljava/util/List;
    .locals 4

    invoke-static {p0}, Lj63/bx0;->X(Lk96/m;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    const-class v0, Lg55/bb;

    invoke-static {v0, v2}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg55/bb;

    iget-object v3, v0, Lg55/bb;->C:Lp53/f;

    monitor-enter v3

    :try_start_0
    iget-object v0, v0, Lg55/bb;->G:Ljava/util/LinkedHashMap;

    new-instance v1, Ll02/c8;

    invoke-direct {v1, p0}, Ll02/c8;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_0

    sget-object v2, Lq13/b7;->CH:Lq13/b7;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v3

    goto :goto_2

    :goto_1
    monitor-exit v3

    throw v0

    :cond_1
    :goto_2
    if-nez v2, :cond_2

    sget-object v0, Lq13/b7;->CH:Lq13/b7;

    return-object v0

    :cond_2
    return-object v2
.end method


# virtual methods
.method public final B0()Lg90/m;
    .locals 1

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KG:Lq12/h;

    invoke-interface {p0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg90/m;

    return-object v0
.end method

.method public B1()Ld55/cb;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final B2()Lg61/m;
    .locals 1

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->K8:Lq12/h;

    invoke-interface {p0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg61/m;

    return-object v0
.end method

.method public final B3()Li95/p;
    .locals 1

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LD:Lq12/p;

    invoke-virtual {p0}, Lq12/p;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li95/p;

    return-object v0
.end method

.method public final B4()Li24/dt;
    .locals 1

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D4:Lq12/h;

    invoke-interface {p0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li24/dt;

    return-object v0
.end method

.method public final B5()Lg69/m;
    .locals 1

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KD:Lq12/h;

    invoke-interface {p0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg69/m;

    return-object v0
.end method

.method public final B6()I
    .locals 1

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KW:Lq12/p;

    invoke-virtual {p0}, Lq12/p;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg90/b0;

    iget v0, v0, Lg90/b0;->B:I

    return v0
.end method

.method public final B7(Landroid/content/Intent;Lq29/b;)V
    .locals 10

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KP:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg98/s;

    invoke-virtual {v3}, Lg98/s;->B()V

    if-eqz p1, :cond_9

    invoke-static {p1}, Li24/b;->C(Landroid/content/Intent;)Z

    move-result v0

    const/4 v9, 0x1

    if-ne v0, v9, :cond_9

    invoke-static {p1}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    const-string v6, "com.anthropic.claude.intent.extra.FORWARDED_BY_DEEP_LINK"

    const-class v5, Lcom/anthropic/claude/mainactivity/MainActivity;

    if-eqz v0, :cond_0

    new-instance v7, Lg98/q;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, p0, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v6, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {v7, v0}, Lg98/q;-><init>(Landroid/content/Intent;)V

    goto/16 :goto_0

    :cond_0
    const-string v0, "com.anthropic.claude.intent.extra.LINK_HAND_OFF_ID"

    invoke-static {p1, v0}, Lg44/d;->Q(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance v7, Lg98/q;

    invoke-direct {v7, p1}, Lg98/q;-><init>(Landroid/content/Intent;)V

    goto/16 :goto_0

    :cond_1
    iget-object v1, v3, Lg98/s;->C:Ljava/util/LinkedHashMap;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg98/p;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lg98/p;->B()Landroid/content/Intent;

    move-result-object v3

    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p0, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    new-instance v7, Lg98/q;

    invoke-direct {v7, v3}, Lg98/q;-><init>(Landroid/content/Intent;)V

    goto/16 :goto_0

    :cond_2
    const-string v0, "com.anthropic.claude.intent.extra.LINK_HAND_OFF_KIND"

    invoke-static {p1, v0}, Lg44/d;->Q(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v0, Lg98/w;->CQ:Lq21/c;

    invoke-virtual {v0}, Lq13/g;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v0, v4

    check-cast v0, Lg98/w;

    invoke-virtual {v0}, Lg98/w;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_4
    check-cast v4, Lg98/w;

    const-string v0, "com.anthropic.claude.intent.extra.LINK_HAND_OFF_SCHEME"

    invoke-static {p1, v0}, Lg44/d;->Q(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v0, Lc67/sl;->CN:Lq21/c;

    invoke-virtual {v0}, Lq13/g;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lc67/sl;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_6
    check-cast v3, Lc67/sl;

    if-nez v3, :cond_7

    sget-object v3, Lc67/sl;->CL:Lc67/sl;

    :cond_7
    const-string v0, "com.anthropic.claude.intent.extra.LINK_HAND_OFF_PATH_WORD"

    invoke-static {p1, v0}, Lg44/d;->Q(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v8, 0x0

    if-eqz p1, :cond_8

    sget-object v0, Li24/fh;->B:Ljava/util/List;

    invoke-static {p1}, Li24/fj;->B(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_8
    new-instance v7, Lg98/r;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, p0, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v6, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ld45/gf;

    const/16 v2, 0xd

    invoke-direct {v1, v2, v3, v8}, Ld45/gf;-><init>(ILc67/sl;Ljava/lang/String;)V

    invoke-direct {v7, v0, v1, v4}, Lg98/r;-><init>(Landroid/content/Intent;Ld45/gf;Lg98/w;)V

    goto :goto_0

    :cond_9
    new-instance v7, Lg98/q;

    invoke-direct {v7, p1}, Lg98/q;-><init>(Landroid/content/Intent;)V

    :goto_0
    instance-of v0, v7, Lg98/q;

    iget-object v9, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->K7:Lq12/h;

    if-eqz v0, :cond_12

    check-cast v7, Lg98/q;

    iget-object v3, v7, Lg98/q;->B:Landroid/content/Intent;

    if-eqz v3, :cond_c

    invoke-static {v3}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {v3}, Li24/b;->C(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {v3}, Li24/dx;->B(Landroid/content/Intent;)Z

    move-result v0

    goto :goto_1

    :cond_a
    invoke-static {v3}, Li24/b;->J(Landroid/content/Intent;)Li24/dw;

    move-result-object v1

    const/4 v0, 0x0

    if-eqz v1, :cond_b

    const/4 v0, 0x1

    :cond_b
    :goto_1
    if-eqz v0, :cond_c

    invoke-interface {p2}, Lq29/b;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Li24/f5;

    goto :goto_2

    :cond_c
    sget-object v4, Li24/f5;->CH:Li24/f5;

    :goto_2
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D3:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li24/dm;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v1

    new-instance v2, Lg90/b0;

    invoke-direct {v2, v1}, Lg90/b0;-><init>(I)V

    invoke-virtual {v0, v3, p0, v2, v4}, Li24/dm;->C(Landroid/content/Intent;Landroid/content/Context;Lg90/b0;Li24/f5;)Ld45/gq;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v3, :cond_f

    invoke-static {v3}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_f

    instance-of v0, v4, Ld45/gp;

    if-nez v0, :cond_e

    instance-of v0, v4, Ld45/gg;

    if-nez v0, :cond_e

    instance-of v0, v4, Ld45/gn;

    if-nez v0, :cond_e

    if-eqz v4, :cond_d

    sget-object v0, Ld45/gh;->CK:Ld45/gh;

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    instance-of v0, v4, Ld45/gf;

    if-nez v0, :cond_d

    sget-object v0, Ld45/gj;->CK:Ld45/gj;

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Ld45/gk;->CK:Ld45/gk;

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Ld45/gl;->CK:Ld45/gl;

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Ld45/gm;->CK:Ld45/gm;

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {v4}, Lm70/f;->BF(Ljava/lang/Object;)V

    throw v5

    :cond_d
    invoke-static {v3}, Li24/b;->L(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KS:Lc36/c;

    iget-object v0, v0, Lc36/c;->B:Lq29/b;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Lq29/b;->invoke()Ljava/lang/Object;

    :cond_f
    invoke-interface {v9}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld45/b9;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v1

    new-instance v2, Lg90/b0;

    invoke-direct {v2, v1}, Lg90/b0;-><init>(I)V

    check-cast v0, Ld45/g2;

    invoke-virtual {v0, v3, v4, v2}, Ld45/g2;->B(Landroid/content/Intent;Ld45/gq;Lg90/b0;)V

    if-eqz v3, :cond_11

    invoke-static {v3}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v3, 0x0

    :cond_10
    if-eqz v3, :cond_11

    sget-object v0, Lg44/k;->C:Ljava/util/Map;

    const-string v1, "com.anthropic.claude.intent.extra.PROCESS_STAMP"

    const-wide/16 v6, 0x0

    invoke-static {v3, v1, v6, v7}, Lg44/d;->J(Landroid/content/Intent;Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v3}, Li24/b;->C(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "com.anthropic.claude.intent.extra.PERMISSIONS_NEEDED"

    invoke-static {v3, v0}, Lg44/d;->P(Landroid/content/Intent;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-static {v0}, Lq13/s;->BZ([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lq13/b0;->F2(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p0}, Lz7/c0;->G(Lz7/b4;)Lz7/z;

    move-result-object v1

    new-instance v2, Lf41/d75;

    const/16 v3, 0x1c

    invoke-direct {v2, p0, v0, v3}, Lf41/d75;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    const/4 v0, 0x3

    invoke-static {v1, v5, v5, v2, v0}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    :cond_11
    return-void

    :cond_12
    check-cast v7, Lg98/r;

    invoke-virtual {v7}, Lg98/r;->D()Lg98/w;

    move-result-object v8

    if-eqz v8, :cond_13

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KR:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll37/n;

    invoke-virtual {v8}, Lg98/w;->B()I

    move-result v1

    sget-object v3, Ll37/j;->CJ:Ll37/j;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1a

    invoke-static/range {v0 .. v6}, Lj71/fz;->DJ(Ll37/n;ILjava/util/List;Ll37/j;Ll37/k;ZI)V

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KQ:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg98/n;

    invoke-virtual {v7}, Lg98/r;->B()Ld45/gf;

    move-result-object v1

    invoke-virtual {v1}, Ld45/gf;->B42()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lg98/x;

    invoke-virtual {v0, v8, v1}, Lg98/x;->B(Lg98/w;Ljava/lang/String;)V

    :cond_13
    invoke-interface {v9}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld45/b9;

    invoke-virtual {v7}, Lg98/r;->C()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v7}, Lg98/r;->B()Ld45/gf;

    move-result-object v1

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result p0

    new-instance v2, Lg90/b0;

    invoke-direct {v2, p0}, Lg90/b0;-><init>(I)V

    check-cast v3, Ld45/g2;

    invoke-virtual {v3, v0, v1, v2}, Ld45/g2;->B(Landroid/content/Intent;Ld45/gq;Lg90/b0;)V

    return-void
.end method

.method public B8()Z
    .locals 3

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Li3/b;->BR(Landroid/content/Intent;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B4()Li24/dt;

    move-result-object v0

    check-cast v0, Li24/dv;

    invoke-virtual {v0}, Li24/dv;->B()Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B4()Li24/dt;

    move-result-object v0

    check-cast v0, Li24/dv;

    invoke-virtual {v0}, Li24/dv;->C()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, v2}, Lcom/anthropic/claude/mainactivity/MainActivity;->B9(I)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->BP()V

    return v1

    :cond_1
    const-class v0, Lg72/bb;

    invoke-static {v0, v1}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg72/bb;

    invoke-virtual {v0}, Lg72/bb;->Q()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B9(I)Z

    move-result v0

    return v0

    :cond_2
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    iput v2, v0, Lb68/x;->CH:I

    :cond_3
    return v1
.end method

.method public final B9(I)Z
    .locals 7

    sget-object v4, Lg75/z;->CJ:Lg75/z;

    const-string v5, "A New window start couldn\'t be handed to another window, so a second one opened"

    const/16 v2, 0x8

    const/4 v3, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KH:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg90/b8;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v0

    new-instance v1, Lg90/b0;

    invoke-direct {v1, v0}, Lg90/b0;-><init>(I)V

    invoke-static {v1}, Lq13/t;->B0(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v6, v0}, Lg90/b8;->B(Ljava/util/Set;)Lg90/c;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lg90/c;->C(Lg90/c;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_1

    :goto_0
    sget-object v1, Lg75/b1;->B:Lg75/b1;

    invoke-static {v0, v5, v4, v2}, Lg75/b1;->K(Ljava/lang/Throwable;Ljava/lang/String;Lg75/z;I)V

    goto :goto_2

    :goto_1
    invoke-static {v0}, Lj73/q;->BR(Ljava/lang/NullPointerException;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    goto :goto_2

    :cond_0
    sget-object v1, Lg75/b1;->B:Lg75/b1;

    invoke-static {v0, v5, v4, v2}, Lg75/b1;->K(Ljava/lang/Throwable;Ljava/lang/String;Lg75/z;I)V

    :cond_1
    :goto_2
    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->Z()Lc65/x;

    move-result-object v0

    new-instance v1, Lc67/bj;

    invoke-static {p0}, Li3/b;->C3(Lcom/anthropic/claude/mainactivity/MainActivity;)I

    move-result p0

    const/16 v2, 0x11

    invoke-direct {v1, p0, p1, v2}, Lc67/bj;-><init>(IIB)V

    invoke-static {v0, v1}, Lc65/l;->J(Lc65/x;Lc67/q;)V

    :cond_2
    return v3
.end method

.method public final BB(Ljava/lang/NullPointerException;)Z
    .locals 8

    invoke-static {p1}, Lj73/q;->BR(Ljava/lang/NullPointerException;)Z

    move-result v5

    if-nez v5, :cond_3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v7, v6

    const/4 v4, 0x0

    :goto_0
    const/4 v3, 0x0

    if-ge v4, v7, :cond_0

    aget-object v3, v6, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.os.Parcel"

    invoke-static {v0, v1}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string v1, "android.app.IActivityTaskManager$Stub$Proxy"

    invoke-static {v0, v1}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "startActivity"

    invoke-static {v0, v1}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    const/4 v0, 0x0

    return v0

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->cancelPendingInputEvents()V

    :cond_4
    if-eqz v5, :cond_5

    const-string v0, "activity_start_npe_ignored"

    goto :goto_1

    :cond_5
    const-string v0, "activity_start_npe_ignored_without_system_stack_trace"

    :goto_1
    invoke-static {v0}, Lq13/t;->R(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    if-eqz v5, :cond_6

    const-string v2, "Ignored a NullPointerException from Android\'s ActivityMetricsLogger as the app starts another screen"

    goto :goto_2

    :cond_6
    const-string v2, "Ignored a NullPointerException without the system\'s stack trace as the app starts another screen in a multi-window mode"

    :goto_2
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v3, "multi_window"

    invoke-static {v3, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lg75/z;->CJ:Lg75/z;

    move-object v3, p1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xa8

    invoke-static/range {v0 .. v7}, Lf69/d4;->BS(Ljava/util/List;Lg75/z;Ljava/lang/String;Ljava/lang/Throwable;ZLjava/util/Map;Ljava/lang/Throwable;I)V

    const/4 v0, 0x1

    return v0
.end method

.method public final BC(Landroid/content/Intent;Z)V
    .locals 7

    invoke-static {p1}, Lg03/bl;->H7(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p1}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_5

    const-class v0, Lg37/v;

    const/4 v4, 0x0

    invoke-static {v0, v4}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg37/v;

    sget-object v1, Lk12/ch;->C:Lk12/ch;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lk12/ch;->M()Lg37/j;

    move-result-object v1

    invoke-static {v0, v1}, Lg37/q;->L(Lg37/s;Lg37/p;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KN:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk18/k;

    check-cast v0, Lk18/b;

    invoke-virtual {v0, p0, p2}, Lk18/b;->C(Landroid/app/Activity;Z)Li35/h6;

    move-result-object v2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_1

    :try_start_0
    invoke-virtual {v2}, Li35/h6;->B7()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v3, Lq12/l;

    invoke-direct {v3, v0}, Lq12/l;-><init>(Ljava/lang/Throwable;)V

    :goto_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    instance-of v1, v3, Lq12/l;

    if-eqz v1, :cond_0

    move-object v3, v0

    :cond_0
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_1
    const-string v0, "com.anthropic.claude.intent.extra.FORWARDED_BY_DEEP_LINK"

    invoke-static {p1, v0, v4}, Lg44/d;->D(Landroid/content/Intent;Ljava/lang/String;Z)Z

    move-result v0

    iget-object v1, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KN:Lq12/h;

    invoke-interface {v1}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk18/k;

    xor-int/lit8 v5, v0, 0x1

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    :cond_2
    const-string v0, "com.anthropic.claude.mainactivity.AppOnlyCheckedShare"

    invoke-static {v1, v0}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    sget-object v0, Lg32/q;->C:Lg32/m;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lg32/m;->J()Lg32/b2;

    move-result-object v0

    const-class v1, Lk18/l;

    invoke-virtual {v0, v1, v4}, Lg32/b2;->J(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    const-string v4, "mainactivity_share_refused"

    move-object v0, p1

    move-object v1, p0

    invoke-static/range {v0 .. v6}, Lj75/k;->BD(Landroid/content/Intent;Lb6/t;Li35/h6;Lk18/k;Ljava/lang/String;ZZ)V

    return-void

    :cond_3
    invoke-static {}, Lp45/k;->D()V

    return-void

    :cond_4
    new-instance v0, Lcom/anthropic/claude/core/di/DiException;

    const-string v1, "No global Di: call startDi { } first"

    invoke-direct {v0, v1, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_5
    return-void
.end method

.method public final BD(Lk96/m;)Z
    .locals 2

    invoke-static {p1}, Lcom/anthropic/claude/mainactivity/MainActivity;->BQ(Lk96/m;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg90/b0;

    iget v0, v0, Lg90/b0;->B:I

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v1

    invoke-virtual {v1, v0}, Lg90/m;->R(I)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public final BF()V
    .locals 3

    new-instance v0, Lg75/l;

    const-string v1, "this window showed a screen before its session loaded"

    invoke-direct {v0, v1}, Lg75/l;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    invoke-virtual {v1, v0}, Lb68/x;->Q(Lg75/l;)V

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D2:Lz7/c7;

    invoke-virtual {p0}, Lz7/c7;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li24/dq;

    iget-object v0, v0, Li24/dq;->C:Lh9/ck;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lh9/ck;->setValue(Ljava/lang/Object;)V

    sget-object v2, Lj50/l;->M:Lj50/l;

    iget-object v0, v2, Lj50/l;->G:Ljava/lang/Long;

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, v2, Lj50/l;->G:Ljava/lang/Long;

    invoke-virtual {v2}, Lj50/l;->C()Ld55/nk;

    move-result-object v0

    iput-object v0, v2, Lj50/l;->K:Ld55/nk;

    :cond_0
    const-class v0, Ld55/bv7;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld55/bv7;

    invoke-interface {v0}, Ld55/bv7;->start()V

    sget-object v0, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x40

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->prepareToDraw()V

    return-void
.end method

.method public final BG()V
    .locals 11

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L8:Ld46/q;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v0, Lg61/m;->W:Lg61/r;

    const/4 v10, 0x1

    if-eqz v3, :cond_2

    iget-object v0, v3, Lg61/r;->B:Landroid/view/Window;

    if-eq v0, v1, :cond_1

    const/4 v3, 0x0

    :cond_1
    if-eqz v3, :cond_2

    iput-boolean v10, v3, Lg61/r;->G:Z

    invoke-virtual {v3}, Lg61/r;->B()V

    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v9, 0x0

    if-lt v0, v1, :cond_12

    iget-object v3, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    if-eqz v3, :cond_12

    new-instance v4, Li24/bn;

    const/4 v0, 0x6

    invoke-direct {v4, p0, v0}, Li24/bn;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    new-instance v6, Li24/d5;

    const/4 v0, 0x7

    invoke-direct {v6, p0, v0}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iget-object v0, v3, Li24/cx;->X:Lh97/g;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lh97/g;->K()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v0}, Lh97/g;->H()Z

    move-result v0

    if-nez v0, :cond_12

    :cond_3
    iget-object v0, v3, Li24/cx;->B:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, v0}, Li24/cx;->S(Landroid/view/WindowInsets;)Ljava/lang/String;

    move-result-object v5

    iget-boolean v0, v3, Li24/cx;->R:Z

    if-eqz v0, :cond_f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    const-wide/16 v0, 0xa

    add-long/2addr v7, v0

    const-string v0, "app.launchPicture/wait"

    invoke-static {v0}, Lg61/b8;->J(Ljava/lang/String;)V

    :goto_0
    :try_start_0
    invoke-static {v4, v6, v3, v5}, Li24/cx;->X(Li24/bn;Li24/d5;Li24/cx;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    cmp-long v0, v0, v7

    if-gez v0, :cond_4

    const-wide/16 v0, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    :cond_4
    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-static {v4, v6, v3, v5}, Li24/cx;->X(Li24/bn;Li24/d5;Li24/cx;Ljava/lang/String;)Z

    move-result v8

    iget-object v6, v3, Li24/cx;->V:Li24/f4;

    const/4 v7, 0x0

    if-eqz v6, :cond_8

    if-nez v8, :cond_6

    invoke-virtual {v4}, Li24/bn;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll02/dk;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object v1, v0, Ll02/dk;->B:Ljava/lang/String;

    :cond_5
    iget-object v0, v3, Li24/cx;->D:Lg69/q;

    iget-object v0, v0, Lg69/q;->CJ:Ljava/lang/String;

    if-eqz v1, :cond_6

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v6}, Li24/f4;->C()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v3}, Li24/cx;->L()Z

    move-result v0

    if-nez v0, :cond_7

    :cond_6
    const/4 v6, 0x0

    :cond_7
    if-eqz v6, :cond_8

    invoke-virtual {v6}, Li24/f4;->D()Landroid/graphics/Picture;

    move-result-object v7

    :cond_8
    if-eqz v7, :cond_9

    const-string v0, "in_page"

    goto :goto_1

    :cond_9
    iget-boolean v0, v3, Li24/cx;->T:Z

    if-eqz v0, :cond_a

    const-string v0, "stopped"

    goto :goto_1

    :cond_a
    if-eqz v8, :cond_b

    const-string v0, "late"

    goto :goto_1

    :cond_b
    const-string v0, "missed"

    :goto_1
    const-string v1, "launch_picture"

    invoke-static {v1, v0}, Lg02/l;->CD(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    if-nez v7, :cond_e

    iget-boolean v0, v3, Li24/cx;->T:Z

    if-nez v0, :cond_c

    if-eqz v8, :cond_d

    :cond_c
    const/4 v1, 0x0

    :cond_d
    invoke-virtual {v3}, Li24/cx;->B()V

    goto :goto_2

    :cond_e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v3, Li24/cx;->L:Ljava/util/ArrayList;

    const-string v0, "app.launchPicture/show"

    invoke-static {v0}, Lg61/b8;->J(Ljava/lang/String;)V

    :try_start_1
    invoke-virtual {v3}, Li24/cx;->D()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3}, Li24/cx;->D()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-virtual {v3}, Li24/cx;->D()Landroid/view/ViewGroup;

    move-result-object v0

    new-instance v2, Landroid/graphics/drawable/PictureDrawable;

    invoke-direct {v2, v7}, Landroid/graphics/drawable/PictureDrawable;-><init>(Landroid/graphics/Picture;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v3, Li24/cx;->B:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Li12/gq;->B3(Landroid/view/Window;)Z

    move-result v2

    invoke-static {v0}, Lp5/b;->N(Landroid/view/Window;)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    new-instance v7, Li24/cp;

    invoke-direct {v7, v3, v2, v6}, Li24/cp;-><init>(Li24/cx;ZLandroid/view/View;)V

    invoke-virtual {v0, v7}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    const/4 v0, 0x4

    invoke-virtual {v3, v0}, Li24/cx;->M(I)V

    :goto_2
    if-nez v1, :cond_f

    goto :goto_3

    :catchall_0
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_f
    iget-object v0, v3, Li24/cx;->P:Landroid/view/WindowInsets;

    if-eqz v0, :cond_10

    invoke-virtual {v3, v0}, Li24/cx;->S(Landroid/view/WindowInsets;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v10

    if-ne v0, v10, :cond_10

    new-instance v0, Li24/cn;

    const/4 v1, 0x2

    invoke-direct {v0, v3, v1}, Li24/cn;-><init>(Li24/cx;B)V

    invoke-static {v0}, Li24/cx;->Q(Lq29/b;)V

    goto :goto_3

    :cond_10
    invoke-virtual {v4}, Li24/bn;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll02/dk;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    iget-object v1, v0, Ll02/dk;->B:Ljava/lang/String;

    :cond_11
    iget-object v0, v3, Li24/cx;->D:Lg69/q;

    iget-object v0, v0, Lg69/q;->CJ:Ljava/lang/String;

    if-eqz v1, :cond_12

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {v3}, Li24/cx;->T()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, v3, Li24/cx;->B:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v4}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Li24/cv;

    invoke-direct {v2, v3, v0, v4, v5}, Li24/cv;-><init>(Li24/cx;Landroid/os/Handler;Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_12
    :goto_3
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->BH()Ljava/lang/String;

    iput-object v9, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L9:Lh51/g0;

    return-void
.end method

.method public final BH()Ljava/lang/String;
    .locals 10

    iget-object v3, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L8:Ld46/q;

    const/4 v9, 0x0

    if-eqz v3, :cond_10

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L9:Lh51/g0;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lh51/g0;->invoke()Ljava/lang/Object;

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v0

    invoke-virtual {v0}, Lg32/m;->J()Lg32/b2;

    move-result-object v0

    const-class v1, Ld55/xg;

    invoke-virtual {v0, v1, v9}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld55/xg;

    invoke-virtual {v0}, Ld55/xg;->B()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iput-object v9, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L9:Lh51/g0;

    goto/16 :goto_4

    :cond_0
    const-class v0, Lg72/bb;

    invoke-static {v0, v9}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg72/bb;

    invoke-virtual {v0}, Lg72/bb;->M()Lg72/k;

    move-result-object v0

    sget-object v1, Lg72/k;->CK:Lg72/k;

    if-eq v0, v1, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_2

    invoke-static {}, Lk63/bg;->BH()Ljava/util/ArrayList;

    move-result-object v5

    sget-object v0, Lk63/bv;->B:Lq56/f;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v6, :cond_2

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v4, v4, 0x1

    check-cast v0, Lk63/bw;

    sget-object v1, Lk63/bv;->C:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq50/bc_;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lk63/bv;->G(Lq50/bc_;)Ljava/util/Map;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_f

    goto :goto_0

    :cond_2
    const-class v0, Li71/j;

    invoke-static {v0, v9}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Li71/j;

    const-class v0, Li71/dd;

    invoke-static {v0, v9}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Li71/dd;

    iget-object v4, v3, Ld46/q;->B:Ld46/bf;

    if-eqz v4, :cond_f

    iget-object v0, v3, Ld46/q;->D:Ld46/ck;

    invoke-virtual {v0}, Ld46/ck;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v4, 0x0

    :cond_3
    if-eqz v4, :cond_f

    iget-object v7, v4, Ld46/bf;->K9:Ld49/bg;

    iget-object v5, v4, Ld46/bf;->LB:Ld46/bk;

    if-eqz v5, :cond_8

    iget v0, v5, Ld46/bk;->C:I

    iget-object v1, v7, Ld49/bg;->F:Lh9/cg;

    invoke-virtual {v1}, Lh9/cg;->N()I

    move-result v1

    if-ne v0, v1, :cond_4

    iget-object v0, v4, Ld46/bf;->K8:Lg49/p;

    invoke-interface {v0}, Lg49/p;->G()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    const/4 v5, 0x0

    :cond_5
    if-eqz v5, :cond_8

    iget-object v0, v5, Ld46/bk;->B:Ljava/lang/String;

    iget-object v1, v7, Ld49/bg;->D:Lj4/b1;

    new-instance v2, Ll02/dk;

    invoke-direct {v2, v0}, Ll02/dk;-><init>(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->B:Lkotlin/Unit;

    invoke-virtual {v1, v2, v0}, Lj4/b1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v9, v7, Ld49/bg;->H:Z

    iget-object v1, v4, Ld46/bf;->L9:Lq50/z;

    if-eqz v1, :cond_6

    invoke-virtual {v1, v0}, Lq50/cl;->BX(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_7

    :cond_6
    const/4 v0, 0x7

    invoke-static {v4, v9, v0}, Ld46/bf;->RD(Ld46/bf;ZI)V

    :cond_7
    iget-object v5, v5, Ld46/bk;->B:Ljava/lang/String;

    goto :goto_1

    :cond_8
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_f

    invoke-virtual {v3}, Ld46/q;->B()V

    new-instance v7, Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$Bootstrapped;

    sget-object v0, Lc64/p;->CR:Lc64/p;

    invoke-direct {v7, v5, v0}, Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$Bootstrapped;-><init>(Ljava/lang/String;Lc64/p;)V

    iput-object v7, v3, Ld46/q;->F:Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$Bootstrapped;

    new-instance v4, Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$NeedsBootstrap;

    invoke-direct {v4, v5, v0}, Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$NeedsBootstrap;-><init>(Ljava/lang/String;Lc64/p;)V

    iget-boolean v0, v3, Ld46/q;->C:Z

    if-nez v0, :cond_9

    invoke-static {v8, v4}, Li71/bk;->P(Li71/dd;Lg48/k;)V

    :cond_9
    if-eqz v0, :cond_a

    const/4 v4, 0x0

    :cond_a
    const/4 v0, 0x0

    if-eqz v4, :cond_b

    invoke-static {v4}, Li71/bk;->S(Lg48/k;)Li71/c;

    move-result-object v0

    :cond_b
    invoke-static {v7}, Li71/bk;->S(Lg48/k;)Li71/c;

    move-result-object v1

    filled-new-array {v0, v1}, [Li71/c;

    move-result-object v0

    invoke-static {v0}, Lq13/s;->BZ([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    iput-object v4, v6, Li71/j;->CR:Ljava/util/List;

    move-object v5, v4

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v0, 0x0

    :goto_2
    if-ge v0, v8, :cond_c

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Li71/c;

    invoke-virtual {v6, v3, v1}, Li71/j;->H(Ljava/lang/Object;Li71/c;)V

    goto :goto_2

    :cond_c
    iget-object v0, v6, Li71/j;->CQ:Lq53/ch;

    iget-object v0, v0, Lq53/ch;->CH:Lq53/d0;

    invoke-interface {v0}, Lq53/d0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v4}, Lq13/b0;->CD(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Lq13/b7;->CH:Lq13/b7;

    iput-object v0, v6, Li71/j;->CR:Ljava/util/List;

    :cond_d
    iget-object v0, v7, Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$Bootstrapped;->C:Lc64/p;

    invoke-static {v0}, Lp5/j;->BX(Lc64/p;)V

    iput-object v9, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L9:Lh51/g0;

    sget-object v0, Lg75/b1;->B:Lg75/b1;

    iget-boolean v0, v3, Ld46/q;->C:Z

    if-eqz v0, :cond_e

    const-string v0, "on_create_reopened"

    goto :goto_3

    :cond_e
    const-string v0, "on_create_opened"

    :goto_3
    const-string v1, "session_load_start"

    invoke-static {v0, v1}, Lg75/b1;->B(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v0

    invoke-virtual {v0}, Lg32/m;->J()Lg32/b2;

    move-result-object v0

    const-class v1, Li71/cg;

    invoke-virtual {v0, v1, v9}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Li71/cg;

    iget-object v0, v4, Li71/cg;->B:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    iget-object v0, v4, Li71/cg;->C:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    iget-object v0, v4, Li71/cg;->D:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    iget-object v0, v4, Li71/cg;->F:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    iget-object v0, v4, Li71/cg;->G:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->BF()V

    :cond_f
    :goto_4
    iget-object v0, v3, Ld46/q;->F:Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$Bootstrapped;

    if-eqz v0, :cond_10

    iget-object v0, v0, Lcom/anthropic/claude/app/main/loggedin/BootstrapScreen$Bootstrapped;->B:Ljava/lang/String;

    return-object v0

    :cond_10
    return-object v9
.end method

.method public final BK(Ljava/lang/String;Z)V
    .locals 5

    const-class v0, Lg28/c;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg28/c;

    const-class v0, Lg28/l;

    invoke-static {v0, v2}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg28/l;

    invoke-interface {v0}, Lg28/l;->C()Lq50/b2;

    move-result-object v0

    new-instance v1, Lg61/bb;

    invoke-direct {v1, p0, p1, p2, v2}, Lg61/bb;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Ljava/lang/String;ZLq18/f;)V

    const/4 v4, 0x2

    invoke-static {v3, v0, v2, v1, v4}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    return-void
.end method

.method public final BL(Lk96/m;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->Z()Lc65/x;

    move-result-object v0

    new-instance v1, Lc67/nv;

    const/4 v2, 0x5

    const/16 v3, 0x1d

    invoke-direct {v1, v2, v3}, Lc67/nv;-><init>(IB)V

    invoke-static {v0, v1}, Lc65/l;->J(Lc65/x;Lc67/q;)V

    invoke-static {p1}, Lcom/anthropic/claude/mainactivity/MainActivity;->BQ(Lk96/m;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lg90/b0;

    iget v0, v0, Lg90/b0;->B:I

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v1

    invoke-virtual {v1, v0}, Lg90/m;->R(I)Z

    move-result v0

    if-nez v0, :cond_0

    :cond_1
    check-cast v3, Lg90/b0;

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    iget v3, v3, Lg90/b0;->B:I

    invoke-static {p0}, Lz7/c0;->G(Lz7/b4;)Lz7/z;

    move-result-object v4

    const-class v0, Lg28/l;

    invoke-static {v0, v5}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg28/l;

    invoke-interface {v0}, Lg28/l;->C()Lq50/b2;

    move-result-object v0

    new-instance v1, Li24/db;

    invoke-direct {v1, p0, v3, v5}, Li24/db;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;IB)V

    const/4 v2, 0x2

    invoke-static {v4, v0, v5, v1, v2}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    return-void

    :cond_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.anthropic.claude.intent.extra.SOURCE"

    const-string v2, "NewWindow"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Le05/h3;->BB(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    const-string v4, "com.anthropic.claude.intent.extra.ORGANIZATION_ID"

    const-string v5, "com.anthropic.claude.intent.extra.ACCOUNT_ID"

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    check-cast p1, Lk96/l;

    iget-object v6, p1, Lk96/l;->CJ:Ljava/lang/String;

    iget-object v0, p1, Lk96/l;->CH:Lk96/cj;

    sget-object v1, Lk96/cj;->CH:Lk96/cj;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x0

    :cond_3
    const-string v0, "com.anthropic.claude.intent.extra.COWORK_SESSION"

    invoke-virtual {v3, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "com.anthropic.claude.intent.extra.SESSION_ID"

    invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, v5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, v4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_4
    check-cast p1, Lk96/j;

    iget-object v0, p1, Lk96/j;->CH:Ljava/lang/String;

    const-string v1, "com.anthropic.claude.intent.extra.CHAT_ID"

    invoke-virtual {v3, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v3, v5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v3, v4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_5
    :goto_0
    invoke-static {p0, v3}, Li3/b;->C2(Lb6/t;Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Lj73/q;->C3(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void

    :cond_6
    invoke-static {p1}, Lm70/f;->BF(Ljava/lang/Object;)V

    throw v5
.end method

.method public final BN(Landroid/content/Intent;ILandroid/os/Bundle;)V
    .locals 2

    :try_start_0
    invoke-super {p0, p1, p2, p3}, Lcom/anthropic/claude/ui/composeactivity/b;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {p0, v0}, Lcom/anthropic/claude/mainactivity/MainActivity;->BB(Ljava/lang/NullPointerException;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    throw v0
.end method

.method public final BP()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KH:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg90/b8;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v0

    new-instance v1, Lg90/b0;

    invoke-direct {v1, v0}, Lg90/b0;-><init>(I)V

    invoke-static {v1}, Lq13/t;->B0(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v3, v0}, Lg90/b8;->B(Ljava/util/Set;)Lg90/c;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->Z()Lc65/x;

    move-result-object v0

    new-instance v1, Lc67/nv;

    invoke-static {p0}, Li3/b;->C3(Lcom/anthropic/claude/mainactivity/MainActivity;)I

    move-result p0

    const/16 v2, 0x1d

    invoke-direct {v1, p0, v2}, Lc67/nv;-><init>(IB)V

    invoke-static {v0, v1}, Lc65/l;->J(Lc65/x;Lc67/q;)V

    :cond_0
    return-void

    :catch_0
    move-exception v0

    sget-object v1, Lg75/b1;->B:Lg75/b1;

    sget-object v1, Lg75/z;->CJ:Lg75/z;

    const-string v2, "Couldn\'t list the app\'s windows to count a New window start"

    const/16 v3, 0x8

    invoke-static {v0, v2, v1, v3}, Lg75/b1;->K(Ljava/lang/Throwable;Ljava/lang/String;Lg75/z;I)V

    return-void
.end method

.method public final J()V
    .locals 0

    return-void
.end method

.method public final N(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v0

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lg90/m;->H(IZ)V

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KF:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li88/m;

    invoke-virtual {v0, p0}, Li88/m;->H(Lcom/anthropic/claude/ui/composeactivity/b;)V

    :cond_0
    return-void
.end method

.method public final S()V
    .locals 5

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Lk3/k;->B8(J)I

    move-result v0

    invoke-static {v1, v2}, Lk3/k;->B8(J)I

    move-result v1

    new-instance v2, Lb6/br;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lb6/br;-><init>(B)V

    new-instance v3, Lb6/bs;

    invoke-direct {v3, v0, v1, v4, v2}, Lb6/bs;-><init>(IIILkotlin/jvm/functions/Function1;)V

    const/4 v0, 0x1

    invoke-static {p0, v4, v3, v0}, Lb6/b0;->C(Lb6/t;Lb6/bs;Lb6/bs;I)V

    return-void
.end method

.method public final W(Lh9/n;I)V
    .locals 7

    check-cast p1, Lh9/bg;

    const v0, -0x53f9adb2

    invoke-virtual {p1, v0}, Lh9/bg;->CH(I)Lh9/n;

    and-int/lit8 v0, p2, 0x6

    move v1, p2

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lh9/bg;->N(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    :cond_0
    or-int/2addr v1, p2

    :cond_1
    and-int/lit8 v0, v1, 0x3

    const/4 v2, 0x0

    const/4 v6, 0x2

    if-eq v0, v6, :cond_2

    const/4 v2, 0x1

    :cond_2
    and-int/lit8 v0, v1, 0x1

    invoke-virtual {p1, v0, v2}, Lh9/bg;->C1(IZ)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v0

    invoke-virtual {v0}, Lg90/m;->P()Ljava/util/Set;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v5

    instance-of v0, v4, Ljava/util/Collection;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    move-object v0, v4

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_3
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg90/b0;

    iget v1, v0, Lg90/b0;->B:I

    iget-object v1, v5, Lg90/m;->S:Lh9/ck;

    invoke-virtual {v1}, Lh9/ck;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    add-int/lit8 v3, v3, 0x1

    if-gez v3, :cond_4

    invoke-static {}, Lq13/t;->B1()V

    throw v2

    :cond_5
    if-ge v3, v6, :cond_6

    invoke-virtual {p1}, Lh9/bg;->B5()Lh9/cv;

    move-result-object v3

    if-eqz v3, :cond_a

    new-instance v0, Li24/d8;

    invoke-direct {v0, p0, p2, v2}, Li24/d8;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;IB)V

    :goto_0
    iput-object v0, v3, Lh9/cv;->F:Lq29/h;

    return-void

    :cond_6
    invoke-virtual {p1, p0}, Lh9/bg;->N(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1}, Lh9/bg;->BV()Ljava/lang/Object;

    move-result-object v3

    if-nez v0, :cond_7

    sget-object v0, Lh9/m;->B:Lh9/bt;

    if-ne v3, v0, :cond_8

    :cond_7
    new-instance v3, Li24/d9;

    invoke-direct {v3, p0, v2}, Li24/d9;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-virtual {p1, v3}, Lh9/bg;->CR(Ljava/lang/Object;)V

    :cond_8
    check-cast v3, Lq29/h;

    sget-object v0, Lkotlin/Unit;->B:Lkotlin/Unit;

    invoke-static {p1, v0, v3}, Lh9/k;->L(Lh9/n;Ljava/lang/Object;Lq29/h;)V

    goto :goto_1

    :cond_9
    invoke-virtual {p1}, Lh9/bg;->C4()V

    :goto_1
    invoke-virtual {p1}, Lh9/bg;->B5()Lh9/cv;

    move-result-object v3

    if-eqz v3, :cond_a

    new-instance v0, Li24/d8;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p2, v1}, Li24/d8;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;IB)V

    goto :goto_0

    :cond_a
    return-void
.end method

.method public final X()Z
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v1, 0x258

    if-ge v0, v1, :cond_0

    invoke-static {p0}, Lg02/l;->BX(Lcom/anthropic/claude/mainactivity/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final Z()Lc65/x;
    .locals 1

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->D5:Lq12/h;

    invoke-interface {p0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc65/x;

    return-object v0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    const/4 v2, 0x1

    if-lt v3, v0, :cond_0

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Li24/cx;->R:Z

    if-eqz v1, :cond_0

    iget-object v0, v0, Li24/cx;->L:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eq v0, v2, :cond_1

    :cond_0
    const/16 v0, 0x1f

    if-lt v3, v0, :cond_2

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LG:Li24/c1;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Li24/c1;->K:Z

    if-eqz v1, :cond_2

    iget-object v0, v0, Li24/c1;->G:Ljava/util/ArrayList;

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return v2

    :cond_2
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KZ:Li24/bn;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Li24/bn;->invoke()Ljava/lang/Object;

    :cond_3
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KZ:Li24/bn;

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KB:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk57/j;

    invoke-virtual {v1, p1}, Lk57/j;->C(Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/anthropic/claude/ui/composeactivity/b;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk57/j;

    invoke-virtual {v0}, Lk57/j;->B()V

    return p0
.end method

.method public final onApplyThemeResource(Landroid/content/res/Resources$Theme;IZ)V
    .locals 2

    iput p2, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LJ:I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    iput v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LK:I

    invoke-super {p0, p1, p2, p3}, Landroid/view/ContextThemeWrapper;->onApplyThemeResource(Landroid/content/res/Resources$Theme;IZ)V

    const v0, 0x7f140186

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Lcom/anthropic/claude/ui/composeactivity/b;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LH:Lh92/g;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->BG()V

    :cond_0
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    invoke-super {p0, p1}, Lb6/t;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KZ:Li24/bn;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Li24/bn;->invoke()Ljava/lang/Object;

    :cond_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KZ:Li24/bn;

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, p1, 0x30

    iget v1, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LK:I

    if-ne v0, v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LJ:I

    invoke-virtual {p0, v0, v1, v2}, Lcom/anthropic/claude/mainactivity/MainActivity;->onApplyThemeResource(Landroid/content/res/Resources$Theme;IZ)V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const v1, 0x1010054

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {v0, v2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 38

    move-object/from16 v1, p0

    const-class v7, Li71/j;

    const-class v8, Lg28/l;

    const-class v6, Ld55/xg;

    const-string v9, "stopped"

    const-string v10, "android.intent.category.LAUNCHER"

    const-class v11, Lg72/bb;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lg44/d;->C(Landroid/content/Intent;)V

    invoke-static {v1}, Lg44/d;->Z(Lb6/t;)V

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    const/4 v13, 0x0

    if-nez v0, :cond_1

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Li24/b;->G(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Li3/b;->BR(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v14, v13

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v14, 0x1

    :goto_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/16 v15, 0xb

    const/4 v3, 0x5

    const/4 v4, 0x0

    if-lt v0, v2, :cond_7

    sget-object v2, Li24/d0;->K:Li24/d0;

    if-eqz v2, :cond_6

    iget-object v5, v2, Li24/d0;->J:Lh97/g;

    sput-object v4, Li24/d0;->K:Li24/d0;

    invoke-virtual {v5}, Lh97/g;->K()Z

    move-result v16

    if-eqz v16, :cond_2

    const-string v12, "launch_picture_ahead"

    invoke-static {v12, v9}, Lg02/l;->CD(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v2, v2, Li24/d0;->F:Lh51/fm;

    if-eqz v2, :cond_5

    invoke-virtual {v5}, Lh97/g;->J()Z

    move-result v12

    if-eqz v12, :cond_3

    if-nez p1, :cond_3

    if-eqz v14, :cond_3

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->X()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-virtual {v1}, Landroid/app/Activity;->isTaskRoot()Z

    move-result v12

    if-eqz v12, :cond_3

    goto :goto_2

    :cond_3
    move-object v2, v4

    :goto_2
    if-nez v2, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v2, v1}, Lh51/fm;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li24/cx;

    goto :goto_4

    :cond_5
    :goto_3
    invoke-static {v1}, Lb6/b6;->P(Lcom/anthropic/claude/mainactivity/MainActivity;)Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v12, Ld36/f5;

    invoke-direct {v12, v3}, Ld36/f5;-><init>(B)V

    invoke-virtual {v5, v1, v4, v12}, Lh97/g;->M(Landroid/app/Activity;Li24/ck;Lq29/b;)V

    new-instance v12, Lb6/q;

    invoke-direct {v12, v5, v15}, Lb6/q;-><init>(Ljava/lang/Object;B)V

    invoke-interface {v2, v12}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_6
    move-object v2, v4

    :goto_4
    iput-object v2, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    invoke-static {}, Ld58/d;->B()V

    :cond_7
    sget-object v2, Lg32/q;->C:Lg32/m;

    if-nez v2, :cond_9

    invoke-virtual {v1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Li24/b;->K(Landroid/app/Application;)V

    invoke-super {v1, v4}, Lcom/anthropic/claude/ui/composeactivity/b;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {v1}, Landroid/app/Activity;->finishAndRemoveTask()V

    :cond_8
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void

    :cond_9
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v5, "samsung"

    invoke-static {v2, v5}, Lq39/b5;->C7(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    const/4 v12, 0x1

    goto :goto_5

    :cond_a
    move v12, v13

    :goto_5
    const/16 v2, 0x22

    if-lt v0, v2, :cond_e

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    move-result-object v0

    const-string v5, "launch_logo_next_launch"

    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    invoke-interface {v0, v5, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_e

    if-eqz v12, :cond_e

    if-nez p1, :cond_e

    if-eqz v14, :cond_e

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lg44/d;->V(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {}, Lb6/b4;->M()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {v1}, Landroid/app/Activity;->getReferrer()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_b
    move-object v0, v4

    :goto_6
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    move-result-object v0

    const-string v5, "signed_in_stacked_splash_next_launch"

    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    invoke-interface {v0, v5, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {v11, v4}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg72/bb;

    invoke-static {v0}, Lg03/bj;->C6(Lg72/g;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-static {v1}, Lg02/l;->BX(Lcom/anthropic/claude/mainactivity/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_e

    :try_start_0
    new-instance v0, Lh97/b;

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v5

    invoke-virtual {v5}, Lg32/m;->J()Lg32/b2;

    move-result-object v5

    const-class v2, Ld60/h;

    invoke-virtual {v5, v2, v4}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld60/h;

    iget-object v2, v2, Ld60/h;->B:Ld60/p;

    invoke-virtual {v2}, Ld60/p;->D()Z

    move-result v2

    const v5, 0x7f08021f

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v18, Lk63/d2;->B:Lk63/d2;

    invoke-static {}, Lk63/d2;->B()Z

    move-result v18

    if-eqz v18, :cond_c

    const v18, 0x7f14016e

    goto :goto_7

    :cond_c
    const v18, 0x7f14016a

    :goto_7
    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lg32/m;->J()Lg32/b2;

    move-result-object v3

    const-class v15, Lg78/c;

    invoke-virtual {v3, v15, v4}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg78/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v15, v5

    move-object v5, v3

    move-object v3, v15

    move-object v15, v4

    move/from16 v4, v18

    :try_start_1
    invoke-direct/range {v0 .. v5}, Lh97/b;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;ZLjava/lang/Integer;ILg78/c;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v4, v0

    goto :goto_9

    :catchall_0
    move-exception v0

    goto :goto_8

    :catchall_1
    move-exception v0

    move-object v15, v4

    :goto_8
    new-instance v2, Lq12/l;

    invoke-direct {v2, v0}, Lq12/l;-><init>(Ljava/lang/Throwable;)V

    move-object v4, v2

    :goto_9
    instance-of v0, v4, Lq12/l;

    if-eqz v0, :cond_d

    move-object v4, v15

    :cond_d
    check-cast v4, Lh97/b;

    iput-object v4, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LC:Lh97/b;

    goto :goto_a

    :cond_e
    move-object v15, v4

    :goto_a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_11

    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    if-nez v0, :cond_11

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    move-result-object v0

    const-string v3, "launch_picture_in_page_next_launch"

    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    invoke-interface {v0, v3, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_11

    if-nez p1, :cond_11

    if-eqz v14, :cond_11

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->X()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {v1}, Landroid/app/Activity;->isTaskRoot()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {v11, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg72/bb;

    invoke-static {v1, v0}, Li24/d1;->P(Landroid/content/ContextWrapper;Lg72/bb;)Lg69/q;

    move-result-object v0

    if-eqz v0, :cond_10

    :try_start_2
    new-instance v3, Li24/cx;

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v4

    invoke-virtual {v4}, Lg32/m;->J()Lg32/b2;

    move-result-object v4

    invoke-virtual {v4, v11, v15}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg72/bb;

    invoke-direct {v3, v1, v4, v0, v15}, Li24/cx;-><init>(Landroid/app/Activity;Lg72/bb;Lg69/q;Li24/d0;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_b
    move-object v4, v3

    goto :goto_c

    :catchall_2
    move-exception v0

    new-instance v3, Lq12/l;

    invoke-direct {v3, v0}, Lq12/l;-><init>(Ljava/lang/Throwable;)V

    goto :goto_b

    :goto_c
    instance-of v0, v4, Lq12/l;

    if-eqz v0, :cond_f

    move-object v4, v15

    :cond_f
    check-cast v4, Li24/cx;

    goto :goto_d

    :cond_10
    move-object v4, v15

    :goto_d
    iput-object v4, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    :cond_11
    if-nez p1, :cond_12

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B8()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-super {v1, v15}, Lcom/anthropic/claude/ui/composeactivity/b;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroid/app/Activity;->finishAndRemoveTask()V

    return-void

    :cond_12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v0, v3, :cond_13

    iget-object v4, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KK:Lq12/h;

    invoke-interface {v4}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg90/w;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v5

    invoke-interface {v4, v5}, Lg90/w;->B(I)Ljava/lang/Boolean;

    move-result-object v4

    iput-object v4, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KX:Ljava/lang/Boolean;

    :cond_13
    iget-object v4, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KX:Ljava/lang/Boolean;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    move-result-object v4

    const-string v5, "listed_own_task_on_build"

    iget-object v4, v4, Li95/p;->B:Landroid/content/SharedPreferences;

    invoke-interface {v4, v5, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-static {v4, v5}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    sget-object v5, Lg75/b1;->B:Lg75/b1;

    sget-object v22, Lg75/z;->CH:Lg75/z;

    const-string v23, "MainActivity: Android doesn\'t list this window\'s task among Claude\'s tasks"

    const-string v5, "closes_window"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-instance v3, Lg75/b2;

    invoke-direct {v3, v5, v2}, Lg75/b2;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "task_root"

    invoke-virtual {v1}, Landroid/app/Activity;->isTaskRoot()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-instance v13, Lg75/b2;

    invoke-direct {v13, v2, v5}, Lg75/b2;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "launcher_category"

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v10}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-instance v15, Lg75/b2;

    invoke-direct {v15, v2, v5}, Lg75/b2;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    filled-new-array {v3, v13, v15}, [Lg75/b2;

    move-result-object v24

    const-string v2, "main_window_outside_claudes_tasks"

    invoke-static {v2}, Lq13/t;->R(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v25

    const/16 v26, 0x0

    const/16 v27, 0x30

    invoke-static/range {v22 .. v27}, Lg75/b1;->N(Lg75/z;Ljava/lang/String;[Lg75/b2;Ljava/util/List;Ljava/lang/Throwable;I)V

    if-eqz v4, :cond_14

    const/4 v15, 0x0

    invoke-super {v1, v15}, Lcom/anthropic/claude/ui/composeactivity/b;->onCreate(Landroid/os/Bundle;)V

    invoke-static {v1}, Lf64/d;->B5(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x1000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v0}, Lj73/q;->C3(Landroid/app/Activity;Landroid/content/Intent;)V

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    return-void

    :cond_14
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-static {v2}, Li24/b;->G(Landroid/content/Intent;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-class v2, Ld55/md;

    const/4 v15, 0x0

    invoke-static {v2, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld55/md;

    iget-object v2, v2, Ld55/md;->CH:Lc07/b4;

    invoke-virtual {v2}, Lc07/b4;->BF()V

    goto :goto_e

    :cond_15
    const/4 v15, 0x0

    :goto_e
    const/4 v13, 0x2

    const/16 v2, 0x21

    if-lt v0, v2, :cond_16

    const-class v3, Ld55/c1;

    invoke-static {v3, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld55/c1;

    invoke-static {v1}, Lz7/c0;->G(Lz7/b4;)Lz7/z;

    move-result-object v4

    iget-object v3, v3, Ld55/c1;->B:Lq50/b2;

    new-instance v5, Lc66/g;

    const/16 v2, 0xb

    invoke-direct {v5, v1, v15, v2}, Lc66/g;-><init>(Ljava/lang/Object;Lq18/f;B)V

    const/4 v2, 0x0

    invoke-static {v4, v3, v2, v5, v13}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    :cond_16
    sget-object v2, Lk63/d2;->B:Lk63/d2;

    invoke-static {}, Lk63/d2;->B()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x7f140171

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_17
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_18

    new-instance v2, Lq4/h;

    invoke-direct {v2, v1}, Lq4/h;-><init>(Lb6/t;)V

    :goto_f
    move-object v15, v2

    goto :goto_10

    :cond_18
    new-instance v2, Lf00/bw;

    invoke-direct {v2, v1}, Lf00/bw;-><init>(Lb6/t;)V

    goto :goto_f

    :goto_10
    invoke-virtual {v15}, Lf00/bw;->C()V

    invoke-super/range {p0 .. p1}, Lcom/anthropic/claude/ui/composeactivity/b;->onCreate(Landroid/os/Bundle;)V

    const-class v2, Ld55/b6;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld55/b6;

    iget-object v2, v2, Ld55/b6;->B:Lc07/b4;

    invoke-virtual {v2}, Lc07/b4;->BF()V

    if-eqz p1, :cond_19

    const/4 v2, 0x1

    goto :goto_11

    :cond_19
    const/4 v2, 0x0

    :goto_11
    sget-wide v3, Lj50/t;->C:J

    const-wide/16 v23, -0x1

    cmp-long v3, v3, v23

    if-eqz v3, :cond_1a

    goto :goto_12

    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sput-wide v3, Lj50/t;->C:J

    sput-boolean v2, Lj50/t;->D:Z

    :goto_12
    const/4 v2, 0x3

    const/16 v3, 0x1f

    if-ge v0, v3, :cond_1c

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Lg98/s;->D:Lq12/p;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "com.anthropic.claude.intent.extra.LINK_HAND_OFF_ID"

    invoke-static {v0, v3}, Lg44/d;->R(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "com.anthropic.claude.intent.extra.START_CHAT_MODE"

    invoke-static {v0, v3}, Lg44/d;->R(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Li24/b;->C(Landroid/content/Intent;)Z

    move-result v3

    if-eqz v3, :cond_1b

    const-string v3, "com.anthropic.claude.intent.extra.OPENS_CHAT"

    invoke-static {v0, v3}, Lg44/d;->R(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_13

    :cond_1b
    invoke-virtual {v1}, Lb6/t;->getOnBackPressedDispatcher()Lb6/bn;

    move-result-object v0

    new-instance v3, Li24/d4;

    invoke-direct {v3, v1, v2}, Li24/d4;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    const/4 v4, 0x0

    invoke-static {v0, v4, v3, v2}, Lr30/c;->B0(Lb6/bn;Lz7/b4;Lkotlin/jvm/functions/Function1;I)V

    :cond_1c
    :goto_13
    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KL:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk12/b9;

    iget v0, v0, Lk12/b9;->T:I

    invoke-static {}, Lcom/anthropic/claude/mainactivity/MainActivity;->BM()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1d

    const-class v3, Lg49/m;

    const/4 v5, 0x0

    invoke-static {v3, v5}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg49/m;

    check-cast v3, Li10/b3;

    invoke-virtual {v3, v4}, Li10/b3;->D(Ljava/lang/String;)Li10/b2;

    move-result-object v3

    iget-boolean v3, v3, Li10/b2;->C:Z

    if-nez v3, :cond_1e

    invoke-static {v11, v5}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg72/bb;

    invoke-virtual {v3, v4}, Lg72/bb;->H(Ljava/lang/String;)Lg72/b;

    move-result-object v3

    if-eqz v3, :cond_1d

    goto :goto_14

    :cond_1d
    move v5, v12

    move/from16 v19, v14

    goto :goto_16

    :cond_1e
    :goto_14
    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KL:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk12/b9;

    iget-object v3, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KM:Lq12/h;

    invoke-interface {v3}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk12/cl;

    iget-object v3, v3, Lk12/cl;->B:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "chooser_shares_forget_mark"

    iget-object v0, v0, Lk12/b9;->B:Lg89/b;

    invoke-virtual {v0}, Lg89/b;->B()Lq42/d;

    move-result-object v0

    move/from16 v19, v14

    iget-wide v13, v0, Lq42/d;->CH:J

    move v5, v12

    move-wide/from16 v24, v13

    iget-wide v12, v0, Lq42/d;->CJ:J

    xor-long v12, v24, v12

    invoke-interface {v3, v4, v12, v13}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1f
    :goto_15
    move/from16 v27, v5

    goto/16 :goto_26

    :goto_16
    iget-object v3, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KL:Lq12/h;

    invoke-interface {v3}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk12/b9;

    invoke-virtual/range {p0 .. p1}, Lcom/anthropic/claude/ui/composeactivity/b;->R(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v12

    iget-object v13, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KM:Lq12/h;

    invoke-interface {v13}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lk12/cl;

    if-eqz v12, :cond_1f

    const-string v14, "com.anthropic.claude.sharing.inbound.CHOOSER_SHARES"

    invoke-virtual {v12, v14}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v12

    if-nez v12, :cond_20

    :goto_17
    goto :goto_15

    :cond_20
    const-string v14, "account"

    invoke-virtual {v12, v14}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v4, :cond_21

    const/4 v4, 0x0

    :cond_21
    invoke-static {v14, v4}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    goto :goto_17

    :cond_22
    const-string v4, "mark"

    move-object/from16 v24, v3

    const-wide/16 v2, 0x0

    invoke-virtual {v12, v4, v2, v3}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v25

    iget-object v4, v13, Lk12/cl;->B:Landroid/content/SharedPreferences;

    const-string v13, "chooser_shares_forget_mark"

    invoke-interface {v4, v13, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v2, v25, v2

    if-eqz v2, :cond_23

    goto :goto_17

    :cond_23
    const-string v2, "shares"

    invoke-virtual {v12, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_3a

    const-string v3, "count"

    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Lq36/v;->X(II)Lq36/n;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Lq36/l;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_18
    move-object v12, v3

    check-cast v12, Lq36/m;

    iget-boolean v13, v12, Lq36/m;->CK:Z

    if-eqz v13, :cond_39

    invoke-virtual {v12}, Lq36/m;->nextInt()I

    move-result v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v12

    if-nez v12, :cond_25

    move-object/from16 v30, v2

    move-object/from16 v29, v3

    move/from16 v27, v5

    :cond_24
    const/4 v5, 0x0

    goto/16 :goto_22

    :cond_25
    const-string v13, "mime_type"

    const-string v14, "address"

    sget-object v26, Lk12/bw;->CJ:Lq21/c;

    invoke-virtual/range {v26 .. v26}, Lq13/g;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_19
    move-object/from16 v27, v26

    check-cast v27, Ll03/d;

    invoke-virtual/range {v27 .. v27}, Ll03/d;->hasNext()Z

    move-result v29

    if-eqz v29, :cond_27

    invoke-virtual/range {v27 .. v27}, Ll03/d;->next()Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v29, v27

    check-cast v29, Lk12/bw;

    move-object/from16 v30, v2

    invoke-virtual/range {v29 .. v29}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v29, v3

    const-string v3, "kind"

    invoke-virtual {v12, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_1a

    :cond_26
    move-object/from16 v3, v29

    move-object/from16 v2, v30

    goto :goto_19

    :cond_27
    move-object/from16 v30, v2

    move-object/from16 v29, v3

    const/16 v27, 0x0

    :goto_1a
    check-cast v27, Lk12/bw;

    if-nez v27, :cond_28

    :goto_1b
    move/from16 v27, v5

    const/4 v2, 0x0

    goto/16 :goto_20

    :cond_28
    invoke-virtual/range {v27 .. v27}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eqz v2, :cond_32

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2c

    new-instance v2, Lk12/m;

    invoke-virtual {v12, v14}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_29

    goto :goto_1b

    :cond_29
    const-string v14, "name"

    invoke-virtual {v12, v14}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_2a

    goto :goto_1b

    :cond_2a
    invoke-virtual {v12, v13}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_2b

    goto :goto_1b

    :cond_2b
    invoke-direct {v2, v3, v14, v13}, Lk12/m;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1c
    move/from16 v27, v5

    goto/16 :goto_20

    :cond_2c
    invoke-virtual {v12, v14}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2d

    goto :goto_1b

    :cond_2d
    const-string v3, "intent_mime_type"

    invoke-virtual {v12, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2e

    goto :goto_1b

    :cond_2e
    invoke-virtual {v12, v13}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_2f

    goto :goto_1b

    :cond_2f
    const-string v14, "unlisted_type"

    invoke-virtual {v12, v14}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_31

    sget-object v14, Lk12/n;->KJ:Ljava/util/List;

    invoke-static {v2}, Lf66/l;->CK(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v14

    invoke-virtual {v14}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_30

    const-string v14, ""

    :cond_30
    invoke-static {v2, v3, v13, v14}, Lk12/j;->C(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lk12/n;

    move-result-object v2

    goto :goto_1c

    :cond_31
    sget-object v14, Lk12/n;->KJ:Ljava/util/List;

    const-string v14, "sender_granted"

    invoke-virtual {v12, v14}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v34

    const-string v14, "waits_for_send"

    invoke-virtual {v12, v14}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v35

    const/16 v36, 0x20

    move-object/from16 v31, v2

    move-object/from16 v32, v3

    move-object/from16 v33, v13

    invoke-static/range {v31 .. v36}, Lk12/j;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZI)Lk12/n;

    move-result-object v2

    goto :goto_1c

    :cond_32
    const-string v2, "text"

    invoke-virtual {v12, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_33

    goto/16 :goto_1b

    :cond_33
    const-string v3, "source"

    invoke-virtual {v12, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_36

    sget-object v13, Lc67/dz;->D1:Lq21/c;

    invoke-virtual {v13}, Lq13/g;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1d
    move-object v14, v13

    check-cast v14, Ll03/d;

    invoke-virtual {v14}, Ll03/d;->hasNext()Z

    move-result v26

    if-eqz v26, :cond_35

    invoke-virtual {v14}, Ll03/d;->next()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v26, v14

    check-cast v26, Lc67/dz;

    move/from16 v27, v5

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_34

    goto :goto_1e

    :cond_34
    move/from16 v5, v27

    goto :goto_1d

    :cond_35
    move/from16 v27, v5

    const/4 v14, 0x0

    :goto_1e
    move-object v3, v14

    check-cast v3, Lc67/dz;

    goto :goto_1f

    :cond_36
    move/from16 v27, v5

    const/4 v3, 0x0

    :goto_1f
    const-string v5, "with_files"

    invoke-virtual {v12, v5}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    const/16 v13, 0x8

    const/4 v14, 0x0

    invoke-static {v2, v3, v5, v14, v13}, Lk12/j;->D(Ljava/lang/String;Lc67/dz;ZLk12/bb;I)Lk12/bc_;

    move-result-object v2

    :goto_20
    if-eqz v2, :cond_24

    const-string v3, "key"

    invoke-virtual {v12, v3}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    const-string v3, "behind"

    invoke-virtual {v12, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_37

    goto :goto_21

    :cond_37
    const/4 v3, 0x0

    :goto_21
    new-instance v5, Lk12/b3;

    invoke-direct {v5, v13, v14, v2, v3}, Lk12/b3;-><init>(JLk12/x;Ljava/lang/String;)V

    :goto_22
    if-eqz v5, :cond_38

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_38
    move/from16 v5, v27

    move-object/from16 v3, v29

    move-object/from16 v2, v30

    goto/16 :goto_18

    :cond_39
    move/from16 v27, v5

    new-instance v2, Lk12/b4;

    invoke-direct {v2, v4}, Lk12/b4;-><init>(Ljava/util/ArrayList;)V

    goto :goto_23

    :cond_3a
    move/from16 v27, v5

    const-string v2, "keys"

    invoke-virtual {v12, v2}, Landroid/os/BaseBundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v2

    if-eqz v2, :cond_3e

    new-instance v3, Lk12/b5;

    invoke-static {v2}, Lq13/s;->DJ([J)Ljava/util/List;

    move-result-object v2

    invoke-direct {v3, v2}, Lk12/b5;-><init>(Ljava/util/List;)V

    move-object v2, v3

    :goto_23
    nop

    instance-of v3, v2, Lk12/b4;

    if-eqz v3, :cond_3c

    move-object v3, v2

    check-cast v3, Lk12/b4;

    invoke-virtual {v3}, Lk12/b4;->B()Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lq13/b1;->B4(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v12, 0x0

    :goto_24
    if-ge v12, v5, :cond_3b

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Lk12/b3;

    invoke-virtual {v13}, Lk12/b3;->B42()Lk12/x;

    move-result-object v13

    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :cond_3b
    move-object/from16 v12, v24

    invoke-virtual {v12, v4}, Lk12/b9;->B9(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_3d

    const/4 v3, 0x1

    goto :goto_25

    :cond_3c
    move-object/from16 v12, v24

    :cond_3d
    const/4 v3, 0x0

    :goto_25
    iget-object v4, v12, Lk12/b9;->D:Lp53/f;

    monitor-enter v4

    :try_start_3
    invoke-virtual {v12, v2, v0, v3}, Lk12/b9;->BJ(Lk12/b6;IZ)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    monitor-exit v4

    goto :goto_26

    :catchall_3
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_3e
    :goto_26
    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v0

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v2

    invoke-virtual {v2}, Lg90/m;->N()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Lg90/b0;

    invoke-direct {v3, v0}, Lg90/b0;-><init>(I)V

    invoke-static {v3}, Lq13/t;->B0(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-static {v2, v3}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v2

    invoke-virtual {v2}, Lg90/m;->P()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Lg90/b0;

    invoke-direct {v3, v0}, Lg90/b0;-><init>(I)V

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    const/4 v2, 0x1

    goto :goto_27

    :cond_3f
    const/4 v2, 0x0

    :goto_27
    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B1()Ld55/cb;

    move-result-object v3

    if-nez v3, :cond_43

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v3

    invoke-virtual {v3}, Lg90/m;->N()Ljava/util/Set;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v4

    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_40

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_40

    goto :goto_28

    :cond_40
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_41
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_42

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg90/b0;

    iget v5, v5, Lg90/b0;->B:I

    invoke-virtual {v4, v5}, Lg90/m;->R(I)Z

    move-result v5

    if-nez v5, :cond_41

    goto :goto_29

    :cond_42
    :goto_28
    const/4 v3, 0x1

    goto :goto_2a

    :cond_43
    :goto_29
    const/4 v3, 0x0

    :goto_2a
    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v4

    invoke-virtual {v1}, Lb6/t;->getLifecycle()Lz7/x;

    move-result-object v5

    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x1d

    if-ge v12, v13, :cond_44

    const/16 v36, 0x1

    goto :goto_2b

    :cond_44
    const/16 v36, 0x0

    :goto_2b
    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B1()Ld55/cb;

    move-result-object v14

    if-eqz v14, :cond_45

    const/4 v14, 0x1

    goto :goto_2c

    :cond_45
    const/4 v14, 0x0

    :goto_2c
    new-instance v13, Li24/d5;

    move/from16 v24, v2

    const/4 v2, 0x3

    invoke-direct {v13, v1, v2}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    new-instance v2, Li24/d5;

    move/from16 v26, v3

    const/4 v3, 0x4

    invoke-direct {v2, v1, v3}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    new-instance v3, Li21/fj;

    move-object/from16 v33, v2

    const/16 v2, 0x14

    invoke-direct {v3, v2}, Li21/fj;-><init>(B)V

    new-instance v2, Li24/d5;

    move-object/from16 v34, v3

    const/4 v3, 0x5

    invoke-direct {v2, v1, v3}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iget-object v3, v4, Lg90/m;->J:Lh9/ck;

    if-eqz v14, :cond_46

    invoke-virtual {v3}, Lh9/ck;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Set;

    move-object/from16 v32, v2

    new-instance v2, Lg90/b0;

    invoke-direct {v2, v0}, Lg90/b0;-><init>(I)V

    invoke-static {v2, v14}, Lq13/bp;->B7(Ljava/lang/Object;Ljava/util/Set;)Ljava/util/LinkedHashSet;

    move-result-object v2

    invoke-virtual {v3, v2}, Lh9/ck;->setValue(Ljava/lang/Object;)V

    goto :goto_2d

    :cond_46
    move-object/from16 v32, v2

    :goto_2d
    invoke-virtual {v4, v0}, Lg90/m;->V(I)Lg90/j;

    move-result-object v2

    iget v3, v2, Lg90/j;->CJ:I

    if-lez v3, :cond_47

    const/4 v14, 0x1

    sub-int/2addr v3, v14

    move-object/from16 v21, v9

    const/4 v9, 0x0

    invoke-static {v2, v9, v3, v14}, Lg90/j;->B(Lg90/j;III)Lg90/j;

    move-result-object v2

    goto :goto_2e

    :cond_47
    move-object/from16 v21, v9

    const/4 v9, 0x0

    const/4 v14, 0x1

    iget v3, v2, Lg90/j;->CH:I

    add-int/2addr v3, v14

    const/4 v14, 0x2

    invoke-static {v2, v3, v9, v14}, Lg90/j;->B(Lg90/j;III)Lg90/j;

    move-result-object v2

    :goto_2e
    invoke-virtual {v4, v0, v2}, Lg90/m;->B(ILg90/k;)V

    new-instance v29, Lg90/g;

    move/from16 v31, v0

    move-object/from16 v30, v4

    move-object/from16 v35, v13

    invoke-direct/range {v29 .. v36}, Lg90/g;-><init>(Lg90/m;ILi24/d5;Li24/d5;Li21/fj;Li24/d5;Z)V

    move-object/from16 v0, v29

    move/from16 v9, v31

    invoke-virtual {v5, v0}, Lz7/x;->B(Lz7/b3;)V

    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KJ:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li10/dt;

    new-instance v2, Li24/d5;

    const/4 v13, 0x6

    invoke-direct {v2, v1, v13}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iget-object v0, v0, Li10/dt;->G:Ljava/util/LinkedHashMap;

    new-instance v3, Lg90/b0;

    invoke-direct {v3, v9}, Lg90/b0;-><init>(I)V

    new-instance v4, Li10/ds;

    invoke-direct {v4, v1, v2}, Li10/ds;-><init>(Ljava/lang/Object;Lq29/b;)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Lb6/t;->getLifecycle()Lz7/x;

    move-result-object v0

    new-instance v2, Li24/d6;

    invoke-direct {v2, v1, v9}, Li24/d6;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;I)V

    invoke-virtual {v0, v2}, Lz7/x;->B(Lz7/b3;)V

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B1()Ld55/cb;

    move-result-object v0

    if-nez v0, :cond_4a

    if-nez p1, :cond_48

    if-nez v19, :cond_4a

    :cond_48
    const/4 v14, 0x0

    invoke-static {v6, v14}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld55/xg;

    iget-object v2, v0, Ld55/xg;->B:Landroid/content/SharedPreferences;

    const-string v3, "shell_crash_check_left_a_chat_at_ms"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_49

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "shell_crash_check_reopens_the_chat"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_49
    iget-object v0, v0, Ld55/xg;->K:Ld55/ln;

    invoke-virtual {v0}, Ld55/ln;->B()V

    :cond_4a
    if-nez p1, :cond_4b

    if-eqz v24, :cond_4b

    if-eqz v19, :cond_4b

    const/4 v0, 0x1

    goto :goto_2f

    :cond_4b
    const/4 v0, 0x0

    :goto_2f
    iput-boolean v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->L7:Z

    const/4 v14, 0x0

    invoke-static {v6, v14}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld55/xg;

    iget-object v2, v0, Ld55/xg;->N:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_4c

    invoke-virtual {v0}, Ld55/xg;->C()V

    goto :goto_30

    :cond_4c
    if-eqz v26, :cond_4f

    iget-object v2, v0, Ld55/xg;->B:Landroid/content/SharedPreferences;

    iget-object v3, v0, Ld55/xg;->H:Ld55/t4;

    iget-object v4, v0, Ld55/xg;->K:Ld55/ln;

    invoke-virtual {v4}, Ld55/ln;->C()Z

    move-result v4

    if-eqz v4, :cond_4d

    invoke-virtual {v3}, Ld55/t4;->G()V

    goto :goto_30

    :cond_4d
    const-string v4, "shell_crash_check_left_a_chat_at_ms"

    const-wide v5, 0x7fffffffffffffffL

    invoke-interface {v2, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    sget-object v6, Lq13/b7;->CH:Lq13/b7;

    invoke-virtual {v0, v4, v5, v6}, Ld55/xg;->D(JLjava/util/List;)Z

    move-result v4

    if-nez v4, :cond_4e

    goto :goto_30

    :cond_4e
    iget-object v0, v0, Ld55/xg;->W:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v14, 0x1

    invoke-virtual {v0, v14}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string v0, "shell_crash_check_reopens_the_chat"

    const/4 v4, 0x0

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-virtual {v3}, Ld55/t4;->G()V

    :cond_4f
    :goto_30
    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KF:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li88/m;

    sget-object v2, Li88/q;->CK:Li88/q;

    invoke-virtual {v0, v1, v2}, Li88/m;->C(Lcom/anthropic/claude/ui/composeactivity/b;Li88/r;)V

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v0

    invoke-virtual {v0}, Lg32/m;->J()Lg32/b2;

    move-result-object v0

    const/4 v14, 0x0

    invoke-virtual {v0, v11, v14}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg72/bb;

    invoke-virtual {v0}, Lg72/bb;->Q()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_50

    const/4 v14, 0x1

    goto :goto_31

    :cond_50
    const/4 v14, 0x0

    :goto_31
    invoke-virtual/range {p0 .. p1}, Lcom/anthropic/claude/ui/composeactivity/b;->R(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_51

    if-nez v14, :cond_51

    const/4 v0, 0x1

    goto :goto_32

    :cond_51
    const/4 v0, 0x0

    :goto_32
    sget-object v2, Li05/bp;->F:Lc47/m;

    iput-boolean v0, v2, Lc47/m;->CH:Z

    const/16 v3, 0x1f

    const/16 v2, 0x22

    if-gt v3, v12, :cond_52

    if-ge v12, v2, :cond_52

    goto :goto_33

    :cond_52
    const/16 v3, 0x23

    if-ne v12, v3, :cond_53

    :goto_33
    const/4 v4, 0x1

    goto :goto_34

    :cond_53
    const/4 v4, 0x0

    :goto_34
    new-instance v3, Lq30/b6;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/16 v6, 0x1c

    const/16 v2, 0x1f

    if-lt v12, v2, :cond_5f

    const/4 v2, 0x0

    invoke-static {v8, v2}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Lg28/l;

    invoke-interface/range {v24 .. v24}, Lg28/l;->C()Lq50/b2;

    move-result-object v13

    const/4 v5, 0x1

    invoke-virtual {v13, v5, v2}, Lq50/b2;->GS(ILjava/lang/String;)Lq50/b2;

    move-result-object v13

    invoke-static {v13}, Lq50/b8;->G(Lq50/b2;)Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v5, Lb74/v;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    move-result-object v13

    move/from16 v29, v0

    new-instance v0, Lh0/s;

    invoke-direct {v0, v2, v6}, Lh0/s;-><init>(Ljava/lang/Object;B)V

    invoke-direct {v5, v13, v0}, Lb74/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Li24/b;->B:Ljava/lang/Boolean;

    const v2, 0x18e9b0b

    if-eqz v0, :cond_54

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    move/from16 v31, v4

    goto :goto_36

    :cond_54
    const-string v0, "signed_in_splash_handoff_asked_by_version"

    iget-object v6, v13, Li95/p;->B:Landroid/content/SharedPreferences;

    move/from16 v31, v4

    const/4 v4, 0x0

    invoke-interface {v6, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_55

    const/4 v0, 0x1

    goto :goto_35

    :cond_55
    const/4 v0, 0x0

    :goto_35
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sput-object v4, Li24/b;->B:Ljava/lang/Boolean;

    :goto_36
    if-nez v31, :cond_57

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B1()Ld55/cb;

    move-result-object v4

    if-nez v4, :cond_57

    if-nez v29, :cond_56

    if-eqz v14, :cond_57

    if-eqz v27, :cond_57

    if-nez p1, :cond_57

    :cond_56
    const/4 v4, 0x1

    goto :goto_37

    :cond_57
    const/4 v4, 0x0

    :goto_37
    if-eqz v4, :cond_5b

    if-nez v29, :cond_59

    invoke-virtual {v5}, Lb74/v;->Q()Z

    move-result v6

    if-eqz v6, :cond_58

    goto :goto_38

    :cond_58
    move/from16 v27, v4

    goto :goto_39

    :cond_59
    :goto_38
    const-string v6, "signed_in_splash_handoff_asked_by_version"

    iget-object v13, v13, Li95/p;->B:Landroid/content/SharedPreferences;

    move/from16 v27, v4

    const/4 v4, 0x0

    invoke-interface {v13, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    if-ne v6, v2, :cond_5a

    :goto_39
    goto :goto_3a

    :cond_5a
    new-instance v4, Lc63/m;

    invoke-direct {v4, v5}, Lc63/m;-><init>(Lb74/v;)V

    goto :goto_3b

    :cond_5b
    move/from16 v27, v4

    :goto_3a
    const/4 v4, 0x0

    :goto_3b
    if-eqz v14, :cond_5d

    if-eqz v27, :cond_5d

    invoke-virtual {v5}, Lb74/v;->Q()Z

    move-result v2

    if-eqz v2, :cond_5d

    if-nez v4, :cond_5c

    move-object/from16 v2, v21

    goto :goto_3c

    :cond_5c
    const-string v2, "fresh"

    :goto_3c
    const-string v6, "splash_handoff"

    invoke-static {v2, v6}, Lg75/b1;->B(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v13, Li71/z;->B:Li71/z;

    invoke-virtual {v13, v6, v2}, Li71/z;->B(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5d
    if-eqz v14, :cond_5e

    if-eqz v4, :cond_5e

    new-instance v2, Lh51/fm;

    const/16 v6, 0xc

    invoke-direct {v2, v1, v3, v4, v6}, Lh51/fm;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;B)V

    iput-object v2, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->L1:Lh51/fm;

    goto :goto_3d

    :cond_5e
    const/16 v6, 0xc

    :goto_3d
    invoke-virtual {v1}, Lb6/t;->getLifecycle()Lz7/x;

    move-result-object v13

    move/from16 v24, v6

    move-object v6, v5

    move v5, v0

    new-instance v0, Li24/dc;

    move-object v2, v1

    move-object v1, v4

    move/from16 v17, v14

    move/from16 v4, v31

    const/16 v14, 0x1f

    invoke-direct/range {v0 .. v6}, Li24/dc;-><init>(Lc63/m;Lcom/anthropic/claude/mainactivity/MainActivity;Lq30/b6;ZZLb74/v;)V

    move-object/from16 v37, v3

    move-object v3, v0

    move-object/from16 v0, v37

    invoke-virtual {v13, v3}, Lz7/x;->B(Lz7/b3;)V

    move-object v4, v1

    goto :goto_3e

    :cond_5f
    move/from16 v29, v0

    move-object v0, v3

    move/from16 v17, v14

    move v14, v2

    move-object v2, v1

    const/4 v4, 0x0

    :goto_3e
    if-eqz v4, :cond_60

    if-eqz v17, :cond_60

    move-object v13, v4

    goto :goto_3f

    :cond_60
    const/4 v13, 0x0

    :goto_3f
    if-eqz v13, :cond_61

    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Li24/b;->G(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_61

    new-instance v1, Ll08/g;

    invoke-direct {v1}, Ll08/g;-><init>()V

    goto :goto_40

    :cond_61
    const/4 v1, 0x0

    :goto_40
    if-eqz v1, :cond_63

    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_62

    move-object v3, v1

    goto :goto_41

    :cond_62
    const/4 v3, 0x0

    :goto_41
    if-eqz v3, :cond_63

    new-instance v3, Li24/ff;

    invoke-direct {v3, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v5, 0x7f08021e

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_42

    :cond_63
    const/4 v3, 0x0

    :goto_42
    iput-object v3, v0, Lq30/b6;->CH:Ljava/lang/Object;

    new-instance v3, Lf4/d7;

    const/4 v5, 0x2

    invoke-direct {v3, v2, v13, v5}, Lf4/d7;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    invoke-virtual {v15, v3}, Lf00/bw;->L(Lq4/j;)V

    if-eqz v29, :cond_65

    if-nez v4, :cond_64

    if-ge v12, v14, :cond_65

    :cond_64
    const/4 v3, 0x1

    goto :goto_43

    :cond_65
    const/4 v3, 0x0

    :goto_43
    if-eqz v3, :cond_66

    sget-object v5, Li05/bp;->B:Lc47/m;

    const/4 v6, 0x1

    iput-boolean v6, v5, Lc47/m;->CH:Z

    :cond_66
    if-nez v13, :cond_67

    if-eqz v3, :cond_68

    :cond_67
    new-instance v3, Lh36/cj;

    invoke-direct {v3, v0, v2, v1, v4}, Lh36/cj;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v15, v3}, Lf00/bw;->M(Lh36/cj;)V

    :cond_68
    const-class v3, Ld45/hc;

    const/4 v15, 0x0

    invoke-static {v3, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld45/hc;

    new-instance v4, Li24/d4;

    const/4 v5, 0x2

    invoke-direct {v4, v2, v5}, Li24/d4;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iget-object v5, v3, Ld45/hc;->B:Ld45/h9;

    iget-object v6, v3, Ld45/hc;->G:Ld55/b4;

    new-instance v10, Ld45/hb;

    const/4 v15, 0x0

    invoke-direct {v10, v3, v4, v15}, Ld45/hb;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    iget-boolean v3, v5, Ld45/h9;->L:Z

    if-eqz v3, :cond_69

    goto :goto_44

    :cond_69
    const/4 v3, 0x1

    iput-boolean v3, v5, Ld45/h9;->L:Z

    iget v3, v5, Ld45/h9;->J:I

    new-instance v29, Ld45/h8;

    const/16 v34, 0x0

    move/from16 v32, v3

    move-object/from16 v30, v5

    move-object/from16 v31, v6

    move-object/from16 v33, v10

    invoke-direct/range {v29 .. v34}, Ld45/h8;-><init>(Ld45/h9;Ld55/b4;ILd45/hb;Lq18/f;)V

    move-object/from16 v4, v29

    move-object/from16 v3, v30

    iget-object v3, v3, Ld45/h9;->F:Lq52/k;

    invoke-interface {v3, v4}, Lq52/b2;->H(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_44
    if-nez p1, :cond_6b

    iget-object v3, v2, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    iget v3, v3, Lb68/x;->CH:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_6a

    goto :goto_45

    :cond_6a
    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/anthropic/claude/mainactivity/MainActivity;->BC(Landroid/content/Intent;Z)V

    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    new-instance v4, Lg93/h;

    invoke-direct {v4, v2}, Lg93/h;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;)V

    invoke-virtual {v2, v3, v4}, Lcom/anthropic/claude/mainactivity/MainActivity;->B7(Landroid/content/Intent;Lq29/b;)V

    :cond_6b
    :goto_45
    iget-object v3, v2, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    iget v3, v3, Lb68/x;->CH:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_6c

    sget-object v3, Lg75/b1;->B:Lg75/b1;

    const-string v3, "MainActivity: a New window start is waiting for this window\'s session to load, to decide whether to hand it to another window"

    const/4 v4, 0x0

    new-array v5, v4, [Lg75/b2;

    invoke-static {v3, v5}, Lg75/b1;->D(Ljava/lang/String;[Lg75/b2;)V

    invoke-static {v2}, Lz7/c0;->G(Lz7/b4;)Lz7/z;

    move-result-object v3

    new-instance v5, Li24/d9;

    const/4 v6, 0x1

    invoke-direct {v5, v2, v6}, Li24/d9;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    const/4 v6, 0x3

    const/4 v15, 0x0

    invoke-static {v3, v15, v4, v5, v6}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    :cond_6c
    iget-object v3, v2, Lcom/anthropic/claude/ui/composeactivity/b;->CK:Lz7/b4;

    invoke-static {v2, v3}, Ll80/b;->J(Lcom/anthropic/claude/ui/composeactivity/b;Lz7/b4;)Ll80/bh;

    move-result-object v10

    const/16 v3, 0x21

    if-lt v12, v3, :cond_6d

    sget-object v3, Ll33/s;->CL:Ljava/util/LinkedHashMap;

    sget-object v3, Ll33/s;->CL:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ll33/r;

    move-object v5, v4

    :goto_46
    move-object v3, v0

    goto :goto_47

    :cond_6d
    const/4 v5, 0x0

    goto :goto_46

    :goto_47
    new-instance v0, Li38/cf;

    const-class v4, Lg30/f;

    const/4 v15, 0x0

    invoke-static {v4, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg30/f;

    move-object v6, v3

    new-instance v3, Li24/d5;

    const/4 v15, 0x0

    invoke-direct {v3, v2, v15}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    move-object v15, v4

    new-instance v4, Li05/v;

    const/16 v14, 0x15

    invoke-direct {v4, v2, v14}, Li05/v;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    move-object/from16 v21, v6

    new-instance v6, Li21/fj;

    const/16 v14, 0x13

    invoke-direct {v6, v14}, Li21/fj;-><init>(B)V

    move-object v14, v15

    move-object v15, v1

    move-object v1, v2

    move-object v2, v14

    move-object/from16 v14, v21

    invoke-direct/range {v0 .. v6}, Li38/cf;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Lg30/f;Li24/d5;Li05/v;Ll33/r;Li21/fj;)V

    new-instance v2, Lf12/bc_;

    invoke-direct {v2, v9, v1, v15, v10}, Lf12/bc_;-><init>(ILcom/anthropic/claude/mainactivity/MainActivity;Ll08/g;Ll80/bh;)V

    const v3, 0x5be79d1c

    invoke-static {v3, v2}, Li9/k;->C(ILq12/d;)Li9/d;

    move-result-object v2

    new-instance v3, Le64/ck;

    const/16 v4, 0x18

    invoke-direct {v3, v0, v2, v4}, Le64/ck;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    new-instance v0, Li9/d;

    const v2, 0x25bc26bd

    const/4 v6, 0x1

    invoke-direct {v0, v2, v3, v6}, Li9/d;-><init>(ILjava/lang/Object;Z)V

    new-instance v6, Lh92/g;

    const/16 v2, 0x15

    invoke-direct {v6, v1, v0, v2}, Lh92/g;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    const/16 v3, 0x1f

    if-lt v12, v3, :cond_76

    if-lt v12, v3, :cond_76

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B1()Ld55/cb;

    move-result-object v0

    if-nez v0, :cond_76

    new-instance v0, Li24/bw;

    iget-object v2, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LF:Ll28/lh;

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v3

    invoke-virtual {v3}, Lg32/m;->J()Lg32/b2;

    move-result-object v3

    new-instance v4, Li24/d5;

    const/4 v5, 0x1

    invoke-direct {v4, v1, v5}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    invoke-direct {v0, v1, v2, v3, v4}, Li24/bw;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Ll28/lh;Lg32/b2;Li24/d5;)V

    sget-object v0, Li24/c5;->B:Ljava/util/concurrent/FutureTask;

    iget-object v2, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LF:Ll28/lh;

    if-eqz p1, :cond_6e

    const/4 v0, 0x1

    goto :goto_48

    :cond_6e
    const/4 v0, 0x0

    :goto_48
    if-eqz v0, :cond_71

    sget-object v3, Li24/c5;->C:Ljava/util/concurrent/FutureTask;

    if-eqz v3, :cond_71

    invoke-static {v3}, Li24/c5;->C(Ljava/util/concurrent/FutureTask;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Li24/c2;

    if-eqz v4, :cond_71

    invoke-virtual {v4}, Li24/c2;->B()Li24/bx;

    move-result-object v3

    invoke-virtual {v3}, Li24/bx;->C()I

    move-result v5

    invoke-virtual {v1}, Landroid/app/Activity;->getTaskId()I

    move-result v9

    if-ne v5, v9, :cond_6f

    invoke-static {v1}, Lg02/l;->BX(Lcom/anthropic/claude/mainactivity/MainActivity;)Z

    move-result v5

    if-eqz v5, :cond_6f

    invoke-virtual {v3}, Li24/bx;->B()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Li24/c5;->D(Lcom/anthropic/claude/mainactivity/MainActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6f

    goto :goto_49

    :cond_6f
    const/4 v4, 0x0

    :goto_49
    if-nez v4, :cond_70

    goto :goto_4a

    :cond_70
    invoke-virtual {v4}, Li24/c2;->C()Ljava/util/concurrent/FutureTask;

    move-result-object v3

    invoke-static {v3}, Li24/c5;->C(Ljava/util/concurrent/FutureTask;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_71

    invoke-virtual {v4}, Li24/c2;->B()Li24/bx;

    move-result-object v4

    new-instance v5, Lq12/k;

    invoke-direct {v5, v4, v3}, Lq12/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v4, v5

    goto :goto_4b

    :cond_71
    :goto_4a
    const/4 v4, 0x0

    :goto_4b
    if-eqz v0, :cond_73

    sget-object v0, Li24/c5;->C:Ljava/util/concurrent/FutureTask;

    if-eqz v0, :cond_73

    const-string v0, "chat_picture"

    if-nez v4, :cond_72

    const-string v3, "not_fitting"

    goto :goto_4c

    :cond_72
    const-string v3, "shown"

    :goto_4c
    invoke-static {v0, v3}, Lg02/l;->CD(Ljava/lang/String;Ljava/lang/String;)V

    :cond_73
    const/16 v28, 0x0

    sput-object v28, Li24/c5;->C:Ljava/util/concurrent/FutureTask;

    sget-boolean v5, Li24/c5;->F:Z

    const/16 v20, 0x0

    sput-boolean v20, Li24/c5;->F:Z

    if-eqz v4, :cond_74

    iget-object v0, v4, Lq12/k;->CH:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Li24/bx;

    iget-object v0, v4, Lq12/k;->CJ:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroid/graphics/Bitmap;

    new-instance v0, Li24/c1;

    invoke-direct/range {v0 .. v5}, Li24/c1;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Ll28/lh;Li24/bx;Landroid/graphics/Bitmap;Z)V

    move-object v4, v0

    goto :goto_4d

    :cond_74
    const/4 v4, 0x0

    :goto_4d
    if-eqz v4, :cond_75

    iput-object v6, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LH:Lh92/g;

    new-instance v0, Li24/d5;

    const/4 v5, 0x2

    invoke-direct {v0, v1, v5}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iget-object v2, v4, Li24/c1;->B:Lcom/anthropic/claude/mainactivity/MainActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    new-instance v5, Lh07/g3;

    const/4 v9, 0x6

    invoke-direct {v5, v4, v2, v9}, Lh07/g3;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    invoke-static {v3, v5}, Li12/gq;->B1(Landroid/view/ViewTreeObserver;Lh07/g3;)V

    new-instance v3, Lb57/q;

    invoke-direct {v3, v2, v2, v0}, Lb57/q;-><init>(Landroid/view/View;Landroid/view/View;Li24/d5;)V

    invoke-static {v2, v3}, Lq8/m;->B(Landroid/view/View;Ljava/lang/Runnable;)Lq8/m;

    goto :goto_4e

    :cond_75
    const/4 v4, 0x0

    :goto_4e
    iput-object v4, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LG:Li24/c1;

    :cond_76
    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LG:Li24/c1;

    if-nez v0, :cond_77

    invoke-virtual {v6}, Lh92/g;->invoke()Ljava/lang/Object;

    :cond_77
    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    iget v0, v0, Lb68/x;->CH:I

    const/4 v5, 0x2

    if-ne v0, v5, :cond_79

    :cond_78
    move-object/from16 v2, p1

    const/16 v13, 0x1d

    :goto_4f
    const/4 v15, 0x0

    goto/16 :goto_54

    :cond_79
    const-class v0, Ld37/hf;

    const/4 v15, 0x0

    invoke-static {v0, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld37/hf;

    sget-object v2, Ld37/hf;->CJ:Ld37/hf;

    if-ne v0, v2, :cond_78

    const-string v0, "session_load_in_on_create_next_launch"

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4}, Lcom/anthropic/claude/mainactivity/MainActivity;->BK(Ljava/lang/String;Z)V

    invoke-virtual/range {p0 .. p1}, Lcom/anthropic/claude/ui/composeactivity/b;->R(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v5

    new-instance v6, Lc63/l;

    invoke-direct {v6}, Lc63/l;-><init>()V

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v0

    invoke-virtual {v0}, Lg32/m;->J()Lg32/b2;

    move-result-object v9

    if-eqz v5, :cond_7a

    const/4 v10, 0x1

    goto :goto_50

    :cond_7a
    const/4 v10, 0x0

    :goto_50
    new-instance v0, Ld37/b6;

    move-object/from16 v2, p1

    move-object v4, v13

    move/from16 v3, v19

    invoke-direct/range {v0 .. v5}, Ld37/b6;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Landroid/os/Bundle;ZLc63/m;Landroid/os/Bundle;)V

    invoke-static {v9, v6, v10, v0}, Lcom/anthropic/claude/app/main/q;->T(Lg32/b2;Lc63/l;ZLd37/b6;)Ld46/q;

    move-result-object v4

    if-eqz v4, :cond_7d

    if-nez v2, :cond_7c

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Li24/b;->G(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_7b

    goto :goto_51

    :cond_7b
    const/16 v13, 0x1d

    goto :goto_52

    :cond_7c
    :goto_51
    new-instance v0, Lh51/g0;

    const/16 v13, 0x1d

    invoke-direct {v0, v6, v13}, Lh51/g0;-><init>(Ljava/lang/Object;B)V

    iput-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->L9:Lh51/g0;

    :goto_52
    invoke-virtual {v1}, Lb6/t;->getLifecycle()Lz7/x;

    move-result-object v0

    new-instance v3, Lb81/b;

    invoke-direct {v3, v4, v1}, Lb81/b;-><init>(Ld46/q;Lcom/anthropic/claude/mainactivity/MainActivity;)V

    invoke-virtual {v0, v3}, Lz7/x;->B(Lz7/b3;)V

    sget-object v0, Lg75/b1;->B:Lg75/b1;

    const-string v0, "MainActivity: began to load the session in onCreate"

    const/4 v15, 0x0

    new-array v3, v15, [Lg75/b2;

    invoke-static {v0, v3}, Lg75/b1;->D(Ljava/lang/String;[Lg75/b2;)V

    const-string v0, "session_load_start"

    const-string v3, "on_create"

    invoke-static {v3, v0}, Lg75/b1;->B(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_53

    :cond_7d
    const/16 v13, 0x1d

    const/4 v4, 0x0

    :goto_53
    iput-object v4, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->L8:Ld46/q;

    goto :goto_4f

    :goto_54
    invoke-static {v11, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg72/bb;

    invoke-virtual {v0}, Lg72/bb;->M()Lg72/k;

    move-result-object v0

    sget-object v3, Lg72/k;->CK:Lg72/k;

    if-eq v0, v3, :cond_82

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v2, :cond_7f

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-static {v3}, Li24/b;->G(Landroid/content/Intent;)Z

    move-result v3

    if-eqz v3, :cond_7e

    goto :goto_56

    :cond_7e
    const/4 v3, 0x0

    :goto_55
    const/16 v16, 0x1

    goto :goto_57

    :cond_7f
    :goto_56
    const/4 v3, 0x1

    goto :goto_55

    :goto_57
    xor-int/lit8 v4, v17, 0x1

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v5, v13, :cond_80

    goto :goto_59

    :cond_80
    invoke-static {}, Lk63/bg;->BH()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v9, 0x0

    :goto_58
    if-ge v9, v6, :cond_82

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lk63/bw;

    sget-object v11, Lk63/bv;->B:Lq56/f;

    invoke-static {v10, v0}, Lk63/bv;->F(Lk63/bw;Landroid/content/res/AssetManager;)Lq50/bc_;

    move-result-object v10

    sget-object v11, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    const-string v13, "robolectric"

    invoke-static {v11, v13}, Lq39/b5;->C7(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_81

    goto :goto_58

    :cond_81
    new-instance v11, Le39/d7;

    const/4 v13, 0x3

    invoke-direct {v11, v10, v3, v4, v13}, Le39/d7;-><init>(Ljava/lang/Object;ZZB)V

    invoke-interface {v10, v11}, Lq50/c6;->C8(Lkotlin/jvm/functions/Function1;)Lq50/bn;

    goto :goto_58

    :cond_82
    :goto_59
    const/16 v3, 0x22

    if-lt v12, v3, :cond_83

    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->LC:Lh97/b;

    if-eqz v0, :cond_83

    invoke-virtual {v0}, Lh97/b;->B()Z

    move-result v3

    if-eqz v3, :cond_83

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    new-instance v4, Lb6/q;

    const/16 v6, 0xc

    invoke-direct {v4, v0, v6}, Lb6/q;-><init>(Ljava/lang/Object;B)V

    invoke-static {v3, v4}, Lb6/b4;->B5(Landroid/view/ViewTreeObserver;Lb6/q;)V

    :cond_83
    iget-object v0, v14, Lq30/b6;->CH:Ljava/lang/Object;

    check-cast v0, Li24/ff;

    if-eqz v0, :cond_84

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Lb6/t;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_84
    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v0

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v3, v1}, Lg61/m;->C(Landroid/view/Window;Lcom/anthropic/claude/mainactivity/MainActivity;)V

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v0

    new-instance v3, Le96/s7;

    const/16 v4, 0x11

    invoke-direct {v3, v4}, Le96/s7;-><init>(B)V

    iget-object v4, v0, Lg61/m;->F:Ljava/util/List;

    new-instance v5, Lg61/b6;

    const-wide/32 v9, 0x5f5e100

    invoke-direct {v5, v9, v10, v3}, Lg61/b6;-><init>(JLg61/b5;)V

    invoke-static {v4, v5}, Lq13/b0;->D0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v0, Lg61/m;->F:Ljava/util/List;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v0

    const-class v3, Lg75/n;

    const/4 v15, 0x0

    invoke-static {v3, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg75/n;

    new-instance v5, Li24/cj;

    invoke-direct {v5, v4}, Li24/cj;-><init>(Lg75/n;)V

    iget-object v4, v0, Lg61/m;->P:Ljava/util/List;

    invoke-static {v4, v5}, Lq13/b0;->D0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    iput-object v4, v0, Lg61/m;->P:Ljava/util/List;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v0

    const-class v4, Lg37/v;

    invoke-static {v4, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg37/v;

    const-class v6, Lc65/x;

    invoke-static {v6, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lc65/x;

    invoke-static {v3, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lg75/n;

    invoke-static {v7, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Li71/j;

    invoke-static {v0, v5, v9, v10, v11}, Li24/b;->D(Lg61/m;Lg37/v;Lc65/x;Lg75/n;Li71/j;)V

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v0

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v5

    new-instance v29, Lc07/b4;

    new-instance v9, Li05/ct;

    invoke-static {v4, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg37/v;

    invoke-direct {v9, v4}, Li05/ct;-><init>(Lg37/v;)V

    invoke-static {v6, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v31, v4

    check-cast v31, Lc65/x;

    invoke-static {v3, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v32, v3

    check-cast v32, Lg75/n;

    new-instance v3, Ld36/kq;

    const/4 v4, 0x6

    invoke-direct {v3, v0, v4}, Ld36/kq;-><init>(Lg90/m;B)V

    const-class v0, Lg28/c;

    invoke-static {v0, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v34, v0

    check-cast v34, Lg28/c;

    invoke-static {v8, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v35, v0

    check-cast v35, Lg28/l;

    move-object/from16 v33, v3

    move-object/from16 v30, v9

    invoke-direct/range {v29 .. v35}, Lc07/b4;-><init>(Li05/ct;Lc65/x;Lg75/n;Ld36/kq;Lg28/c;Lg28/l;)V

    move-object/from16 v0, v29

    iput-object v0, v5, Lg61/m;->D:Lc07/b4;

    new-instance v29, Li71/c3;

    new-instance v0, Lg41/m;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v3

    const/16 v4, 0x16

    invoke-direct {v0, v3, v4}, Lg41/m;-><init>(Lg61/m;B)V

    new-instance v3, Lg41/m;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v4

    const/16 v5, 0x17

    invoke-direct {v3, v4, v5}, Lg41/m;-><init>(Lg61/m;B)V

    const/4 v15, 0x0

    invoke-static {v7, v15}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v32, v4

    check-cast v32, Li71/j;

    invoke-static {v1}, Lz7/c0;->G(Lz7/b4;)Lz7/z;

    move-result-object v33

    new-instance v4, Lf24/wf;

    invoke-virtual {v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v5

    invoke-direct {v4, v5}, Lf24/wf;-><init>(Lg61/m;)V

    move-object/from16 v30, v0

    move-object/from16 v31, v3

    move-object/from16 v34, v4

    invoke-direct/range {v29 .. v34}, Li71/c3;-><init>(Lg41/m;Lg41/m;Li71/j;Lz7/z;Lf24/wf;)V

    invoke-virtual {v1}, Lb6/t;->getLifecycle()Lz7/x;

    move-result-object v0

    new-instance v3, Lj50/v;

    invoke-direct {v3, v1}, Lj50/v;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;)V

    invoke-virtual {v0, v3}, Lz7/x;->B(Lz7/b3;)V

    if-eqz v2, :cond_85

    const-string v0, "android_holds_an_offer"

    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v6, 0x1

    if-ne v0, v6, :cond_85

    goto :goto_5a

    :cond_85
    const/4 v6, 0x0

    :goto_5a
    iput-boolean v6, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->KV:Z

    const/16 v0, 0x25

    if-lt v12, v0, :cond_86

    invoke-static {v1}, Lz7/c0;->G(Lz7/b4;)Lz7/z;

    move-result-object v0

    new-instance v2, Lg52/f;

    const/16 v3, 0x1c

    const/4 v15, 0x0

    invoke-direct {v2, v1, v15, v3}, Lg52/f;-><init>(Ljava/lang/Object;Lq18/f;B)V

    const/4 v4, 0x0

    const/4 v14, 0x3

    invoke-static {v0, v15, v4, v2, v14}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    :cond_86
    sget-object v0, Lj50/l;->M:Lj50/l;

    iget-object v2, v0, Lj50/l;->F:Ljava/lang/Long;

    if-eqz v2, :cond_87

    goto :goto_5b

    :cond_87
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, v0, Lj50/l;->F:Ljava/lang/Long;

    invoke-virtual {v0}, Lj50/l;->C()Ld55/nk;

    move-result-object v2

    iput-object v2, v0, Lj50/l;->J:Ld55/nk;

    :goto_5b
    iget-object v0, v1, Lcom/anthropic/claude/mainactivity/MainActivity;->L9:Lh51/g0;

    if-eqz v0, :cond_88

    invoke-virtual {v0}, Lh51/g0;->invoke()Ljava/lang/Object;

    :cond_88
    return-void
.end method

.method public final onDestroy()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    iget-object v1, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Li24/cx;->B()V

    :cond_0
    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LC:Lh97/b;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lh97/b;->close()V

    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public final onHandoffActivityDataRequested(Landroid/app/HandoffActivityDataRequestInfo;)Landroid/app/HandoffActivityData;
    .locals 3

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KT:Le05/f53;

    iget-object v0, v0, Le05/f53;->B:Lh9/ck;

    invoke-virtual {v0}, Lh9/ck;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lq13/b0;->CD(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll02/bq;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v2, v0, Ll02/bq;->B:Ljava/lang/String;

    :cond_0
    const/4 v1, 0x0

    if-eqz v2, :cond_1

    const-class v0, Lg53/m;

    invoke-static {v0, v1}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg53/m;

    invoke-static {v0, v2}, Li24/d1;->G(Lg53/m;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v2, v0}, Li24/cc;->B(Lcom/anthropic/claude/mainactivity/MainActivity;Ljava/lang/String;Ljava/lang/String;)Landroid/app/HandoffActivityData;

    move-result-object v0

    return-object v0

    :cond_1
    return-object v1
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 5

    invoke-super {p0, p1}, Lb6/t;->onNewIntent(Landroid/content/Intent;)V

    invoke-static {p1}, Li24/b;->G(Landroid/content/Intent;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v3, "link"

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LG:Li24/c1;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v3}, Li24/c1;->B(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LH:Lh92/g;

    if-eqz v0, :cond_1

    iput-object v2, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LH:Lh92/g;

    invoke-virtual {v0}, Lh92/g;->invoke()Ljava/lang/Object;

    :cond_1
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L1:Lh51/fm;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v3}, Lh51/fm;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iput-object v2, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L9:Lh51/g0;

    :cond_3
    new-instance v0, Lg75/l;

    const-string v1, "another start reached this window"

    invoke-direct {v0, v1}, Lg75/l;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    invoke-virtual {v1, v0}, Lb68/x;->Q(Lg75/l;)V

    invoke-static {p1}, Li3/b;->BR(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B4()Li24/dt;

    move-result-object v0

    check-cast v0, Li24/dv;

    invoke-virtual {v0}, Li24/dv;->C()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p0}, Li3/b;->C3(Lcom/anthropic/claude/mainactivity/MainActivity;)I

    move-result v3

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->Z()Lc65/x;

    move-result-object v0

    new-instance v1, Lc67/nv;

    const/16 v2, 0x1d

    invoke-direct {v1, v3, v2}, Lc67/nv;-><init>(IB)V

    invoke-static {v0, v1}, Lc65/l;->J(Lc65/x;Lc67/q;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_5

    const/4 v0, 0x2

    if-ne v3, v0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->getReferrer()Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    :cond_4
    const-string v0, "android"

    invoke-static {v1, v0}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const/high16 v0, 0x40000

    and-int/2addr p1, v0

    const/4 v4, 0x1

    if-nez p1, :cond_6

    :cond_5
    const/4 v4, 0x0

    :cond_6
    const/4 v0, 0x4

    if-eq v3, v0, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {p0}, Lg30/l;->D(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    :cond_7
    const/4 v1, 0x0

    :cond_8
    const/4 v0, 0x1

    if-nez v4, :cond_9

    if-nez v1, :cond_9

    const/4 v0, 0x0

    :cond_9
    invoke-static {p0, v0}, Li3/b;->C4(Lb6/t;Z)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Lj73/q;->C3(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void

    :cond_a
    invoke-static {p1}, Li3/b;->BR(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B4()Li24/dt;

    move-result-object v0

    check-cast v0, Li24/dv;

    invoke-virtual {v0}, Li24/dv;->B()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_b

    const-class v0, Lg72/bb;

    invoke-static {v0, v2}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg72/bb;

    invoke-virtual {v0}, Lg72/bb;->Q()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    if-eqz v0, :cond_b

    const/4 v1, 0x4

    :cond_b
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->Z()Lc65/x;

    move-result-object v0

    new-instance v2, Lc67/bj;

    invoke-static {p0}, Li3/b;->C3(Lcom/anthropic/claude/mainactivity/MainActivity;)I

    move-result v3

    const/16 v4, 0x11

    invoke-direct {v2, v3, v1, v4}, Lc67/bj;-><init>(IIB)V

    invoke-static {v0, v2}, Lc65/l;->J(Lc65/x;Lc67/q;)V

    :cond_c
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/anthropic/claude/mainactivity/MainActivity;->BC(Landroid/content/Intent;Z)V

    new-instance v0, Li24/bn;

    invoke-direct {v0, p0}, Li24/bn;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;)V

    invoke-virtual {p0, p1, v0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B7(Landroid/content/Intent;Lq29/b;)V

    return-void
.end method

.method public final onPostResume()V
    .locals 8

    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt v7, v0, :cond_9

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_9

    iget-object v3, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    if-eqz v3, :cond_9

    new-instance v6, Li24/bn;

    const/4 v0, 0x5

    invoke-direct {v6, p0, v0}, Li24/bn;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    new-instance v5, Li24/d5;

    const/16 v0, 0x8

    invoke-direct {v5, p0, v0}, Li24/d5;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;B)V

    iget-object v0, v3, Li24/cx;->G:Lq12/p;

    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg41/p;

    iget-object v4, v3, Li24/cx;->X:Lh97/g;

    if-nez v4, :cond_0

    invoke-virtual {v5}, Li24/d5;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {v3}, Li24/cx;->B()V

    return-void

    :cond_0
    iget-object v0, v3, Li24/cx;->W:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    const-string v0, "app.launchPicture/wait"

    invoke-static {v0}, Lg61/b8;->J(Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Li23/d9;

    const/16 v1, 0x9

    invoke-direct {v0, v6, v5, v1}, Li23/d9;-><init>(Ljava/lang/Object;Ljava/lang/Object;B)V

    invoke-virtual {v4, v0}, Lh97/g;->C(Lq29/b;)Landroid/view/WindowInsets;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    if-eqz v5, :cond_1

    iput-object v5, v3, Li24/cx;->P:Landroid/view/WindowInsets;

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    iget-boolean v0, v3, Li24/cx;->Z:Z

    if-nez v0, :cond_5

    if-eqz v5, :cond_4

    invoke-virtual {v6}, Li24/bn;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll02/dk;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v1, v0, Ll02/dk;->B:Ljava/lang/String;

    :cond_2
    iget-object v0, v3, Li24/cx;->D:Lg69/q;

    iget-object v0, v0, Lg69/q;->CJ:Ljava/lang/String;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, v3, Li24/cx;->V:Li24/f4;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Li24/f4;->C()Ljava/lang/String;

    move-result-object v1

    :cond_3
    invoke-virtual {v3, v5}, Li24/cx;->S(Landroid/view/WindowInsets;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v3}, Li24/cx;->L()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    const/4 v5, 0x0

    goto :goto_1

    :cond_5
    const/4 v5, 0x1

    :goto_1
    iget-boolean v0, v3, Li24/cx;->Z:Z

    if-eqz v0, :cond_6

    const-string v0, "ahead"

    const-string v1, "launch_picture"

    invoke-static {v1, v0}, Lg02/l;->CD(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    invoke-virtual {v4, v5}, Lh97/g;->P(Z)V

    :goto_2
    if-nez v5, :cond_7

    iget-object v0, v3, Li24/cx;->B:Landroid/app/Activity;

    invoke-static {v0}, Lc31/b;->V(Landroid/app/Activity;)Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lh97/c;

    const/4 v2, 0x4

    invoke-direct {v1, v4, v2}, Lh97/c;-><init>(Lh97/g;B)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v3, Li24/cx;->L:Ljava/util/ArrayList;

    iget-boolean v0, v3, Li24/cx;->Z:Z

    if-nez v0, :cond_8

    const-string v0, "app.launchPicture/show"

    invoke-static {v0}, Lg61/b8;->J(Ljava/lang/String;)V

    :try_start_1
    invoke-virtual {v4}, Lh97/g;->Q()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_8
    :goto_3
    iget-object v0, v3, Li24/cx;->B:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Li24/cl;

    const/4 v2, 0x0

    invoke-direct {v1, v3, v2}, Li24/cl;-><init>(Ljava/lang/Object;B)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    const/4 v0, 0x3

    invoke-virtual {v3, v0}, Li24/cx;->M(I)V

    const/16 v0, 0x22

    if-lt v7, v0, :cond_9

    iget-object p0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LC:Lh97/b;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lh97/b;->close()V

    :cond_9
    return-void
.end method

.method public final onResume()V
    .locals 4

    invoke-super {p0}, Lcom/anthropic/claude/ui/composeactivity/b;->onResume()V

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B1()Ld55/cb;

    move-result-object p0

    if-nez p0, :cond_1

    const-class v0, Ld55/xg;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld55/xg;

    iget-object v0, v3, Ld55/xg;->B:Landroid/content/SharedPreferences;

    const-string v1, "shell_crash_check_left_a_chat_at_ms"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "shell_crash_check_reopens_the_chat"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    iget-object v0, v3, Ld55/xg;->K:Ld55/ln;

    invoke-virtual {v0}, Ld55/ln;->B()V

    :cond_1
    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 23

    move-object/from16 v13, p0

    iget-object v0, v13, Lcom/anthropic/claude/mainactivity/MainActivity;->KL:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk12/b9;

    invoke-static {}, Lcom/anthropic/claude/mainactivity/MainActivity;->BM()Ljava/lang/String;

    move-result-object v9

    iget-object v0, v13, Lcom/anthropic/claude/mainactivity/MainActivity;->KM:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk12/cl;

    iget-object v0, v0, Lk12/cl;->B:Landroid/content/SharedPreferences;

    const-string v1, "chooser_shares_forget_mark"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v19

    iget-object v8, v5, Lk12/b9;->D:Lp53/f;

    monitor-enter v8

    :try_start_0
    iget-object v0, v5, Lk12/b9;->G:Lj4/x;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lj4/x;->listIterator()Ljava/util/ListIterator;

    move-result-object v17

    :cond_0
    :goto_0
    move-object/from16 v0, v17

    check-cast v0, Lj4/b5;

    invoke-virtual {v0}, Lj4/b5;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lj4/b5;->next()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, Lk12/b2;

    invoke-virtual/range {v16 .. v16}, Lk12/b2;->B52()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual/range {v16 .. v16}, Lk12/b2;->B49()Lk12/bv;

    move-result-object v0

    instance-of v0, v0, Lk12/bq;

    if-eqz v0, :cond_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :cond_1
    :goto_1
    invoke-virtual/range {v16 .. v16}, Lk12/b2;->B49()Lk12/bv;

    move-result-object v0

    invoke-interface {v0}, Lk12/bv;->B07()Lk12/bg;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance v4, Ljava/util/ArrayList;

    const/16 v14, 0xa

    invoke-static {v3, v14}, Lq13/b1;->B4(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v11, :cond_4

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v6, v6, 0x1

    check-cast v16, Lk12/b2;

    new-instance v10, Lk12/b3;

    invoke-virtual/range {v16 .. v16}, Lk12/b2;->B50()J

    move-result-wide v1

    invoke-virtual/range {v16 .. v16}, Lk12/b2;->B47()Lk12/m;

    move-result-object v7

    if-nez v7, :cond_3

    invoke-virtual/range {v16 .. v16}, Lk12/b2;->B45()Lk12/x;

    move-result-object v7

    :cond_3
    invoke-virtual/range {v16 .. v16}, Lk12/b2;->B44()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v1, v2, v7, v0}, Lk12/b3;-><init>(JLk12/x;Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v6, :cond_5

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v3, v3, 0x1

    check-cast v16, Lk12/b3;

    iget-object v0, v5, Lk12/b9;->Q:Ljava/util/HashSet;

    invoke-virtual/range {v16 .. v16}, Lk12/b3;->B44()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_5
    monitor-exit v8

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v0, "count"

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v5, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v15

    const/4 v6, 0x0

    const/16 v22, 0x0

    :goto_4
    if-ge v6, v15, :cond_c

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v18, v22, 0x1

    const/16 v21, 0x0

    if-ltz v22, :cond_b

    check-cast v17, Lk12/b3;

    invoke-virtual/range {v17 .. v17}, Lk12/b3;->B41()J

    move-result-wide v1

    invoke-virtual/range {v17 .. v17}, Lk12/b3;->B42()Lk12/x;

    move-result-object v16

    invoke-virtual/range {v17 .. v17}, Lk12/b3;->B43()Ljava/lang/String;

    move-result-object v10

    const-string v11, "mime_type"

    const-string v12, "address"

    const-string v8, "kind"

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-static/range {v16 .. v16}, Lj89/v;->V(Lk12/x;)I

    move-result v0

    const/4 v7, -0x1

    if-eq v0, v7, :cond_a

    if-eqz v0, :cond_7

    const/4 v7, 0x1

    if-eq v0, v7, :cond_6

    const-string v0, "FILE_BY_NAME"

    invoke-virtual {v3, v8, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v16, Lk12/m;

    invoke-virtual/range {v16 .. v16}, Lk12/m;->B41()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v12, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-virtual/range {v16 .. v16}, Lk12/m;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v0, v8}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {v16 .. v16}, Lk12/m;->DN()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v11, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_6
    const-string v0, "ATTACHMENT"

    invoke-virtual {v3, v8, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v16, Lk12/n;

    invoke-virtual/range {v16 .. v16}, Lk12/n;->B43()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v12, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "intent_mime_type"

    invoke-virtual/range {v16 .. v16}, Lk12/n;->B41()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v0, v8}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {v16 .. v16}, Lk12/n;->B45()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v11, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sender_granted"

    invoke-virtual/range {v16 .. v16}, Lk12/n;->B44()Z

    move-result v8

    invoke-virtual {v3, v0, v8}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "waits_for_send"

    invoke-virtual/range {v16 .. v16}, Lk12/n;->QW()Z

    move-result v8

    invoke-virtual {v3, v0, v8}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "unlisted_type"

    invoke-virtual/range {v16 .. v16}, Lk12/n;->B46()Z

    move-result v8

    invoke-virtual {v3, v0, v8}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_5

    :cond_7
    const-string v0, "TEXT"

    invoke-virtual {v3, v8, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "text"

    check-cast v16, Lk12/bc_;

    invoke-virtual/range {v16 .. v16}, Lk12/bc_;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v0, v8}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-virtual/range {v16 .. v16}, Lk12/bc_;->B42()Lc67/dz;

    move-result-object v8

    const/4 v11, 0x0

    if-eqz v8, :cond_8

    invoke-virtual {v8}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v11

    :cond_8
    invoke-virtual {v3, v0, v11}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "with_files"

    invoke-virtual/range {v16 .. v16}, Lk12/bc_;->B43()Z

    move-result v8

    invoke-virtual {v3, v0, v8}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :goto_5
    const-string v0, "key"

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    if-eqz v10, :cond_9

    new-instance v0, Ll02/dk;

    invoke-direct {v0, v10}, Ll02/dk;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Ll02/dk;->B:Ljava/lang/String;

    const-string v1, "behind"

    invoke-virtual {v3, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    invoke-static/range {v22 .. v22}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    move/from16 v22, v18

    goto/16 :goto_4

    :cond_a
    invoke-static/range {v16 .. v16}, Lm70/f;->BF(Ljava/lang/Object;)V

    throw v21

    :cond_b
    invoke-static {}, Lq13/t;->B2()V

    throw v21

    :cond_c
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v0, "mark"

    move-wide/from16 v1, v19

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    const-string v0, "account"

    if-nez v9, :cond_d

    const/4 v9, 0x0

    :cond_d
    invoke-virtual {v3, v0, v9}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v7, 0x0

    if-nez v0, :cond_e

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    invoke-virtual {v6, v5}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    invoke-virtual {v6}, Landroid/os/Parcel;->dataSize()I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    :cond_e
    const/high16 v0, 0x10000

    if-gt v7, v0, :cond_f

    const-string v0, "shares"

    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_7

    :cond_f
    sget-object v6, Lg47/d;->CJ:Lg47/d;

    sget-object v5, Lg47/l;->B:Lc47/m;

    if-eqz v5, :cond_10

    invoke-virtual {v5, v6}, Lc47/m;->B(Lg47/k;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "Claude"

    const-string v1, "Not saving the shares waiting for the Send to sheet: "

    const-string v2, " bytes is over the 65536-byte limit"

    invoke-static {v7, v1, v2}, Le39/gr;->K(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v6, v0, v1}, Lc47/m;->F(Lg47/k;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    const-string v7, "keys"

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v4, v14}, Lq13/b1;->B4(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v5, 0x0

    :goto_6
    if-ge v5, v8, :cond_11

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v5, v5, 0x1

    check-cast v0, Lk12/b3;

    invoke-virtual {v0}, Lk12/b3;->B41()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_11
    invoke-static {v6}, Lq13/b0;->BR(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lq13/b0;->DZ(Ljava/util/Collection;)[J

    move-result-object v0

    invoke-virtual {v3, v7, v0}, Landroid/os/BaseBundle;->putLongArray(Ljava/lang/String;[J)V

    :goto_7
    const-string v0, "com.anthropic.claude.sharing.inbound.CHOOSER_SHARES"

    move-object/from16 v4, p1

    invoke-virtual {v4, v0, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B5()Lg69/m;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v1

    new-instance v2, Lg90/b0;

    invoke-direct {v2, v1}, Lg90/b0;-><init>(I)V

    invoke-virtual {v0, v2}, Lg69/m;->B8(Lg90/b0;)Lg69/q;

    move-result-object v0

    if-eqz v0, :cond_12

    const-string v1, "shown_session"

    iget-object v0, v0, Lg69/q;->CK:Ljava/lang/String;

    invoke-virtual {v4, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    const-string v0, "android_holds_an_offer"

    iget-boolean v1, v13, Lcom/anthropic/claude/mainactivity/MainActivity;->KV:Z

    invoke-virtual {v4, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-super/range {p0 .. p1}, Lcom/anthropic/claude/ui/composeactivity/b;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void

    :catchall_1
    move-exception v0

    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    throw v0

    :goto_8
    monitor-exit v8

    throw v0
.end method

.method public final onStart()V
    .locals 10

    invoke-super {p0}, Lcom/anthropic/claude/ui/composeactivity/b;->onStart()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v0, v0, v2

    if-gez v0, :cond_1

    const-class v0, Lg37/v;

    const/4 v9, 0x0

    invoke-static {v0, v9}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg37/v;

    const-class v0, Lg78/c;

    invoke-static {v0, v9}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg78/c;

    invoke-interface {v0}, Lg78/c;->D()J

    move-result-wide v0

    const-wide v4, 0x1a363e44000L

    cmp-long v0, v0, v4

    if-gez v0, :cond_1

    sget-object v0, Ld36/q;->C:Ld36/q;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ld36/q;->B8()Lg37/j;

    move-result-object v0

    invoke-static {v3, v0}, Lg37/q;->L(Lg37/s;Lg37/p;)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    new-instance v0, Lk21/l;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B2()Lg61/m;

    move-result-object v2

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v3

    invoke-virtual {v3}, Lg32/m;->J()Lg32/b2;

    move-result-object v3

    const-class v4, Li71/j;

    invoke-virtual {v3, v4, v9}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Li71/j;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B5()Lg69/m;

    move-result-object v4

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->Z()Lc65/x;

    move-result-object v5

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v6

    invoke-virtual {v6}, Lg32/m;->J()Lg32/b2;

    move-result-object v6

    const-class v7, Lg72/bb;

    invoke-virtual {v6, v7, v9}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg72/bb;

    invoke-static {}, Lg32/p;->K()Lg32/m;

    move-result-object v7

    invoke-virtual {v7}, Lg32/m;->J()Lg32/b2;

    move-result-object v7

    const-class v8, Lg72/x;

    invoke-virtual {v7, v8, v9}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lg72/x;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B0()Lg90/m;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, Lk21/l;-><init>(Landroid/view/Window;Lg61/m;Li71/j;Lg69/m;Lc65/x;Lg72/bb;Lg72/x;Lg90/m;)V

    invoke-virtual {v0}, Lk21/l;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v0, Lq12/l;

    invoke-direct {v0, v1}, Lq12/l;-><init>(Ljava/lang/Throwable;)V

    :goto_0
    instance-of v1, v0, Lq12/l;

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    check-cast v0, Lk21/l;

    iput-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KC:Lk21/l;

    :cond_1
    return-void
.end method

.method public final onStop()V
    .locals 15

    .line 1
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v0, 0x25

    .line 4
    .line 5
    const/4 v12, 0x0

    .line 6
    if-lt v9, v0, :cond_1

    .line 7
    .line 8
    iget-boolean v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KV:Z

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KT:Le05/f53;

    .line 13
    .line 14
    iget-object v0, v0, Le05/f53;->B:Lh9/ck;

    .line 15
    .line 16
    invoke-virtual {v0}, Lh9/ck;->getValue()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Ljava/util/List;

    .line 21
    .line 22
    invoke-static {v0}, Lq13/b0;->CD(Ljava/util/List;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    check-cast v0, Ll02/bq;

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    iget-object v1, v0, Ll02/bq;->B:Ljava/lang/String;

    .line 32
    .line 33
    :cond_0
    if-nez v1, :cond_1

    .line 34
    .line 35
    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-nez v0, :cond_1

    .line 40
    .line 41
    iput-boolean v12, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KV:Z

    .line 42
    .line 43
    invoke-static {p0, v12}, Li24/cc;->C(Lcom/anthropic/claude/mainactivity/MainActivity;Z)V

    .line 44
    .line 45
    .line 46
    :cond_1
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KB:Lq12/p;

    .line 47
    .line 48
    invoke-virtual {v0}, Lq12/p;->C()Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eqz v0, :cond_2

    .line 53
    .line 54
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KB:Lq12/p;

    .line 55
    .line 56
    invoke-virtual {v0}, Lq12/p;->getValue()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    check-cast v0, Lk57/j;

    .line 61
    .line 62
    invoke-virtual {v0}, Lk57/j;->G()V

    .line 63
    .line 64
    .line 65
    :cond_2
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KC:Lk21/l;

    .line 66
    .line 67
    if-eqz v0, :cond_3

    .line 68
    .line 69
    invoke-virtual {v0}, Lk21/l;->C()V

    .line 70
    .line 71
    .line 72
    :cond_3
    iput-object v12, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KC:Lk21/l;

    .line 73
    .line 74
    invoke-super {p0}, Lcom/anthropic/claude/ui/composeactivity/b;->onStop()V

    .line 75
    .line 76
    .line 77
    const/4 v14, 0x1

    .line 78
    iput-boolean v14, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L0:Z

    .line 79
    .line 80
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KZ:Li24/bn;

    .line 81
    .line 82
    if-eqz v0, :cond_4

    .line 83
    .line 84
    invoke-virtual {v0}, Li24/bn;->invoke()Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    :cond_4
    iput-object v12, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KZ:Li24/bn;

    .line 88
    .line 89
    iget-object v3, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->L6:Lb68/x;

    .line 90
    .line 91
    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    if-eqz v0, :cond_5

    .line 96
    .line 97
    new-instance v0, Lg75/l;

    .line 98
    .line 99
    const-string v1, "the window was recreated before its session loaded"

    .line 100
    .line 101
    invoke-direct {v0, v1}, Lg75/l;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    goto :goto_0

    .line 105
    :cond_5
    new-instance v0, Lg75/l;

    .line 106
    .line 107
    const-string v1, "the window left the screen before its session loaded"

    .line 108
    .line 109
    invoke-direct {v0, v1}, Lg75/l;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    :goto_0
    invoke-virtual {v3, v0}, Lb68/x;->Q(Lg75/l;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B5()Lg69/m;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-virtual {v0}, Lg69/m;->B2()Lg32/b2;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    const-class v6, Lg28/l;

    .line 124
    .line 125
    const-class v7, Lg28/c;

    .line 126
    .line 127
    const-class v8, Lc63/b;

    .line 128
    .line 129
    const/4 v13, 0x2

    .line 130
    if-eqz v0, :cond_c

    .line 131
    .line 132
    invoke-virtual {v0, v8, v12}, Lg32/b2;->J(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    check-cast v0, Lc63/b;

    .line 137
    .line 138
    if-eqz v0, :cond_c

    .line 139
    .line 140
    iget-object v3, v0, Lc63/b;->B:Lg37/l;

    .line 141
    .line 142
    invoke-interface {v3}, Lg37/s;->C()Z

    .line 143
    .line 144
    .line 145
    move-result v0

    .line 146
    const/4 v1, 0x0

    .line 147
    if-eqz v0, :cond_6

    .line 148
    .line 149
    sget-object v0, Ld36/q;->C:Ld36/q;

    .line 150
    .line 151
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    .line 153
    .line 154
    invoke-static {}, Ld36/q;->BX()Lg37/p;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    invoke-static {v3, v0}, Lg37/q;->L(Lg37/s;Lg37/p;)Z

    .line 159
    .line 160
    .line 161
    move-result v0

    .line 162
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 163
    .line 164
    .line 165
    move-result-object v1

    .line 166
    :cond_6
    const-string v0, "session_load_in_on_create_next_launch"

    .line 167
    .line 168
    invoke-static {p0, v0, v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->BJ(Lcom/anthropic/claude/mainactivity/MainActivity;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 169
    .line 170
    .line 171
    invoke-interface {v3}, Lg37/s;->K()Z

    .line 172
    .line 173
    .line 174
    move-result v0

    .line 175
    if-eqz v0, :cond_7

    .line 176
    .line 177
    sget-object v0, Ld36/q;->C:Ld36/q;

    .line 178
    .line 179
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    .line 181
    .line 182
    invoke-static {}, Ld36/q;->Z()Lg37/p;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-static {v3, v0}, Lg37/q;->L(Lg37/s;Lg37/p;)Z

    .line 187
    .line 188
    .line 189
    move-result v0

    .line 190
    const/4 v1, 0x1

    .line 191
    if-nez v0, :cond_8

    .line 192
    .line 193
    :cond_7
    const/4 v1, 0x0

    .line 194
    :cond_8
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    const-string v1, "cronet_starts_after_first_screen_next_launch"

    .line 199
    .line 200
    invoke-static {p0, v1, v0}, Lcom/anthropic/claude/mainactivity/MainActivity;->BJ(Lcom/anthropic/claude/mainactivity/MainActivity;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 201
    .line 202
    .line 203
    invoke-interface {v3}, Lg37/s;->C()Z

    .line 204
    .line 205
    .line 206
    move-result v0

    .line 207
    const/4 v1, 0x0

    .line 208
    if-eqz v0, :cond_9

    .line 209
    .line 210
    sget-object v0, Ld36/q;->C:Ld36/q;

    .line 211
    .line 212
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 213
    .line 214
    .line 215
    invoke-static {}, Ld36/q;->BF()Lg37/p;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    invoke-static {v3, v0}, Lg37/q;->L(Lg37/s;Lg37/p;)Z

    .line 220
    .line 221
    .line 222
    move-result v0

    .line 223
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    :cond_9
    const-string v0, "late_first_screen_reads_code_next_launch"

    .line 228
    .line 229
    invoke-static {p0, v0, v1}, Lcom/anthropic/claude/mainactivity/MainActivity;->BJ(Lcom/anthropic/claude/mainactivity/MainActivity;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 230
    .line 231
    .line 232
    invoke-interface {v3}, Lg37/s;->C()Z

    .line 233
    .line 234
    .line 235
    move-result v0

    .line 236
    const/4 v1, 0x0

    .line 237
    if-eqz v0, :cond_b

    .line 238
    .line 239
    sget-object v0, Ld36/q;->C:Ld36/q;

    .line 240
    .line 241
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    .line 243
    .line 244
    invoke-static {}, Ld36/q;->B0()Lg37/b2;

    .line 245
    .line 246
    .line 247
    move-result-object v0

    .line 248
    sget-object v1, Lg75/z;->CK:Lg75/z;

    .line 249
    .line 250
    sget-object v2, Lq73/bc_;->B:Lq73/bc_;

    .line 251
    .line 252
    invoke-static {v3, v0, v2, v1}, Lg37/q;->N(Lg37/s;Lg37/b2;Lq69/d;Lg75/z;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v0

    .line 256
    check-cast v0, Ljava/lang/Integer;

    .line 257
    .line 258
    const/4 v1, 0x0

    .line 259
    if-eqz v0, :cond_a

    .line 260
    .line 261
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 262
    .line 263
    .line 264
    move-result v1

    .line 265
    :cond_a
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 266
    .line 267
    .line 268
    move-result-object v1

    .line 269
    :cond_b
    if-eqz v1, :cond_c

    .line 270
    .line 271
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 272
    .line 273
    .line 274
    move-result v3

    .line 275
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    .line 280
    .line 281
    const-string v1, "io_gate_places_next_launch"

    .line 282
    .line 283
    invoke-interface {v0, v1, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 284
    .line 285
    .line 286
    move-result v0

    .line 287
    if-eq v3, v0, :cond_c

    .line 288
    .line 289
    invoke-static {v7, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 290
    .line 291
    .line 292
    move-result-object v4

    .line 293
    check-cast v4, Lg28/c;

    .line 294
    .line 295
    invoke-static {v6, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 296
    .line 297
    .line 298
    move-result-object v0

    .line 299
    check-cast v0, Lg28/l;

    .line 300
    .line 301
    invoke-interface {v0}, Lg28/l;->C()Lq50/b2;

    .line 302
    .line 303
    .line 304
    move-result-object v0

    .line 305
    new-instance v1, Li24/db;

    .line 306
    .line 307
    invoke-direct {v1, p0, v3, v14}, Li24/db;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;IB)V

    .line 308
    .line 309
    .line 310
    invoke-static {v4, v0, v12, v1, v13}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    .line 311
    .line 312
    .line 313
    :cond_c
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KX:Ljava/lang/Boolean;

    .line 314
    .line 315
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 316
    .line 317
    invoke-static {v0, v10}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    move-result v0

    .line 321
    if-eqz v0, :cond_d

    .line 322
    .line 323
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    .line 324
    .line 325
    .line 326
    move-result-object v0

    .line 327
    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    .line 328
    .line 329
    const-string v1, "listed_own_task_on_build"

    .line 330
    .line 331
    invoke-interface {v0, v1, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v0

    .line 335
    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 336
    .line 337
    invoke-static {v0, v1}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 338
    .line 339
    .line 340
    move-result v0

    .line 341
    if-nez v0, :cond_d

    .line 342
    .line 343
    invoke-static {v7, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object v3

    .line 347
    check-cast v3, Lg28/c;

    .line 348
    .line 349
    invoke-static {v6, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    check-cast v0, Lg28/l;

    .line 354
    .line 355
    invoke-interface {v0}, Lg28/l;->C()Lq50/b2;

    .line 356
    .line 357
    .line 358
    move-result-object v0

    .line 359
    new-instance v1, Li24/dd;

    .line 360
    .line 361
    invoke-direct {v1, p0, v12, v12}, Li24/dd;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Lq18/f;B)V

    .line 362
    .line 363
    .line 364
    invoke-static {v3, v0, v12, v1, v13}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    .line 365
    .line 366
    .line 367
    :cond_d
    const/16 v0, 0x1d

    .line 368
    .line 369
    if-lt v9, v0, :cond_13

    .line 370
    .line 371
    iget-object v1, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LB:Li24/cx;

    .line 372
    .line 373
    if-eqz v1, :cond_13

    .line 374
    .line 375
    invoke-virtual {v1}, Li24/cx;->B()V

    .line 376
    .line 377
    .line 378
    invoke-virtual {v1}, Li24/cx;->J()Ll08/g;

    .line 379
    .line 380
    .line 381
    move-result-object v0

    .line 382
    invoke-virtual {v0}, Ll08/g;->C()V

    .line 383
    .line 384
    .line 385
    iput-object v12, v1, Li24/cx;->V:Li24/f4;

    .line 386
    .line 387
    invoke-virtual {v1}, Li24/cx;->K()Lf27/kd;

    .line 388
    .line 389
    .line 390
    move-result-object v2

    .line 391
    if-eqz v2, :cond_12

    .line 392
    .line 393
    invoke-virtual {v1}, Li24/cx;->T()Z

    .line 394
    .line 395
    .line 396
    move-result v0

    .line 397
    if-nez v0, :cond_e

    .line 398
    .line 399
    const/4 v2, 0x0

    .line 400
    :cond_e
    if-eqz v2, :cond_12

    .line 401
    .line 402
    invoke-virtual {v1}, Li24/cx;->H()Ln1/b1;

    .line 403
    .line 404
    .line 405
    move-result-object v0

    .line 406
    if-eqz v0, :cond_f

    .line 407
    .line 408
    invoke-static {v0}, Li24/cx;->N(Ln1/b1;)Z

    .line 409
    .line 410
    .line 411
    move-result v0

    .line 412
    if-ne v0, v14, :cond_f

    .line 413
    .line 414
    new-instance v0, Li24/cn;

    .line 415
    .line 416
    const/4 v2, 0x3

    .line 417
    invoke-direct {v0, v1, v2}, Li24/cn;-><init>(Li24/cx;B)V

    .line 418
    .line 419
    .line 420
    invoke-static {v0}, Li24/cx;->Q(Lq29/b;)V

    .line 421
    .line 422
    .line 423
    goto :goto_1

    .line 424
    :cond_f
    iget-object v0, v1, Li24/cx;->Q:Lq12/k;

    .line 425
    .line 426
    if-eqz v0, :cond_13

    .line 427
    .line 428
    iget-object v3, v0, Lq12/k;->CH:Ljava/lang/Object;

    .line 429
    .line 430
    check-cast v3, Ln4/br;

    .line 431
    .line 432
    iget-object v0, v0, Lq12/k;->CJ:Ljava/lang/Object;

    .line 433
    .line 434
    check-cast v0, Ljava/lang/Number;

    .line 435
    .line 436
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 437
    .line 438
    .line 439
    move-result v4

    .line 440
    invoke-static {}, Li24/cx;->G()Lg32/b2;

    .line 441
    .line 442
    .line 443
    move-result-object v0

    .line 444
    const-class v5, Lg69/m;

    .line 445
    .line 446
    invoke-virtual {v0, v5, v12}, Lg32/b2;->G(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 447
    .line 448
    .line 449
    move-result-object v0

    .line 450
    check-cast v0, Lg69/m;

    .line 451
    .line 452
    invoke-virtual {v0}, Lg69/m;->B2()Lg32/b2;

    .line 453
    .line 454
    .line 455
    move-result-object v0

    .line 456
    const/4 v11, 0x0

    .line 457
    if-eqz v0, :cond_10

    .line 458
    .line 459
    invoke-virtual {v0, v8, v12}, Lg32/b2;->J(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 460
    .line 461
    .line 462
    move-result-object v11

    .line 463
    check-cast v11, Lc63/b;

    .line 464
    .line 465
    :cond_10
    const/4 v5, 0x0

    .line 466
    if-eqz v11, :cond_11

    .line 467
    .line 468
    invoke-virtual {v11}, Lc63/b;->D()Ljava/lang/Boolean;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    invoke-static {v0, v10}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 473
    .line 474
    .line 475
    move-result v5

    .line 476
    :cond_11
    new-instance v0, Ld51/bd;

    .line 477
    .line 478
    invoke-direct/range {v0 .. v5}, Ld51/bd;-><init>(Li24/cx;Lf27/kd;Ln4/br;IZ)V

    .line 479
    .line 480
    .line 481
    invoke-static {v0}, Li24/cx;->Q(Lq29/b;)V

    .line 482
    .line 483
    .line 484
    goto :goto_1

    .line 485
    :cond_12
    new-instance v0, Li24/cm;

    .line 486
    .line 487
    invoke-direct {v0, v1}, Li24/cm;-><init>(Li24/cx;)V

    .line 488
    .line 489
    .line 490
    invoke-static {v0}, Li24/cx;->Q(Lq29/b;)V

    .line 491
    .line 492
    .line 493
    :cond_13
    :goto_1
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B5()Lg69/m;

    .line 494
    .line 495
    .line 496
    move-result-object v0

    .line 497
    invoke-virtual {v0}, Lg69/m;->B2()Lg32/b2;

    .line 498
    .line 499
    .line 500
    move-result-object v0

    .line 501
    const/4 v3, 0x0

    .line 502
    if-eqz v0, :cond_14

    .line 503
    .line 504
    invoke-virtual {v0, v8, v12}, Lg32/b2;->J(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 505
    .line 506
    .line 507
    move-result-object v3

    .line 508
    check-cast v3, Lc63/b;

    .line 509
    .line 510
    :cond_14
    const/4 v0, 0x0

    .line 511
    if-eqz v3, :cond_15

    .line 512
    .line 513
    invoke-virtual {v3}, Lc63/b;->D()Ljava/lang/Boolean;

    .line 514
    .line 515
    .line 516
    move-result-object v0

    .line 517
    invoke-static {v0, v10}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 518
    .line 519
    .line 520
    move-result v0

    .line 521
    :cond_15
    if-nez v0, :cond_16

    .line 522
    .line 523
    invoke-static {v7, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 524
    .line 525
    .line 526
    move-result-object v4

    .line 527
    check-cast v4, Lg28/c;

    .line 528
    .line 529
    invoke-static {v6, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 530
    .line 531
    .line 532
    move-result-object v0

    .line 533
    check-cast v0, Lg28/l;

    .line 534
    .line 535
    invoke-interface {v0}, Lg28/l;->C()Lq50/b2;

    .line 536
    .line 537
    .line 538
    move-result-object v0

    .line 539
    new-instance v1, Li24/dd;

    .line 540
    .line 541
    invoke-direct {v1, p0, v12, v14}, Li24/dd;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Lq18/f;B)V

    .line 542
    .line 543
    .line 544
    invoke-static {v4, v0, v12, v1, v13}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    .line 545
    .line 546
    .line 547
    :cond_16
    if-eqz v3, :cond_1a

    .line 548
    .line 549
    invoke-virtual {v3}, Lc63/b;->C()Ljava/lang/Boolean;

    .line 550
    .line 551
    .line 552
    move-result-object v0

    .line 553
    if-eqz v0, :cond_1a

    .line 554
    .line 555
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 556
    .line 557
    .line 558
    move-result v4

    .line 559
    if-eqz v4, :cond_17

    .line 560
    .line 561
    invoke-virtual {v3}, Lc63/b;->F()Z

    .line 562
    .line 563
    .line 564
    move-result v0

    .line 565
    const/4 v3, 0x1

    .line 566
    if-nez v0, :cond_18

    .line 567
    .line 568
    :cond_17
    const/4 v3, 0x0

    .line 569
    :cond_18
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    .line 570
    .line 571
    .line 572
    move-result-object v0

    .line 573
    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    .line 574
    .line 575
    const-string v1, "launch_picture_next_launch"

    .line 576
    .line 577
    invoke-interface {v0, v1, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 578
    .line 579
    .line 580
    move-result v0

    .line 581
    if-ne v4, v0, :cond_19

    .line 582
    .line 583
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    .line 584
    .line 585
    .line 586
    move-result-object v0

    .line 587
    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    .line 588
    .line 589
    const-string v1, "launch_picture_in_page_next_launch"

    .line 590
    .line 591
    invoke-interface {v0, v1, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 592
    .line 593
    .line 594
    move-result v0

    .line 595
    if-eq v3, v0, :cond_1a

    .line 596
    .line 597
    :cond_19
    invoke-static {v7, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 598
    .line 599
    .line 600
    move-result-object v5

    .line 601
    check-cast v5, Lg28/c;

    .line 602
    .line 603
    invoke-static {v6, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 604
    .line 605
    .line 606
    move-result-object v0

    .line 607
    check-cast v0, Lg28/l;

    .line 608
    .line 609
    invoke-interface {v0}, Lg28/l;->C()Lq50/b2;

    .line 610
    .line 611
    .line 612
    move-result-object v0

    .line 613
    new-instance v1, Ld36/j2;

    .line 614
    .line 615
    invoke-direct {v1, v4, p0, v3}, Ld36/j2;-><init>(ZLcom/anthropic/claude/mainactivity/MainActivity;Z)V

    .line 616
    .line 617
    .line 618
    invoke-static {v5, v0, v12, v1, v13}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    .line 619
    .line 620
    .line 621
    :cond_1a
    const/16 v0, 0x22

    .line 622
    .line 623
    if-lt v9, v0, :cond_1b

    .line 624
    .line 625
    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->LC:Lh97/b;

    .line 626
    .line 627
    if-eqz v0, :cond_1b

    .line 628
    .line 629
    invoke-virtual {v0}, Lh97/b;->close()V

    .line 630
    .line 631
    .line 632
    :cond_1b
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B5()Lg69/m;

    .line 633
    .line 634
    .line 635
    move-result-object v0

    .line 636
    invoke-virtual {v0}, Lg69/m;->B2()Lg32/b2;

    .line 637
    .line 638
    .line 639
    move-result-object v0

    .line 640
    if-eqz v0, :cond_1f

    .line 641
    .line 642
    invoke-virtual {v0, v8, v12}, Lg32/b2;->J(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 643
    .line 644
    .line 645
    move-result-object v3

    .line 646
    check-cast v3, Lc63/b;

    .line 647
    .line 648
    if-eqz v3, :cond_1f

    .line 649
    .line 650
    iget-object v0, v3, Lc63/b;->B:Lg37/l;

    .line 651
    .line 652
    invoke-interface {v0}, Lg37/s;->C()Z

    .line 653
    .line 654
    .line 655
    move-result v1

    .line 656
    const/4 v2, 0x0

    .line 657
    if-eqz v1, :cond_1e

    .line 658
    .line 659
    sget-object v1, Ld36/q;->C:Ld36/q;

    .line 660
    .line 661
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 662
    .line 663
    .line 664
    invoke-static {}, Ld36/q;->B2()Lg37/p;

    .line 665
    .line 666
    .line 667
    move-result-object v1

    .line 668
    invoke-static {v0, v1}, Lg37/q;->L(Lg37/s;Lg37/p;)Z

    .line 669
    .line 670
    .line 671
    move-result v0

    .line 672
    if-eqz v0, :cond_1c

    .line 673
    .line 674
    invoke-virtual {v3}, Lc63/b;->B()Ljava/lang/String;

    .line 675
    .line 676
    .line 677
    move-result-object v0

    .line 678
    if-eqz v0, :cond_1c

    .line 679
    .line 680
    invoke-virtual {v3}, Lc63/b;->F()Z

    .line 681
    .line 682
    .line 683
    move-result v0

    .line 684
    const/4 v1, 0x1

    .line 685
    if-eqz v0, :cond_1d

    .line 686
    .line 687
    :cond_1c
    const/4 v1, 0x0

    .line 688
    :cond_1d
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 689
    .line 690
    .line 691
    move-result-object v2

    .line 692
    :cond_1e
    if-eqz v2, :cond_1f

    .line 693
    .line 694
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 695
    .line 696
    .line 697
    move-result v3

    .line 698
    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B3()Li95/p;

    .line 699
    .line 700
    .line 701
    move-result-object v0

    .line 702
    iget-object v0, v0, Li95/p;->B:Landroid/content/SharedPreferences;

    .line 703
    .line 704
    const-string v1, "launch_logo_next_launch"

    .line 705
    .line 706
    invoke-interface {v0, v1, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 707
    .line 708
    .line 709
    move-result v0

    .line 710
    if-eq v3, v0, :cond_1f

    .line 711
    .line 712
    invoke-static {v7, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 713
    .line 714
    .line 715
    move-result-object v4

    .line 716
    check-cast v4, Lg28/c;

    .line 717
    .line 718
    invoke-static {v6, v12}, Ld55/p1;->H(Ljava/lang/Class;Lg32/b0;)Ljava/lang/Object;

    .line 719
    .line 720
    .line 721
    move-result-object v0

    .line 722
    check-cast v0, Lg28/l;

    .line 723
    .line 724
    invoke-interface {v0}, Lg28/l;->C()Lq50/b2;

    .line 725
    .line 726
    .line 727
    move-result-object v0

    .line 728
    new-instance v1, Li24/d9;

    .line 729
    .line 730
    invoke-direct {v1, p0, v3}, Li24/d9;-><init>(Lcom/anthropic/claude/mainactivity/MainActivity;Z)V

    .line 731
    .line 732
    .line 733
    invoke-static {v4, v0, v12, v1, v13}, Lq50/b7;->Q(Lq50/b6;Lq18/k;ILq29/h;I)Lq50/cw;

    .line 734
    .line 735
    .line 736
    :cond_1f
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 8

    invoke-super {p0, p1}, Lcom/anthropic/claude/ui/composeactivity/b;->onWindowFocusChanged(Z)V

    iget-object v0, p0, Lcom/anthropic/claude/mainactivity/MainActivity;->KJ:Lq12/h;

    invoke-interface {v0}, Lq12/h;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li10/dt;

    invoke-virtual {p0}, Lcom/anthropic/claude/mainactivity/MainActivity;->B6()I

    move-result v0

    iget-object v6, v2, Li10/dt;->K:Ljava/util/LinkedHashMap;

    if-eqz p1, :cond_0

    new-instance v1, Lg90/b0;

    invoke-direct {v1, v0}, Lg90/b0;-><init>(I)V

    invoke-interface {v6, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_0
    iget-object v0, v2, Li10/dt;->D:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    iget-object v7, v2, Li10/dt;->B:Lg90/m;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v0, v5

    check-cast v0, Lg90/b0;

    iget v1, v0, Lg90/b0;->B:I

    iget-object v1, v7, Lg90/m;->S:Lh9/ck;

    invoke-virtual {v1}, Lh9/ck;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v7, :cond_3

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lg90/b0;

    iget v0, v5, Lg90/b0;->B:I

    invoke-virtual {v2, v0}, Li10/dt;->D(I)Li10/dr;

    move-result-object v0

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li10/dr;

    invoke-virtual {v0, v1}, Li10/dr;->D(Li10/dr;)Li10/dr;

    move-result-object v0

    invoke-interface {v6, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    :goto_2
    if-eqz p1, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_4

    sget-object v0, Ll28/pz;->P:Ll28/c3;

    invoke-virtual {v0, p0}, Ll28/c3;->G(Lb6/t;)Ll28/pz;

    :cond_4
    return-void
.end method

.method public final startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x24

    const/16 v5, 0x21

    if-ge v0, v2, :cond_3

    invoke-virtual {p0}, Lb6/t;->getLifecycle()Lz7/x;

    move-result-object v0

    invoke-virtual {v0}, Lz7/x;->C()Lz7/w;

    move-result-object v0

    sget-object v1, Lz7/w;->CM:Lz7/w;

    invoke-virtual {v0, v1}, Lz7/w;->B(Lz7/w;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Li38/cf;->Z:Ljava/util/LinkedHashSet;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Li38/cf;

    invoke-virtual {v3}, Li38/cf;->C()Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v5, :cond_2

    iget-object v0, v3, Li38/cf;->G:Ll33/r;

    if-eqz v0, :cond_2

    iget-boolean v0, v0, Ll33/r;->D2:Z

    goto :goto_0

    :cond_2
    iget-boolean v0, v3, Li38/cf;->N:Z

    :goto_0
    if-nez v0, :cond_1

    iget-object v0, v3, Li38/cf;->R:Landroid/view/View;

    if-eqz v0, :cond_1

    return-void

    :cond_3
    sget-object v0, Li38/c2;->B:Lh9/ds;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.CHOOSER"

    invoke-static {v0, v1}, Lq30/p;->G(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10080000

    and-int/2addr v0, v1

    if-nez v0, :cond_5

    :cond_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v5, v0, :cond_5

    if-ge v0, v2, :cond_5

    invoke-static {p0}, Li38/c2;->B(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/anthropic/claude/mainactivity/MainActivity;->BN(Landroid/content/Intent;ILandroid/os/Bundle;)V

    return-void
.end method

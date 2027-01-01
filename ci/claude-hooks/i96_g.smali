.class public final Li96/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li96/d;


# static fields
.field public static final synthetic V:[Lq37/h;


# instance fields
.field public final B:Li95/p;

.field public final C:Lf24/wf;

.field public final D:Lq12/p;

.field public final F:Lh9/cg;

.field public final G:Li96/f;

.field public final H:Li96/f;

.field public final J:Li96/f;

.field public final K:Li96/f;

.field public final L:Li96/f;

.field public final M:Li96/f;

.field public final N:Li96/f;

.field public final P:Li96/f;

.field public final Q:Li96/f;

.field public final R:Li96/f;

.field public final S:Li96/f;

.field public final T:Li96/f;


# direct methods
.method static constructor <clinit>()V
    .locals 18

    new-instance v17, Lq30/s;

    const-class v3, Li96/g;

    const-string v0, "verboseHttpLogging"

    const-string v1, "getVerboseHttpLogging()Z"

    move-object/from16 v4, v17

    const/4 v2, 0x0

    invoke-direct {v4, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v5, Lq30/s;

    const-string v0, "overrideCountryCode"

    const-string v1, "getOverrideCountryCode()Ljava/lang/String;"

    invoke-direct {v5, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v6, Lq30/s;

    const-string v0, "slowNetworkSimulationEnabled"

    const-string v1, "getSlowNetworkSimulationEnabled()Z"

    invoke-direct {v6, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v7, Lq30/s;

    const-string v0, "uploadFailureRate"

    const-string v1, "getUploadFailureRate()I"

    invoke-direct {v7, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v8, Lq30/s;

    const-string v0, "requestFailureRate"

    const-string v1, "getRequestFailureRate()I"

    invoke-direct {v8, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v9, Lq30/s;

    const-string v0, "requestLatencyMs"

    const-string v1, "getRequestLatencyMs()I"

    invoke-direct {v9, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v10, Lq30/s;

    const-string v0, "forceOkHttp"

    const-string v1, "getForceOkHttp()Z"

    invoke-direct {v10, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v11, Lq30/s;

    const-string v0, "jankOverlayEnabled"

    const-string v1, "getJankOverlayEnabled()Z"

    invoke-direct {v11, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v12, Lq30/s;

    const-string v0, "internalSettingsBubbleEnabled"

    const-string v1, "getInternalSettingsBubbleEnabled()Z"

    invoke-direct {v12, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v13, Lq30/s;

    const-string v0, "recordSseTranscripts"

    const-string v1, "getRecordSseTranscripts()Z"

    invoke-direct {v13, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v14, Lq30/s;

    const-string v0, "recordBardTranscripts"

    const-string v1, "getRecordBardTranscripts()Z"

    invoke-direct {v14, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v15, Lq30/s;

    const-string v0, "experienceBypassRules"

    const-string v1, "getExperienceBypassRules()Z"

    invoke-direct {v15, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v16, Lq30/s;

    const-string v0, "debugForceFlexibleUpdate"

    const-string v1, "getDebugForceFlexibleUpdate()Z"

    move-object/from16 v4, v16

    invoke-direct {v4, v3, v0, v1, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v4, Lq30/s;

    const-string v1, "debugAgeSignalsOverride"

    const-string v0, "getDebugAgeSignalsOverride()Ljava/lang/String;"

    invoke-direct {v4, v3, v1, v0, v2}, Lq30/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v0, 0xe

    new-array v3, v0, [Lq37/h;

    aput-object v17, v3, v2

    const/4 v0, 0x1

    aput-object v5, v3, v0

    const/4 v0, 0x2

    aput-object v6, v3, v0

    const/4 v0, 0x3

    aput-object v7, v3, v0

    const/4 v0, 0x4

    aput-object v8, v3, v0

    const/4 v0, 0x5

    aput-object v9, v3, v0

    const/4 v0, 0x6

    aput-object v10, v3, v0

    const/4 v0, 0x7

    aput-object v11, v3, v0

    const/16 v0, 0x8

    aput-object v12, v3, v0

    const/16 v0, 0x9

    aput-object v13, v3, v0

    const/16 v0, 0xa

    aput-object v14, v3, v0

    const/16 v0, 0xb

    aput-object v15, v3, v0

    const/16 v0, 0xc

    aput-object v16, v3, v0

    const/16 v0, 0xd

    aput-object v4, v3, v0

    sput-object v3, Li96/g;->V:[Lq37/h;

    return-void
.end method

.method public constructor <init>(Li95/p;Li68/bm;Lf24/wf;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li96/g;->B:Li95/p;

    iput-object p3, p0, Li96/g;->C:Lf24/wf;

    invoke-static {p2}, Lq12/j;->H(Lq29/b;)Lq12/p;

    move-result-object p2

    iput-object p2, p0, Li96/g;->D:Lq12/p;

    sget-object v0, Lj4/s;->C:Lg19/bd;

    invoke-virtual {v0}, Lg19/bd;->Q()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lj4/m;

    const/4 v1, 0x0

    if-eqz v4, :cond_0

    invoke-virtual {v0, v1}, Lg19/bd;->BL(Ljava/lang/Object;)V

    :cond_0
    :try_start_0
    invoke-static {}, Lj4/s;->K()Lj4/m;

    move-result-object v3

    instance-of v0, v3, Lj4/g;

    if-eqz v0, :cond_1

    check-cast v3, Lj4/g;

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v3, v1, v1}, Lj4/g;->BB(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Lj4/g;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_2

    :try_start_1
    invoke-virtual {v3}, Lj4/m;->P()Lj4/m;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    new-instance v6, Lh9/cg;

    invoke-direct {v6, v1}, Lh9/cg;-><init>(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-static {v5}, Lj4/m;->X(Lj4/m;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v3}, Lj4/g;->B4()Lj4/z;

    move-result-object v0

    invoke-virtual {v0}, Lj4/z;->F()V

    invoke-virtual {v3}, Lj4/g;->D()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    invoke-static {v4}, Lj4/l;->F(Lj4/m;)V

    iput-object v6, p0, Li96/g;->F:Lh9/cg;

    const-string v0, "http_logging_verbose"

    const/4 v6, 0x2

    invoke-virtual {p0, v6, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->G:Li96/f;

    new-instance v0, Li96/f;

    new-instance v4, Li95/s;

    const/4 v1, 0x6

    invoke-direct {v4, v1}, Li95/s;-><init>(B)V

    new-instance v5, Lg97/g;

    const/16 v1, 0x1a

    invoke-direct {v5, v1}, Lg97/g;-><init>(B)V

    const-string v3, "US"

    move-object v1, p0

    const/4 v2, 0x2

    invoke-direct/range {v0 .. v5}, Li96/f;-><init>(Li96/g;ILjava/lang/Object;Lkotlin/jvm/functions/Function1;Lq29/h;)V

    iput-object v0, p0, Li96/g;->H:Li96/f;

    const-string v0, "slow_network_simulation_enabled"

    invoke-virtual {p0, v6, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->J:Li96/f;

    new-instance v0, Li95/s;

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Li95/s;-><init>(B)V

    const-string v3, "upload_failure_rate"

    invoke-virtual {p0, v3, v0}, Li96/g;->G(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->K:Li96/f;

    new-instance v0, Li95/s;

    const/16 v3, 0x9

    invoke-direct {v0, v3}, Li95/s;-><init>(B)V

    const-string v3, "request_failure_rate"

    invoke-virtual {p0, v3, v0}, Li96/g;->G(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->L:Li96/f;

    new-instance v0, Li95/s;

    const/4 v3, 0x5

    invoke-direct {v0, v3}, Li95/s;-><init>(B)V

    const-string v3, "request_latency_ms"

    invoke-virtual {p0, v3, v0}, Li96/g;->G(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->M:Li96/f;

    const-string v0, "internal_force_okhttp"

    const/4 v3, 0x1

    invoke-virtual {p0, v3, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->N:Li96/f;

    const-string v0, "jank_overlay_enabled"

    invoke-virtual {p0, v3, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->P:Li96/f;

    const-string v0, "internal_settings_bubble_enabled"

    invoke-virtual {p0, v3, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->Q:Li96/f;

    const-string v0, "record_sse_transcripts"

    invoke-virtual {p0, v6, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    const-string v0, "record_bard_transcripts"

    invoke-virtual {p0, v6, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    const-string v0, "experience_bypass_rules"

    invoke-virtual {p0, v6, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->R:Li96/f;

    const-string v0, "debug_force_flexible_update"

    invoke-virtual {p0, v6, v0}, Li96/g;->B(ILjava/lang/String;)Li96/f;

    move-result-object v0

    iput-object v0, p0, Li96/g;->S:Li96/f;

    new-instance v0, Li96/f;

    new-instance v4, Li95/s;

    const/4 v3, 0x7

    invoke-direct {v4, v3}, Li95/s;-><init>(B)V

    new-instance v5, Lg97/g;

    const/16 v3, 0x1b

    invoke-direct {v5, v3}, Lg97/g;-><init>(B)V

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Li96/f;-><init>(Li96/g;ILjava/lang/Object;Lkotlin/jvm/functions/Function1;Lq29/h;)V

    iput-object v0, p0, Li96/g;->T:Li96/f;

    return-void

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-static {v5}, Lj4/m;->X(Lj4/m;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_1
    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_7
    invoke-virtual {v3}, Lj4/g;->D()V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot create a mutable snapshot of a read-only snapshot"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :goto_2
    invoke-static {v4}, Lj4/l;->F(Lj4/m;)V

    throw v0
.end method


# virtual methods
.method public final B(ILjava/lang/String;)Li96/f;
    .locals 6
    .annotation build Ldalvik/annotation/optimization/NeverInline;
    .end annotation

    new-instance v0, Li96/f;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v4, Lf86/bj;

    const/16 v1, 0x12

    invoke-direct {v4, p2, v1}, Lf86/bj;-><init>(Ljava/lang/String;B)V

    new-instance v5, Le26/t;

    const/4 v1, 0x2

    invoke-direct {v5, p2, v1}, Le26/t;-><init>(Ljava/lang/String;B)V

    move-object v1, p0

    move v2, p1

    invoke-direct/range {v0 .. v5}, Li96/f;-><init>(Li96/g;ILjava/lang/Object;Lkotlin/jvm/functions/Function1;Lq29/h;)V

    return-object v0
.end method

.method public final C()I
    .locals 2

    sget-object v0, Li96/g;->V:[Lq37/h;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    iget-object v0, p0, Li96/g;->L:Li96/f;

    invoke-virtual {v0, p0}, Li96/f;->B(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public final D()I
    .locals 2

    sget-object v0, Li96/g;->V:[Lq37/h;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    iget-object v0, p0, Li96/g;->M:Li96/f;

    invoke-virtual {v0, p0}, Li96/f;->B(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public final F()I
    .locals 2

    sget-object v0, Li96/g;->V:[Lq37/h;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    iget-object v0, p0, Li96/g;->K:Li96/f;

    invoke-virtual {v0, p0}, Li96/f;->B(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method public final G(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Li96/f;
    .locals 7

    new-instance v0, Li96/f;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lf86/bj;

    const/16 v1, 0x13

    invoke-direct {v4, p1, v1}, Lf86/bj;-><init>(Ljava/lang/String;B)V

    new-instance v5, Le26/t;

    const/4 v1, 0x3

    invoke-direct {v5, p1, v1}, Le26/t;-><init>(Ljava/lang/String;B)V

    move-object v1, p0

    move-object v6, p2

    const/4 v2, 0x2

    invoke-direct/range {v0 .. v6}, Li96/f;-><init>(Li96/g;ILjava/lang/Object;Lkotlin/jvm/functions/Function1;Lq29/h;Lkotlin/jvm/functions/Function1;)V

    return-object v0
.end method

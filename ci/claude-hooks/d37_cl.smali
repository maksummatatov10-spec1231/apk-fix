.class public abstract Ld37/cl;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final B:J

.field public static final C:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Lq40/j;->CJ:Lq40/h;

    sget-object v0, Lq40/m;->CM:Lq40/m;

    const/4 v1, 0x2

    invoke-static {v1, v0}, Lq40/l;->W(ILq40/m;)J

    move-result-wide v0

    sput-wide v0, Ld37/cl;->B:J

    sget-object v0, Lq40/m;->CN:Lq40/m;

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lq40/l;->W(ILq40/m;)J

    move-result-wide v0

    sput-wide v0, Ld37/cl;->C:J

    return-void
.end method

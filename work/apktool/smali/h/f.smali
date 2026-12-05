.class public final Lh/f;
.super Ljava/lang/Object;
.source "SegmentPool.kt"


# static fields
.field public static a:Lh/e;

.field public static b:J

.field public static final c:Lh/f;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lh/f;

    invoke-direct {v0}, Lh/f;-><init>()V

    sput-object v0, Lh/f;->c:Lh/f;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Lh/e;)V
    .locals 11

    const-string v0, "segment"

    invoke-static {p0, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lh/e;->g:Lh/e;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lh/e;->h:Lh/e;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 2
    iget-boolean v0, p0, Lh/e;->e:Z

    if-eqz v0, :cond_1

    return-void

    .line 3
    :cond_1
    sget-object v0, Lh/f;->c:Lh/f;

    monitor-enter v0

    .line 4
    :try_start_0
    sget-wide v2, Lh/f;->b:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v4, 0x2000

    int-to-long v4, v4

    add-long v6, v2, v4

    const-wide/32 v8, 0x10000

    cmp-long v10, v6, v8

    if-lez v10, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    add-long/2addr v2, v4

    .line 5
    :try_start_1
    sput-wide v2, Lh/f;->b:J

    .line 6
    sget-object v2, Lh/f;->a:Lh/e;

    iput-object v2, p0, Lh/e;->g:Lh/e;

    .line 7
    iput v1, p0, Lh/e;->d:I

    .line 8
    iput v1, p0, Lh/e;->c:I

    .line 9
    sput-object p0, Lh/f;->a:Lh/e;

    .line 10
    sget-object p0, Le/o;->a:Le/o;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 11
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_3
    const-string p0, "Failed requirement."

    .line 12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final b()Lh/e;
    .locals 6

    .line 1
    sget-object v0, Lh/f;->c:Lh/f;

    monitor-enter v0

    .line 2
    :try_start_0
    sget-object v1, Lh/f;->a:Lh/e;

    if-eqz v1, :cond_0

    .line 3
    iget-object v2, v1, Lh/e;->g:Lh/e;

    sput-object v2, Lh/f;->a:Lh/e;

    const/4 v2, 0x0

    .line 4
    iput-object v2, v1, Lh/e;->g:Lh/e;

    .line 5
    sget-wide v2, Lh/f;->b:J

    const/16 v4, 0x2000

    int-to-long v4, v4

    sub-long/2addr v2, v4

    sput-wide v2, Lh/f;->b:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    monitor-exit v0

    return-object v1

    .line 7
    :cond_0
    monitor-exit v0

    .line 8
    new-instance v0, Lh/e;

    invoke-direct {v0}, Lh/e;-><init>()V

    return-object v0

    :catchall_0
    move-exception v1

    .line 9
    monitor-exit v0

    throw v1
.end method

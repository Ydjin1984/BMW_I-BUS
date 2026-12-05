.class public Lcom/e39/ak/e39ibus/app/d3/b/g;
.super Ljava/lang/Object;
.source "SerialBuffer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/d3/b/g$a;
    }
.end annotation


# instance fields
.field private final a:Lcom/e39/ak/e39ibus/app/d3/b/g$a;

.field private b:Ljava/nio/ByteBuffer;

.field private c:[B

.field private d:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->d:Z

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/d3/b/g$a;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/g;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->a:Lcom/e39/ak/e39ibus/app/d3/b/g$a;

    const/16 v0, 0x4000

    if-eqz p1, :cond_0

    .line 4
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->b:Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_0
    new-array p1, v0, [B

    .line 5
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->c:[B

    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/d3/b/g;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->d:Z

    return p0
.end method


# virtual methods
.method public b()V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public c()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->c:[B

    return-object v0
.end method

.method public d()[B
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    new-array v1, v0, [B

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->b:Ljava/nio/ByteBuffer;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1, v3, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 5
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->d:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 6
    invoke-static {v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/h;->c([BZ)V

    .line 7
    :cond_0
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    .line 8
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public e(I)[B
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->c:[B

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    return-object p1
.end method

.method public f()Ljava/nio/ByteBuffer;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->b:Ljava/nio/ByteBuffer;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 3
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public g()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->a:Lcom/e39/ak/e39ibus/app/d3/b/g$a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->a()[B

    move-result-object v0

    return-object v0
.end method

.method public h([B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g;->a:Lcom/e39/ak/e39ibus/app/d3/b/g$a;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->b([B)V

    return-void
.end method

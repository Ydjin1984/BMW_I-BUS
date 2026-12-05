.class Lcom/e39/ak/e39ibus/app/d3/b/g$a;
.super Ljava/lang/Object;
.source "SerialBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d3/b/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private final a:Lh/c;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/d3/b/g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->b:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, Lh/c;

    invoke-direct {p1}, Lh/c;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->a:Lh/c;

    return-void
.end method


# virtual methods
.method declared-synchronized a()[B
    .locals 5

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->a:Lh/c;

    invoke-virtual {v0}, Lh/c;->f()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 2
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 5
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->a:Lh/c;

    invoke-virtual {v0}, Lh/c;->f()J

    move-result-wide v0

    const-wide/16 v2, 0x4000

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->a:Lh/c;

    invoke-virtual {v0}, Lh/c;->c()[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 7
    :cond_1
    :try_start_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->a:Lh/c;

    invoke-virtual {v0, v2, v3}, Lh/c;->d(J)[B

    move-result-object v0
    :try_end_3
    .catch Ljava/io/EOFException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 8
    :goto_1
    :try_start_4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->b:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/g;->a(Lcom/e39/ak/e39ibus/app/d3/b/g;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    .line 9
    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/h;->a([BZ)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 10
    :cond_2
    monitor-exit p0

    return-object v0

    :catch_1
    move-exception v0

    .line 11
    :try_start_5
    invoke-virtual {v0}, Ljava/io/EOFException;->printStackTrace()V

    const/4 v0, 0x0

    new-array v0, v0, [B
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 12
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized b([B)V
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_2

    .line 1
    :try_start_0
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->b:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/g;->a(Lcom/e39/ak/e39ibus/app/d3/b/g;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 3
    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/h;->b([BZ)V

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/g$a;->a:Lh/c;

    invoke-virtual {v0, p1}, Lh/c;->j([B)Lh/c;

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 7
    :cond_2
    :goto_0
    monitor-exit p0

    return-void
.end method

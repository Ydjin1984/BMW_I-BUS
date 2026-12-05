.class abstract Lcom/e39/ak/e39ibus/app/d3/b/a;
.super Ljava/lang/Thread;
.source "AbstractWorkerThread.java"


# instance fields
.field b:Z

.field private volatile c:Z

.field private volatile d:Ljava/lang/Thread;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->b:Z

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->c:Z

    return-void
.end method


# virtual methods
.method abstract a()V
.end method

.method b()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->c:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->d:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->d:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    return-void
.end method

.method public final run()V
    .locals 1

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->c:Z

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->d:Ljava/lang/Thread;

    .line 3
    :goto_0
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->c:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/a;->d:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/a;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

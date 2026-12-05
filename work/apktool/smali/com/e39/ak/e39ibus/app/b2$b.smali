.class Lcom/e39/ak/e39ibus/app/b2$b;
.super Ljava/util/TimerTask;
.source "MIDRequests.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/b2;->q()[I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/b2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b2$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b2$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b2;->h()V

    const-wide/16 v0, 0x1f4

    .line 2
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 3
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 4
    :goto_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/b2$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/b2;->i()V

    .line 5
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 6
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 7
    :goto_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/b2$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/b2;->l()V

    .line 8
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 10
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b2$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b2;->g()V

    return-void
.end method

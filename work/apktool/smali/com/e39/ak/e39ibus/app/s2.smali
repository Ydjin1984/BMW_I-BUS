.class public Lcom/e39/ak/e39ibus/app/s2;
.super Landroid/content/BroadcastReceiver;
.source "ReverserPDCOptionReceiver.java"


# instance fields
.field a:Lcom/e39/ak/e39ibus/app/g3/a;

.field b:Landroid/content/Context;

.field c:Ljava/util/Timer;

.field d:Ljava/util/TimerTask;

.field e:Z


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/g3/a;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/s2;->e:Z

    .line 3
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s2;->a:Lcom/e39/ak/e39ibus/app/g3/a;

    return-void
.end method


# virtual methods
.method a()V
    .locals 4

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->T3:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/s2;->e:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/s2;->e:Z

    .line 3
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/s2;->c:Ljava/util/Timer;

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/s2$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/s2$b;-><init>(Lcom/e39/ak/e39ibus/app/s2;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/s2;->d:Ljava/util/TimerTask;

    .line 5
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s2;->c:Ljava/util/Timer;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ReverseTimer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method b()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/s2;->e:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/s2;->e:Z

    .line 3
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s2;->c:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 5
    :goto_0
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->T3:Z

    if-eqz v1, :cond_2

    .line 6
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->G()V

    .line 7
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->y:Z

    if-nez v1, :cond_0

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s2;->a:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/g3/a;->d()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    .line 10
    :cond_0
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->x4:Z

    if-eqz v1, :cond_1

    .line 11
    :try_start_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->U0()V

    const-wide/16 v1, 0x64

    .line 12
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 13
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->Z()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 14
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 15
    :goto_1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->x4:Z

    .line 16
    :cond_1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->T3:Z

    :cond_2
    return-void
.end method

.method public c()Landroid/content/IntentFilter;
    .locals 2

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "ACTIVATEREVERSEOPTIONS"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "DEACTIVATEREVERSEOPTIONS"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "VOLUMEUP"

    .line 4
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "VOLUMEDOWN"

    .line 5
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s2;->b:Landroid/content/Context;

    .line 2
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/s2$a;

    invoke-direct {v0, p0, p2}, Lcom/e39/ak/e39ibus/app/s2$a;-><init>(Lcom/e39/ak/e39ibus/app/s2;Landroid/content/Intent;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

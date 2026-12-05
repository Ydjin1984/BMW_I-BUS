.class Lcom/e39/ak/e39ibus/app/s2$b;
.super Ljava/util/TimerTask;
.source "ReverserPDCOptionReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s2;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/s2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s2$b;->b:Lcom/e39/ak/e39ibus/app/s2;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.e39.ak.e39ibus.app.NEW_PDC_SWITCH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s2$b;->b:Lcom/e39/ak/e39ibus/app/s2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/s2;->b:Landroid/content/Context;

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-string v0, "PDC"

    const-string v1, "SWITCH sent"

    .line 4
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/e39/ak/e39ibus/app/o1;->S3:J

    .line 6
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    .line 7
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    if-eqz v0, :cond_1

    .line 8
    :cond_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 9
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 10
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e$m;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j2/e$m;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 11
    :cond_1
    :try_start_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->T3:Z

    .line 12
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->G()V

    .line 13
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    if-nez v0, :cond_2

    .line 14
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s2$b;->b:Lcom/e39/ak/e39ibus/app/s2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/s2;->a:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$b;->b:Lcom/e39/ak/e39ibus/app/s2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s2;->a:Lcom/e39/ak/e39ibus/app/g3/a;

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    .line 16
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->w:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 18
    :cond_2
    :goto_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->x4:Z

    if-nez v0, :cond_3

    .line 19
    :try_start_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->T0()V

    const-wide/16 v0, 0x64

    .line 20
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 21
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->Y()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 22
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 23
    :goto_1
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->x4:Z

    :cond_3
    return-void
.end method

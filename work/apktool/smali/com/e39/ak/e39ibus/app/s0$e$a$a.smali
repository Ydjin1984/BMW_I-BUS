.class Lcom/e39/ak/e39ibus/app/s0$e$a$a;
.super Ljava/lang/Object;
.source "ActiveLights.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s0$e$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/s0$e$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s0$e$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$e$a$a;->b:Lcom/e39/ak/e39ibus/app/s0$e$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-wide/16 v0, 0x96

    .line 1
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 2
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 3
    :goto_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/s0$e$a$a;->b:Lcom/e39/ak/e39ibus/app/s0$e$a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/s0$e;->b:Lcom/e39/ak/e39ibus/app/s0;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/s0;->a:Landroid/app/Activity;

    if-eqz v2, :cond_0

    .line 4
    new-instance v3, Lcom/e39/ak/e39ibus/app/s0$e$a$a$a;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/s0$e$a$a$a;-><init>(Lcom/e39/ak/e39ibus/app/s0$e$a$a;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5
    :cond_0
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 7
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e$a$a;->b:Lcom/e39/ak/e39ibus/app/s0$e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e;->b:Lcom/e39/ak/e39ibus/app/s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0;->a:Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 8
    new-instance v1, Lcom/e39/ak/e39ibus/app/s0$e$a$a$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/s0$e$a$a$b;-><init>(Lcom/e39/ak/e39ibus/app/s0$e$a$a;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

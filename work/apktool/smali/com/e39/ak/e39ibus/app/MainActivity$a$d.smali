.class Lcom/e39/ak/e39ibus/app/MainActivity$a$d;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$a;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$d;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-wide/16 v0, 0x190

    .line 1
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 3
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$d;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$d;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$a$d$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a$d$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$a$d;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

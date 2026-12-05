.class Lcom/e39/ak/e39ibus/app/s0$e;
.super Landroid/os/CountDownTimer;
.source "ActiveLights.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s0;->c(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/s0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s0;JJLandroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$e;->b:Lcom/e39/ak/e39ibus/app/s0;

    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/s0$e;->a:Landroid/view/View;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e;->b:Lcom/e39/ak/e39ibus/app/s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e;->b:Lcom/e39/ak/e39ibus/app/s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0;->a:Landroid/app/Activity;

    new-instance v1, Lcom/e39/ak/e39ibus/app/s0$e$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/s0$e$a;-><init>(Lcom/e39/ak/e39ibus/app/s0$e;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

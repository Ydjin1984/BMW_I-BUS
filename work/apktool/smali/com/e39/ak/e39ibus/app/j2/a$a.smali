.class Lcom/e39/ak/e39ibus/app/j2/a$a;
.super Landroid/os/CountDownTimer;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;JJ)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    :try_start_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/a$a$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/a$a$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$a;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x1388

    .line 4
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/a$a$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/a$a$c;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$a;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onTick(J)V
    .locals 0

    .line 1
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance p2, Lcom/e39/ak/e39ibus/app/j2/a$a$a;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/j2/a$a$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$a;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/j2/e$a;
.super Ljava/util/TimerTask;
.source "PDC.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e;->Z1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/util/Timer;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e;Ljava/util/Timer;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->b:Ljava/util/Timer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->P0:I

    const/16 v2, 0x1e

    if-ge v1, v2, :cond_0

    .line 3
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/e$a$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/e$a$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/e$a;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->P0:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->P0:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 5
    iput v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->P0:I

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->b:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->b:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/e$a$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/e$a$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/e$a;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

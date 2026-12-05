.class Lcom/e39/ak/e39ibus/app/MainActivity$j;
.super Ljava/util/TimerTask;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$j$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$j$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$j;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-wide v1, 0x2d5ee45738230125L    # 3.7912874661456307E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-wide v1, 0x2d5ee42f38230125L    # 3.7912125593239556E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$j$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$j$b;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$j;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/MainActivity;->Z:Z

    return-void
.end method

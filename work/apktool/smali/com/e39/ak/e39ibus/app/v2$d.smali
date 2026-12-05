.class Lcom/e39/ak/e39ibus/app/v2$d;
.super Landroid/os/CountDownTimer;
.source "StartAppAtStart.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v2;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/v2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v2;JJ)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v2$d;->a:Lcom/e39/ak/e39ibus/app/v2;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    :try_start_0
    const-string v0, "AppStarter"

    const-string v1, "Deep OBD is ready, switch back!"

    .line 1
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$d;->a:Lcom/e39/ak/e39ibus/app/v2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$d;->a:Lcom/e39/ak/e39ibus/app/v2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 4
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$d;->a:Lcom/e39/ak/e39ibus/app/v2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 6
    invoke-virtual {p0}, Landroid/os/CountDownTimer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 7
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public onTick(J)V
    .locals 0

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/h1;->d:Z

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/v2$d;->onFinish()V

    :cond_0
    return-void
.end method

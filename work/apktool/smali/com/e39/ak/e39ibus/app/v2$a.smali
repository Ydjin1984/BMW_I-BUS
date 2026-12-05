.class Lcom/e39/ak/e39ibus/app/v2$a;
.super Ljava/util/TimerTask;
.source "StartAppAtStart.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v2;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:I

.field final synthetic e:I

.field final synthetic f:Lcom/e39/ak/e39ibus/app/v2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v2;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v2$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/v2$a;->c:Ljava/lang/String;

    iput p4, p0, Lcom/e39/ak/e39ibus/app/v2$a;->d:I

    iput p5, p0, Lcom/e39/ak/e39ibus/app/v2$a;->e:I

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->b:Ljava/lang/String;

    const-string v2, "Home"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.HOME"

    .line 4
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 5
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const-string v2, "AppStarter"

    if-eqz v1, :cond_1

    const/high16 v3, 0x10000000

    .line 6
    :try_start_1
    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Start App: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/v2$a;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 9
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->b:Ljava/lang/String;

    const-string v3, "com.maxmpz.audioplayer"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->b:Ljava/lang/String;

    const-string v3, "com.spotify.music"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_2
    const-wide/16 v3, 0x1388

    .line 10
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 11
    new-instance v1, Landroid/content/Intent;

    const-string v3, "com.maxmpz.audioplayer.API_COMMAND"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 12
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const-string v3, "audio"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    .line 13
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v4, 0x0

    const/16 v5, 0x7e

    invoke-direct {v3, v4, v5}, Landroid/view/KeyEvent;-><init>(II)V

    if-eqz v1, :cond_3

    .line 14
    invoke-virtual {v1, v3}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 15
    :cond_3
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v5}, Landroid/view/KeyEvent;-><init>(II)V

    if-eqz v1, :cond_4

    .line 16
    invoke-virtual {v1, v3}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 17
    :cond_4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->c:Ljava/lang/String;

    const-string v3, ""

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "App 2: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v2$a;->c:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", Delay: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/e39/ak/e39ibus/app/v2$a;->d:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " s"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    .line 20
    new-instance v2, Lcom/e39/ak/e39ibus/app/v2$a$a;

    invoke-direct {v2, p0, v0}, Lcom/e39/ak/e39ibus/app/v2$a$a;-><init>(Lcom/e39/ak/e39ibus/app/v2$a;Landroid/content/pm/PackageManager;)V

    .line 21
    iget v0, p0, Lcom/e39/ak/e39ibus/app/v2$a;->d:I

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_1

    .line 22
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a;->b:Ljava/lang/String;

    const-string v1, "de.holeschak.bmw_deep_obd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 23
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/v2;->c()V

    goto :goto_1

    .line 24
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    iget v1, p0, Lcom/e39/ak/e39ibus/app/v2$a;->e:I

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/v2;->b(I)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 25
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return-void
.end method

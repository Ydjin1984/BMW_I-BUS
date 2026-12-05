.class Lcom/e39/ak/e39ibus/app/v2$a$a;
.super Ljava/util/TimerTask;
.source "StartAppAtStart.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v2$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/pm/PackageManager;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/v2$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v2$a;Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->b:Landroid/content/pm/PackageManager;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v2$a;->c:Ljava/lang/String;

    const-string v1, "Home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->b:Landroid/content/pm/PackageManager;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v2$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    const/high16 v1, 0x10000000

    .line 5
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "AppStarter"

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Start App 2: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/v2$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 9
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v2$a;->c:Ljava/lang/String;

    const-string v1, "de.holeschak.bmw_deep_obd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/v2;->c()V

    goto :goto_2

    .line 11
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2$a$a;->c:Lcom/e39/ak/e39ibus/app/v2$a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v2$a;->f:Lcom/e39/ak/e39ibus/app/v2;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/v2$a;->e:I

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/v2;->b(I)V

    :goto_2
    return-void
.end method

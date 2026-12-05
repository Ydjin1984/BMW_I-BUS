.class Lcom/e39/ak/e39ibus/app/n2$a;
.super Landroid/os/CountDownTimer;
.source "PDCReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/n2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/n2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/n2;JJ)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$a;->a:Lcom/e39/ak/e39ibus/app/n2;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2$a;->a:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    const-wide v0, 0x2d5e389338230125L    # 3.7089423970782205E-90

    .line 2
    :try_start_0
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e388738230125L    # 3.708919925031718E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2$a;->a:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/o2;->c()Landroid/view/View;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2$a;->a:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/e39/ak/e39ibus/app/o2;->f:Landroid/view/View;

    .line 5
    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    const/4 v1, 0x0

    .line 6
    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/n2;->f:Z

    .line 7
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/n2;->c:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 8
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_1
    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/v2$b;
.super Landroid/os/CountDownTimer;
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
.field a:I

.field final synthetic b:I

.field final synthetic c:Ljava/util/Timer;

.field final synthetic d:Ljava/util/TimerTask;

.field final synthetic e:Lcom/e39/ak/e39ibus/app/v2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v2;JJILjava/util/Timer;Ljava/util/TimerTask;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v2$b;->e:Lcom/e39/ak/e39ibus/app/v2;

    iput p6, p0, Lcom/e39/ak/e39ibus/app/v2$b;->b:I

    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/v2$b;->c:Ljava/util/Timer;

    iput-object p8, p0, Lcom/e39/ak/e39ibus/app/v2$b;->d:Ljava/util/TimerTask;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lcom/e39/ak/e39ibus/app/v2$b;->a:I

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 5

    .line 1
    :try_start_0
    iget v0, p0, Lcom/e39/ak/e39ibus/app/v2$b;->b:I

    mul-int/lit16 v0, v0, 0x3e8

    iget v1, p0, Lcom/e39/ak/e39ibus/app/v2$b;->a:I

    sub-int/2addr v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 2
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2$b;->c:Ljava/util/Timer;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v2$b;->d:Ljava/util/TimerTask;

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onTick(J)V
    .locals 0

    .line 1
    iget p1, p0, Lcom/e39/ak/e39ibus/app/v2$b;->a:I

    add-int/lit16 p1, p1, 0x12c

    iput p1, p0, Lcom/e39/ak/e39ibus/app/v2$b;->a:I

    .line 2
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->I0:Z

    if-nez p1, :cond_0

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/v2$b;->onFinish()V

    .line 4
    invoke-virtual {p0}, Landroid/os/CountDownTimer;->cancel()V

    goto :goto_0

    .line 5
    :cond_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->k0:[I

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :goto_0
    return-void
.end method

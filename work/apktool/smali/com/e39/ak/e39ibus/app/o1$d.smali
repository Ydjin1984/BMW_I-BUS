.class Lcom/e39/ak/e39ibus/app/o1$d;
.super Landroid/os/CountDownTimer;
.source "IBUS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/o1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(JJ)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->z0()[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public onTick(J)V
    .locals 0

    const/4 p1, 0x1

    .line 1
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->t5:Z

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->N0:[I

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

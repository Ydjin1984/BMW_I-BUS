.class Lcom/e39/ak/e39ibus/app/b2$a;
.super Landroid/os/CountDownTimer;
.source "MIDRequests.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/b2;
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
    .locals 6

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/b2;->l:I

    const/4 v1, 0x1

    if-gtz v0, :cond_0

    .line 2
    sput v1, Lcom/e39/ak/e39ibus/app/b2;->l:I

    :cond_0
    const/4 v0, 0x6

    new-array v0, v0, [I

    const/16 v2, 0xc0

    const/4 v3, 0x0

    aput v2, v0, v3

    const/4 v2, 0x4

    aput v2, v0, v1

    const/4 v4, 0x2

    const/16 v5, 0x80

    aput v5, v0, v4

    const/4 v4, 0x3

    const/16 v5, 0x22

    aput v5, v0, v4

    .line 3
    sget v4, Lcom/e39/ak/e39ibus/app/b2;->l:I

    sub-int/2addr v4, v1

    aput v4, v0, v2

    const/4 v1, 0x5

    aput v3, v0, v1

    .line 4
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    invoke-static {v0, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

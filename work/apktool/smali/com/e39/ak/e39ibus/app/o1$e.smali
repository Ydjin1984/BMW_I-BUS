.class Lcom/e39/ak/e39ibus/app/o1$e;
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
    .locals 1

    const/4 v0, 0x0

    .line 1
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->B2:I

    .line 2
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->A2:I

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->E2:Z

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->D2:Z

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->m0:Z

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->F2:Z

    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

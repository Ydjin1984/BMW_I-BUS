.class public Lcom/e39/ak/e39ibus/app/d3/b/d;
.super Lcom/e39/ak/e39ibus/app/d3/b/i;
.source "CP2102SerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/d3/b/d$b;
    }
.end annotation


# static fields
.field private static final m:Ljava/lang/String; = "d"


# instance fields
.field private final n:Landroid/hardware/usb/UsbInterface;

.field private o:Z

.field private p:Z

.field private q:Z

.field private r:Z

.field private s:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

.field private t:Lcom/e39/ak/e39ibus/app/d3/b/j$c;

.field private u:Landroid/hardware/usb/UsbEndpoint;

.field private v:Landroid/hardware/usb/UsbEndpoint;

.field private w:Lcom/e39/ak/e39ibus/app/d3/b/d$b;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/i;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;)V

    const/4 p2, 0x0

    .line 2
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->o:Z

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->p:Z

    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->q:Z

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->r:Z

    if-ltz p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 6
    :goto_0
    invoke-virtual {p1, p3}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    return-void
.end method

.method static synthetic C(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->o:Z

    return p0
.end method

.method static synthetic D(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->q:Z

    return p0
.end method

.method static synthetic E(Lcom/e39/ak/e39ibus/app/d3/b/d;Z)Z
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->q:Z

    return p1
.end method

.method static synthetic F(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->s:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    return-object p0
.end method

.method static synthetic G(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->p:Z

    return p0
.end method

.method static synthetic H(Lcom/e39/ak/e39ibus/app/d3/b/d;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->r:Z

    return p0
.end method

.method static synthetic I(Lcom/e39/ak/e39ibus/app/d3/b/d;Z)Z
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->r:Z

    return p1
.end method

.method static synthetic J(Lcom/e39/ak/e39ibus/app/d3/b/d;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->t:Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    return-object p0
.end method

.method static synthetic K(Lcom/e39/ak/e39ibus/app/d3/b/d;)[B
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->O()[B

    move-result-object p0

    return-object p0
.end method

.method private L()V
    .locals 2

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/b/d$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/d$b;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/d;Lcom/e39/ak/e39ibus/app/d3/b/d$a;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->w:Lcom/e39/ak/e39ibus/app/d3/b/d$b;

    return-void
.end method

.method private M()S
    .locals 9

    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v2}, Landroid/hardware/usb/UsbInterface;->getId()I

    move-result v5

    const/16 v2, 0xc1

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    move-object v6, v0

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    const/4 v1, 0x1

    .line 2
    aget-byte v1, v0, v1

    shl-int/lit8 v1, v1, 0x8

    const/4 v2, 0x0

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    int-to-short v0, v0

    return v0
.end method

.method private N()[B
    .locals 9

    const/16 v0, 0x13

    new-array v0, v0, [B

    .line 1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v2}, Landroid/hardware/usb/UsbInterface;->getId()I

    move-result v5

    const/16 v2, 0xc1

    const/16 v3, 0x10

    const/4 v4, 0x0

    const/16 v7, 0x13

    const/4 v8, 0x0

    move-object v6, v0

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    return-object v0
.end method

.method private O()[B
    .locals 9

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v2}, Landroid/hardware/usb/UsbInterface;->getId()I

    move-result v5

    const/16 v2, 0xc1

    const/16 v3, 0x8

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v6, v0

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    return-object v0
.end method

.method private P()Z
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/d;->m:Ljava/lang/String;

    const-string v3, "Interface succesfully claimed"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v4, v0, -0x1

    if-gt v3, v4, :cond_1

    .line 4
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v4, v3}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v4

    .line 5
    invoke-virtual {v4}, Landroid/hardware/usb/UsbEndpoint;->getType()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_0

    .line 6
    invoke-virtual {v4}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v5

    const/16 v6, 0x80

    if-ne v5, v6, :cond_0

    .line 7
    iput-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->u:Landroid/hardware/usb/UsbEndpoint;

    goto :goto_1

    .line 8
    :cond_0
    iput-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->v:Landroid/hardware/usb/UsbEndpoint;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 9
    invoke-direct {p0, v1, v2, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    move-result v3

    if-gez v3, :cond_2

    return v1

    :cond_2
    const/16 v3, 0x2580

    .line 10
    invoke-virtual {p0, v3}, Lcom/e39/ak/e39ibus/app/d3/b/d;->u(I)V

    const/4 v3, 0x3

    const/16 v4, 0x800

    .line 11
    invoke-direct {p0, v3, v4, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    move-result v3

    if-gez v3, :cond_3

    return v1

    .line 12
    :cond_3
    invoke-virtual {p0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->x(I)V

    const/4 v3, 0x7

    .line 13
    invoke-direct {p0, v3, v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    move-result v0

    if-gez v0, :cond_4

    return v1

    :cond_4
    return v2

    .line 14
    :cond_5
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/d;->m:Ljava/lang/String;

    const-string v2, "Interface could not be claimed"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private Q(II[B)I
    .locals 9

    if-eqz p3, :cond_0

    .line 1
    array-length v0, p3

    move v7, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v7, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v2, 0x41

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbInterface;->getId()I

    move-result v5

    const/4 v8, 0x0

    move v3, p1

    move v4, p2

    move-object v6, p3

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    move-result p1

    return p1
.end method

.method private R()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->w:Lcom/e39/ak/e39ibus/app/d3/b/d$b;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->w:Lcom/e39/ak/e39ibus/app/d3/b/d$b;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method private S()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->w:Lcom/e39/ak/e39ibus/app/d3/b/d$b;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/a;->b()V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->w:Lcom/e39/ak/e39ibus/app/d3/b/d$b;

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Lcom/e39/ak/e39ibus/app/d3/b/j$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->s:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    return-void
.end method

.method public b(Z)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x7

    if-eqz p1, :cond_0

    const/16 p1, 0x101

    .line 1
    invoke-direct {p0, v1, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    goto :goto_0

    :cond_0
    const/16 p1, 0x100

    .line 2
    invoke-direct {p0, v1, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    :goto_0
    return-void
.end method

.method public c(Z)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x7

    if-eqz p1, :cond_0

    const/16 p1, 0x202

    .line 1
    invoke-direct {p0, v1, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    goto :goto_0

    :cond_0
    const/16 p1, 0x200

    .line 2
    invoke-direct {p0, v1, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    :goto_0
    return-void
.end method

.method public h()V
    .locals 3

    const/16 v0, 0x12

    const/16 v1, 0xf

    const/4 v2, 0x0

    .line 1
    invoke-direct {p0, v0, v1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0, v0, v2}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->o()V

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->p()V

    .line 5
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->S()V

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return-void
.end method

.method public q()Z
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->P()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/c/b;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/d3/c/b;-><init>()V

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->u:Landroid/hardware/usb/UsbEndpoint;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbRequest;->initialize(Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)Z

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->s()V

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->t()V

    .line 6
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->L()V

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->v:Landroid/hardware/usb/UsbEndpoint;

    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/i;->A(Landroid/hardware/usb/UsbRequest;Landroid/hardware/usb/UsbEndpoint;)V

    const/4 v0, 0x1

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->h:Z

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return v0
.end method

.method public u(I)V
    .locals 4

    const/4 v0, 0x4

    new-array v0, v0, [B

    and-int/lit16 v1, p1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v3, 0x1

    aput-byte v1, v0, v3

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v3, 0x2

    aput-byte v1, v0, v3

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 v1, 0x3

    aput-byte p1, v0, v1

    const/16 p1, 0x1e

    .line 1
    invoke-direct {p0, p1, v2, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    return-void
.end method

.method public w(I)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->M()S

    move-result v0

    and-int/lit16 v0, v0, -0xf01

    int-to-short v0, v0

    const/4 v1, 0x5

    if-eq p1, v1, :cond_3

    const/4 v1, 0x6

    if-eq p1, v1, :cond_2

    const/4 v1, 0x7

    if-eq p1, v1, :cond_1

    const/16 v1, 0x8

    if-eq p1, v1, :cond_0

    return-void

    :cond_0
    or-int/lit16 p1, v0, 0x800

    goto :goto_0

    :cond_1
    or-int/lit16 p1, v0, 0x700

    goto :goto_0

    :cond_2
    or-int/lit16 p1, v0, 0x600

    goto :goto_0

    :cond_3
    or-int/lit16 p1, v0, 0x500

    :goto_0
    int-to-short p1, p1

    const/4 v0, 0x3

    const/4 v1, 0x0

    .line 2
    invoke-direct {p0, v0, p1, v1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    return-void
.end method

.method public x(I)V
    .locals 8

    const/16 v0, 0x13

    const/16 v1, 0x10

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x7

    const/4 v6, 0x1

    if-eq p1, v6, :cond_3

    const/4 v7, 0x2

    if-eq p1, v7, :cond_1

    const/4 v3, 0x3

    if-eq p1, v3, :cond_0

    return-void

    :cond_0
    new-array p1, v1, [B

    .line 1
    fill-array-data p1, :array_0

    const/4 v1, 0x6

    new-array v1, v1, [B

    .line 2
    fill-array-data v1, :array_1

    const/16 v3, 0x19

    .line 3
    invoke-direct {p0, v3, v2, v1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    .line 4
    invoke-direct {p0, v0, v2, p1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    goto :goto_0

    :cond_1
    new-array p1, v1, [B

    .line 5
    fill-array-data p1, :array_2

    .line 6
    iput-boolean v6, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->p:Z

    .line 7
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->o:Z

    .line 8
    invoke-direct {p0, v0, v2, p1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    const/16 p1, 0x101

    .line 9
    invoke-direct {p0, v5, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    .line 10
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->N()[B

    move-result-object p1

    .line 11
    aget-byte p1, p1, v3

    and-int/2addr p1, v7

    if-nez p1, :cond_2

    const/4 v2, 0x1

    :cond_2
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->r:Z

    .line 12
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->R()V

    goto :goto_0

    :cond_3
    new-array p1, v1, [B

    .line 13
    fill-array-data p1, :array_3

    .line 14
    iput-boolean v6, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->o:Z

    .line 15
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->p:Z

    .line 16
    invoke-direct {p0, v0, v2, p1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    const/16 p1, 0x202

    .line 17
    invoke-direct {p0, v5, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    .line 18
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->N()[B

    move-result-object p1

    .line 19
    aget-byte p1, p1, v3

    and-int/2addr p1, v6

    if-nez p1, :cond_4

    const/4 v2, 0x1

    :cond_4
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->q:Z

    .line 20
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->R()V

    goto :goto_0

    :cond_5
    new-array p1, v1, [B

    .line 21
    fill-array-data p1, :array_4

    .line 22
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->o:Z

    .line 23
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/d;->p:Z

    .line 24
    invoke-direct {p0, v0, v2, p1}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    :goto_0
    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x0t
        0x0t
        0x0t
        0x43t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x80t
        0x0t
        0x0t
        0x0t
        0x20t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x11t
        0x13t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x11t
        0x0t
        0x0t
        0x0t
        0x40t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x80t
        0x0t
        0x0t
        0x0t
        0x20t
        0x0t
        0x0t
    .end array-data

    :array_3
    .array-data 1
        0x9t
        0x0t
        0x0t
        0x0t
        0x40t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x80t
        0x0t
        0x0t
        0x0t
        0x20t
        0x0t
        0x0t
    .end array-data

    :array_4
    .array-data 1
        0x1t
        0x0t
        0x0t
        0x0t
        0x40t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x80t
        0x0t
        0x0t
        0x0t
        0x20t
        0x0t
        0x0t
    .end array-data
.end method

.method public y(I)V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->M()S

    move-result v0

    and-int/lit16 v0, v0, -0xf1

    int-to-short v0, v0

    const/4 v1, 0x3

    if-eqz p1, :cond_4

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_1

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    return-void

    :cond_0
    or-int/lit8 p1, v0, 0x40

    goto :goto_0

    :cond_1
    or-int/lit8 p1, v0, 0x30

    goto :goto_0

    :cond_2
    or-int/lit8 p1, v0, 0x20

    goto :goto_0

    :cond_3
    or-int/lit8 p1, v0, 0x10

    goto :goto_0

    :cond_4
    or-int/lit8 p1, v0, 0x0

    :goto_0
    int-to-short p1, p1

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v1, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    return-void
.end method

.method public z(I)V
    .locals 4

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->M()S

    move-result v0

    and-int/lit8 v0, v0, -0x4

    int-to-short v0, v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1

    if-eq p1, v1, :cond_0

    return-void

    :cond_0
    or-int/lit8 p1, v0, 0x1

    goto :goto_0

    :cond_1
    or-int/lit8 p1, v0, 0x2

    goto :goto_0

    :cond_2
    or-int/lit8 p1, v0, 0x0

    :goto_0
    int-to-short p1, p1

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v1, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/d;->Q(II[B)I

    return-void
.end method

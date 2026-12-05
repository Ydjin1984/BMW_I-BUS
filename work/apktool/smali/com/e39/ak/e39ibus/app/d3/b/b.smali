.class public Lcom/e39/ak/e39ibus/app/d3/b/b;
.super Lcom/e39/ak/e39ibus/app/d3/b/i;
.source "CDCSerialDevice.java"


# static fields
.field private static final m:Ljava/lang/String; = "b"

.field private static final n:[B


# instance fields
.field private final o:Landroid/hardware/usb/UsbInterface;

.field private p:Landroid/hardware/usb/UsbEndpoint;

.field private q:Landroid/hardware/usb/UsbEndpoint;

.field private r:I

.field private s:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    new-array v0, v0, [B

    .line 1
    fill-array-data v0, :array_0

    sput-object v0, Lcom/e39/ak/e39ibus/app/d3/b/b;->n:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        -0x3et
        0x1t
        0x0t
        0x0t
        0x0t
        0x8t
    .end array-data
.end method

.method public constructor <init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/i;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;)V

    const/4 p2, 0x0

    .line 2
    iput p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->r:I

    const/4 p2, 0x3

    .line 3
    iput p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    if-ltz p3, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d3/b/b;->C(Landroid/hardware/usb/UsbDevice;)I

    move-result p3

    :goto_0
    invoke-virtual {p1, p3}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->o:Landroid/hardware/usb/UsbInterface;

    return-void
.end method

.method private static C(Landroid/hardware/usb/UsbDevice;)I
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 2
    invoke-virtual {p0, v1}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v2

    invoke-virtual {v2}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->m:Ljava/lang/String;

    const-string v0, "There is no CDC class interface"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method private F()[B
    .locals 9

    const/4 v0, 0x7

    new-array v0, v0, [B

    .line 1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v2, 0xa1

    const/16 v3, 0x21

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x7

    const/4 v8, 0x0

    move-object v6, v0

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    move-result v1

    .line 2
    sget-object v2, Lcom/e39/ak/e39ibus/app/d3/b/b;->m:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Control Transfer Response: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private G()Z
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->o:Landroid/hardware/usb/UsbInterface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/b;->m:Ljava/lang/String;

    const-string v3, "Interface succesfully claimed"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->o:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v4, v0, -0x1

    if-gt v3, v4, :cond_2

    .line 4
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->o:Landroid/hardware/usb/UsbInterface;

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

    const/16 v7, 0x80

    if-ne v5, v7, :cond_0

    .line 7
    iput-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->p:Landroid/hardware/usb/UsbEndpoint;

    goto :goto_1

    .line 8
    :cond_0
    invoke-virtual {v4}, Landroid/hardware/usb/UsbEndpoint;->getType()I

    move-result v5

    if-ne v5, v6, :cond_1

    .line 9
    invoke-virtual {v4}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v5

    if-nez v5, :cond_1

    .line 10
    iput-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->q:Landroid/hardware/usb/UsbEndpoint;

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 11
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->q:Landroid/hardware/usb/UsbEndpoint;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->p:Landroid/hardware/usb/UsbEndpoint;

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    const/16 v0, 0x20

    .line 12
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->E()[B

    move-result-object v3

    invoke-direct {p0, v0, v1, v3}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    const/16 v0, 0x22

    const/4 v1, 0x3

    const/4 v3, 0x0

    .line 13
    invoke-direct {p0, v0, v1, v3}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    return v2

    .line 14
    :cond_4
    :goto_2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/b;->m:Ljava/lang/String;

    const-string v2, "Interface does not have an IN or OUT interface"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 15
    :cond_5
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/b;->m:Ljava/lang/String;

    const-string v2, "Interface could not be claimed"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private H(II[B)I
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

    const/16 v2, 0x21

    const/4 v5, 0x0

    const/4 v8, 0x0

    move v3, p1

    move v4, p2

    move-object v6, p3

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    move-result p1

    .line 3
    sget-object p2, Lcom/e39/ak/e39ibus/app/d3/b/b;->m:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Control Transfer Response: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method


# virtual methods
.method public D()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->r:I

    return v0
.end method

.method protected E()[B
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->D()I

    move-result v0

    if-lez v0, :cond_0

    .line 2
    sget-object v1, Lcom/e39/ak/e39ibus/app/d3/b/b;->n:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    mul-int/lit8 v3, v2, 0x8

    shr-int v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    .line 3
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/d3/b/b;->n:[B

    :cond_1
    return-object v1
.end method

.method public a(Lcom/e39/ak/e39ibus/app/d3/b/j$b;)V
    .locals 0

    return-void
.end method

.method public b(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1
    iget p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    goto :goto_0

    .line 2
    :cond_0
    iget p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    and-int/lit8 p1, p1, -0x2

    iput p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    :goto_0
    const/16 p1, 0x22

    .line 3
    iget v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    return-void
.end method

.method public c(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1
    iget p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    goto :goto_0

    .line 2
    :cond_0
    iget p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    and-int/lit8 p1, p1, -0x3

    iput p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    :goto_0
    const/16 p1, 0x22

    .line 3
    iget v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->s:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    return-void
.end method

.method public h()V
    .locals 3

    const/16 v0, 0x22

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1
    invoke-direct {p0, v0, v1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->o()V

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->p()V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->o:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v0, v2}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDeviceConnection;->close()V

    .line 6
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return-void
.end method

.method public q()Z
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->G()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/c/b;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/d3/c/b;-><init>()V

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->p:Landroid/hardware/usb/UsbEndpoint;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbRequest;->initialize(Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)Z

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->s()V

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->t()V

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/b;->q:Landroid/hardware/usb/UsbEndpoint;

    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/i;->A(Landroid/hardware/usb/UsbRequest;Landroid/hardware/usb/UsbEndpoint;)V

    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->h:Z

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return v0
.end method

.method public u(I)V
    .locals 4

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->F()[B

    move-result-object v0

    and-int/lit16 v1, p1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    .line 2
    aput-byte v1, v0, v2

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v3, 0x1

    .line 3
    aput-byte v1, v0, v3

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v3, 0x2

    .line 4
    aput-byte v1, v0, v3

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 v1, 0x3

    .line 5
    aput-byte p1, v0, v1

    const/16 p1, 0x20

    .line 6
    invoke-direct {p0, p1, v2, v0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    return-void
.end method

.method public w(I)V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->F()[B

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x6

    if-eq p1, v1, :cond_3

    if-eq p1, v2, :cond_2

    const/4 v1, 0x7

    if-eq p1, v1, :cond_1

    const/16 v1, 0x8

    if-eq p1, v1, :cond_0

    return-void

    .line 2
    :cond_0
    aput-byte v1, v0, v2

    goto :goto_0

    .line 3
    :cond_1
    aput-byte v1, v0, v2

    goto :goto_0

    .line 4
    :cond_2
    aput-byte v2, v0, v2

    goto :goto_0

    .line 5
    :cond_3
    aput-byte v1, v0, v2

    :goto_0
    const/16 p1, 0x20

    const/4 v1, 0x0

    .line 6
    invoke-direct {p0, p1, v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    return-void
.end method

.method public x(I)V
    .locals 0

    return-void
.end method

.method public y(I)V
    .locals 4

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->F()[B

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-eqz p1, :cond_4

    const/4 v3, 0x1

    if-eq p1, v3, :cond_3

    const/4 v3, 0x2

    if-eq p1, v3, :cond_2

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1

    const/4 v3, 0x4

    if-eq p1, v3, :cond_0

    return-void

    .line 2
    :cond_0
    aput-byte v3, v0, v2

    goto :goto_0

    .line 3
    :cond_1
    aput-byte v3, v0, v2

    goto :goto_0

    .line 4
    :cond_2
    aput-byte v3, v0, v2

    goto :goto_0

    .line 5
    :cond_3
    aput-byte v3, v0, v2

    goto :goto_0

    .line 6
    :cond_4
    aput-byte v1, v0, v2

    :goto_0
    const/16 p1, 0x20

    .line 7
    invoke-direct {p0, p1, v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    return-void
.end method

.method public z(I)V
    .locals 5

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->F()[B

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-eq p1, v2, :cond_2

    const/4 v4, 0x2

    if-eq p1, v4, :cond_1

    const/4 v4, 0x3

    if-eq p1, v4, :cond_0

    return-void

    .line 2
    :cond_0
    aput-byte v2, v0, v3

    goto :goto_0

    .line 3
    :cond_1
    aput-byte v4, v0, v3

    goto :goto_0

    .line 4
    :cond_2
    aput-byte v1, v0, v3

    :goto_0
    const/16 p1, 0x20

    .line 5
    invoke-direct {p0, p1, v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/b;->H(II[B)I

    return-void
.end method

.class public Lcom/e39/ak/e39ibus/app/d3/b/c;
.super Lcom/e39/ak/e39ibus/app/d3/b/i;
.source "CH34xSerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/d3/b/c$b;
    }
.end annotation


# static fields
.field private static final m:Ljava/lang/String; = "c"


# instance fields
.field private n:Landroid/hardware/usb/UsbInterface;

.field private o:Landroid/hardware/usb/UsbEndpoint;

.field private p:Landroid/hardware/usb/UsbEndpoint;

.field private q:Lcom/e39/ak/e39ibus/app/d3/b/c$b;

.field private r:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

.field private s:Lcom/e39/ak/e39ibus/app/d3/b/j$c;

.field private t:Z

.field private u:Z

.field private v:Z

.field private w:Z

.field private x:Z

.field private y:Z

.field private z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/i;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;)V

    const/4 p2, 0x0

    .line 2
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->v:Z

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->w:Z

    .line 4
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->x:Z

    .line 5
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->y:Z

    .line 6
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->z:Z

    .line 7
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->t:Z

    .line 8
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->u:Z

    if-ltz p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 9
    :goto_0
    invoke-virtual {p1, p3}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->n:Landroid/hardware/usb/UsbInterface;

    return-void
.end method

.method static synthetic C(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->t:Z

    return p0
.end method

.method static synthetic D(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->x:Z

    return p0
.end method

.method static synthetic E(Lcom/e39/ak/e39ibus/app/d3/b/c;Z)Z
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->x:Z

    return p1
.end method

.method static synthetic F(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->r:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    return-object p0
.end method

.method static synthetic G(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->u:Z

    return p0
.end method

.method static synthetic H(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->y:Z

    return p0
.end method

.method static synthetic I(Lcom/e39/ak/e39ibus/app/d3/b/c;Z)Z
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->y:Z

    return p1
.end method

.method static synthetic J(Lcom/e39/ak/e39ibus/app/d3/b/c;)Lcom/e39/ak/e39ibus/app/d3/b/j$c;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->s:Lcom/e39/ak/e39ibus/app/d3/b/j$c;

    return-object p0
.end method

.method static synthetic K(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->M()Z

    move-result p0

    return p0
.end method

.method static synthetic L(Lcom/e39/ak/e39ibus/app/d3/b/c;)Z
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->N()Z

    move-result p0

    return p0
.end method

.method private M()Z
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [B

    const/16 v2, 0x95

    const/16 v3, 0x706

    const/4 v4, 0x0

    .line 1
    invoke-direct {p0, v2, v3, v4, v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->V(III[B)I

    move-result v2

    if-eq v2, v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected 2 bytes, but get "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 3
    :cond_0
    aget-byte v0, v1, v4

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return v1

    :cond_1
    return v4
.end method

.method private N()Z
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [B

    const/16 v2, 0x95

    const/16 v3, 0x706

    const/4 v4, 0x0

    .line 1
    invoke-direct {p0, v2, v3, v4, v1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->V(III[B)I

    move-result v2

    if-eq v2, v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected 2 bytes, but get "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 3
    :cond_0
    aget-byte v1, v1, v4

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v4
.end method

.method private O(Ljava/lang/String;II[I)I
    .locals 2

    .line 1
    array-length v0, p4

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 2
    invoke-direct {p0, p2, p3, v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->V(III[B)I

    move-result p2

    .line 3
    array-length p3, p4

    if-eq p2, p3, :cond_0

    .line 4
    sget-object p3, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Expected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p4, p4

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " bytes, but get "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " ["

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1

    :cond_0
    return v1
.end method

.method private P()V
    .locals 2

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/b/c$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/c$b;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/c;Lcom/e39/ak/e39ibus/app/d3/b/c$a;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->q:Lcom/e39/ak/e39ibus/app/d3/b/c$b;

    return-void
.end method

.method private Q()I
    .locals 10

    const/16 v0, 0xa1

    const v1, 0xc29c

    const v2, 0xb2b9

    const/4 v3, 0x0

    .line 1
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result v0

    const/4 v1, -0x1

    if-gez v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v2, "init failed! #1"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    const/4 v0, 0x2

    new-array v2, v0, [I

    .line 3
    fill-array-data v2, :array_0

    const-string v4, "init #4"

    const/16 v5, 0x95

    const/16 v6, 0x706

    invoke-direct {p0, v4, v5, v6, v2}, Lcom/e39/ak/e39ibus/app/d3/b/c;->O(Ljava/lang/String;II[I)I

    move-result v2

    if-ne v2, v1, :cond_1

    return v1

    :cond_1
    const/16 v2, 0x9a

    const/16 v4, 0x2727

    const/4 v7, 0x0

    .line 4
    invoke-direct {p0, v2, v4, v7, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result v8

    if-gez v8, :cond_2

    .line 5
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v2, "init failed! #5"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    const/16 v8, 0x1312

    const v9, 0xb282

    .line 6
    invoke-direct {p0, v2, v8, v9, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result v8

    if-gez v8, :cond_3

    .line 7
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v2, "init failed! #6"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_3
    const/16 v8, 0xf2c

    const/16 v9, 0x8

    .line 8
    invoke-direct {p0, v2, v8, v9, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result v8

    if-gez v8, :cond_4

    .line 9
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v2, "init failed! #7"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_4
    const/16 v8, 0x2518

    const/16 v9, 0xc3

    .line 10
    invoke-direct {p0, v2, v8, v9, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result v8

    if-gez v8, :cond_5

    .line 11
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v2, "init failed! #8"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_5
    new-array v0, v0, [I

    .line 12
    fill-array-data v0, :array_1

    const-string v8, "init #9"

    invoke-direct {p0, v8, v5, v6, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->O(Ljava/lang/String;II[I)I

    move-result v0

    if-ne v0, v1, :cond_6

    return v1

    .line 13
    :cond_6
    invoke-direct {p0, v2, v4, v7, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result v0

    if-gez v0, :cond_7

    .line 14
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v2, "init failed! #10"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_7
    return v7

    :array_0
    .array-data 4
        0x9f
        0xee
    .end array-data

    :array_1
    .array-data 4
        0x9f
        0xee
    .end array-data
.end method

.method private R()Z
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->n:Landroid/hardware/usb/UsbInterface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v3, "Interface succesfully claimed"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v4, v0, -0x1

    if-gt v3, v4, :cond_2

    .line 4
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->n:Landroid/hardware/usb/UsbInterface;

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
    iput-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->o:Landroid/hardware/usb/UsbEndpoint;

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
    iput-object v4, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->p:Landroid/hardware/usb/UsbEndpoint;

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 11
    :cond_2
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->Q()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    return v2

    .line 12
    :cond_4
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v2, "Interface could not be claimed"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private S(II)I
    .locals 5

    const/16 v0, 0x9a

    const/16 v1, 0x1312

    const/4 v2, 0x0

    .line 1
    invoke-direct {p0, v0, v1, p1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result p1

    const/4 v1, -0x1

    if-gez p1, :cond_0

    return v1

    :cond_0
    const/16 p1, 0xf2c

    .line 2
    invoke-direct {p0, v0, p1, p2, v2}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result p1

    if-gez p1, :cond_1

    return v1

    :cond_1
    const/16 p1, 0x95

    const/16 p2, 0x706

    const/4 v3, 0x2

    new-array v3, v3, [I

    .line 3
    fill-array-data v3, :array_0

    const-string v4, "set_baud_rate"

    invoke-direct {p0, v4, p1, p2, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->O(Ljava/lang/String;II[I)I

    move-result p1

    if-ne p1, v1, :cond_2

    return v1

    :cond_2
    const/16 p1, 0x2727

    const/4 p2, 0x0

    .line 4
    invoke-direct {p0, v0, p1, p2, v2}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result p1

    if-gez p1, :cond_3

    return v1

    :cond_3
    return p2

    :array_0
    .array-data 4
        0x9f
        0xee
    .end array-data
.end method

.method private T(I)I
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    const-string v1, "set_flow_control"

    const/16 v2, 0x95

    const/16 v3, 0x706

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->O(Ljava/lang/String;II[I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x9a

    const/16 v2, 0x2727

    const/4 v3, 0x0

    .line 2
    invoke-direct {p0, v0, v2, p1, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result p1

    if-ne p1, v1, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x0

    return p1

    :array_0
    .array-data 4
        0x9f
        0xee
    .end array-data
.end method

.method private U(I)I
    .locals 6

    const/16 v0, 0x9a

    const/16 v1, 0x2518

    const/4 v2, 0x0

    .line 1
    invoke-direct {p0, v0, v1, p1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result p1

    const/4 v1, -0x1

    if-gez p1, :cond_0

    return v1

    :cond_0
    const/16 p1, 0x95

    const/16 v3, 0x706

    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 2
    fill-array-data v4, :array_0

    const-string v5, "set_parity"

    invoke-direct {p0, v5, p1, v3, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->O(Ljava/lang/String;II[I)I

    move-result p1

    if-ne p1, v1, :cond_1

    return v1

    :cond_1
    const/16 p1, 0x2727

    const/4 v3, 0x0

    .line 3
    invoke-direct {p0, v0, p1, v3, v2}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result p1

    if-gez p1, :cond_2

    return v1

    :cond_2
    return v3

    nop

    :array_0
    .array-data 4
        0x9f
        0xee
    .end array-data
.end method

.method private V(III[B)I
    .locals 9

    if-eqz p4, :cond_0

    .line 1
    array-length v0, p4

    move v7, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v7, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v2, 0xc0

    const/4 v8, 0x0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    move-result p1

    return p1
.end method

.method private W(III[B)I
    .locals 9

    if-eqz p4, :cond_0

    .line 1
    array-length v0, p4

    move v7, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v7, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    const/16 v2, 0x40

    const/4 v8, 0x0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    move-result p1

    return p1
.end method

.method private X()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->q:Lcom/e39/ak/e39ibus/app/d3/b/c$b;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->q:Lcom/e39/ak/e39ibus/app/d3/b/c$b;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method private Y()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->q:Lcom/e39/ak/e39ibus/app/d3/b/c$b;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/a;->b()V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->q:Lcom/e39/ak/e39ibus/app/d3/b/c$b;

    :cond_0
    return-void
.end method

.method private Z()I
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->v:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->w:Z

    if-eqz v2, :cond_1

    const/16 v2, 0x40

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    or-int/2addr v0, v2

    const/4 v2, -0x1

    xor-int/2addr v0, v2

    const/4 v3, 0x0

    const/16 v4, 0xa4

    invoke-direct {p0, v4, v0, v1, v3}, Lcom/e39/ak/e39ibus/app/d3/b/c;->W(III[B)I

    move-result v0

    if-gez v0, :cond_2

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    const-string v1, "Failed to set handshake byte"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_2
    return v1
.end method


# virtual methods
.method public a(Lcom/e39/ak/e39ibus/app/d3/b/j$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->r:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    return-void
.end method

.method public b(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->v:Z

    .line 2
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->Z()I

    return-void
.end method

.method public c(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->w:Z

    .line 2
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->Z()I

    return-void
.end method

.method public h()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->o()V

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->p()V

    .line 3
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->Y()V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->n:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v0, v1}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return-void
.end method

.method public q()Z
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->R()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/c/b;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/d3/c/b;-><init>()V

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->o:Landroid/hardware/usb/UsbEndpoint;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbRequest;->initialize(Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)Z

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->s()V

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->t()V

    .line 6
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->P()V

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->p:Landroid/hardware/usb/UsbEndpoint;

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
    .locals 5

    const/16 v0, 0x12c

    const-string v1, "SetBaudRate failed!"

    const/4 v2, -0x1

    if-gt p1, v0, :cond_0

    const p1, 0xd980

    const/16 v0, 0xeb

    .line 1
    invoke-direct {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_0
    const/16 v3, 0x258

    if-le p1, v0, :cond_1

    if-gt p1, v3, :cond_1

    const/16 p1, 0x6481

    const/16 v0, 0x76

    .line 3
    invoke-direct {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_1
    const/16 v0, 0x4b0

    if-le p1, v3, :cond_2

    if-gt p1, v0, :cond_2

    const p1, 0xb281

    const/16 v0, 0x3b

    .line 5
    invoke-direct {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_2
    const/16 v3, 0x960

    if-le p1, v0, :cond_3

    if-gt p1, v3, :cond_3

    const p1, 0xd981

    const/16 v0, 0x1e

    .line 7
    invoke-direct {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 8
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_3
    const/16 v0, 0x12c0

    if-le p1, v3, :cond_4

    if-gt p1, v0, :cond_4

    const/16 p1, 0x6482

    const/16 v0, 0xf

    .line 9
    invoke-direct {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 10
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_4
    const/16 v3, 0x2580

    if-le p1, v0, :cond_5

    if-gt p1, v3, :cond_5

    const p1, 0xb282

    const/16 v0, 0x8

    .line 11
    invoke-direct {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 12
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_5
    const/16 v0, 0x4b00

    const/4 v4, 0x7

    if-le p1, v3, :cond_6

    if-gt p1, v0, :cond_6

    const p1, 0xd982

    .line 13
    invoke-direct {p0, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 14
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_6
    const v3, 0x9600

    if-le p1, v0, :cond_7

    if-gt p1, v3, :cond_7

    const/16 p1, 0x6483

    .line 15
    invoke-direct {p0, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 16
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_7
    const v0, 0xe100

    if-le p1, v3, :cond_8

    if-gt p1, v0, :cond_8

    const p1, 0x9883

    .line 17
    invoke-direct {p0, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 18
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_8
    const v3, 0x1c200

    if-le p1, v0, :cond_9

    if-gt p1, v3, :cond_9

    const p1, 0xcc83

    .line 19
    invoke-direct {p0, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 20
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_9
    const v0, 0x38400

    if-le p1, v3, :cond_a

    if-gt p1, v0, :cond_a

    const p1, 0xe683

    .line 21
    invoke-direct {p0, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 22
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_a
    const v3, 0x70800

    if-le p1, v0, :cond_b

    if-gt p1, v3, :cond_b

    const p1, 0xf383

    .line 23
    invoke-direct {p0, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 24
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_b
    if-le p1, v3, :cond_c

    const v0, 0xe1000

    if-gt p1, v0, :cond_c

    const p1, 0xf387

    .line 25
    invoke-direct {p0, p1, v4}, Lcom/e39/ak/e39ibus/app/d3/b/c;->S(II)I

    move-result p1

    if-ne p1, v2, :cond_c

    .line 26
    sget-object p1, Lcom/e39/ak/e39ibus/app/d3/b/c;->m:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_0
    return-void
.end method

.method public w(I)V
    .locals 0

    return-void
.end method

.method public x(I)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->t:Z

    .line 2
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->u:Z

    const/16 p1, 0x202

    .line 3
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->T(I)I

    .line 4
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->N()Z

    move-result p1

    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->y:Z

    .line 5
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->X()V

    goto :goto_0

    .line 6
    :cond_1
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->t:Z

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->u:Z

    const/16 p1, 0x101

    .line 8
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->T(I)I

    .line 9
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->M()Z

    move-result p1

    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->x:Z

    .line 10
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->X()V

    goto :goto_0

    .line 11
    :cond_2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->t:Z

    .line 12
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/c;->u:Z

    .line 13
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/d3/b/c;->T(I)I

    :goto_0
    return-void
.end method

.method public y(I)V
    .locals 1

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0xfb

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->U(I)I

    goto :goto_0

    :cond_1
    const/16 p1, 0xeb

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->U(I)I

    goto :goto_0

    :cond_2
    const/16 p1, 0xdb

    .line 3
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->U(I)I

    goto :goto_0

    :cond_3
    const/16 p1, 0xcb

    .line 4
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->U(I)I

    goto :goto_0

    :cond_4
    const/16 p1, 0xc3

    .line 5
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/c;->U(I)I

    :goto_0
    return-void
.end method

.method public z(I)V
    .locals 0

    return-void
.end method

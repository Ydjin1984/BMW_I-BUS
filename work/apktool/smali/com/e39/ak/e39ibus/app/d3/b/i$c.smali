.class public Lcom/e39/ak/e39ibus/app/d3/b/i$c;
.super Lcom/e39/ak/e39ibus/app/d3/b/a;
.source "UsbSerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d3/b/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "c"
.end annotation


# instance fields
.field private final e:Lcom/e39/ak/e39ibus/app/d3/b/i;

.field private f:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

.field private g:Landroid/hardware/usb/UsbRequest;

.field final synthetic h:Lcom/e39/ak/e39ibus/app/d3/b/i;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/i;Lcom/e39/ak/e39ibus/app/d3/b/i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/a;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->e:Lcom/e39/ak/e39ibus/app/d3/b/i;

    return-void
.end method

.method private d([B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->f:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/j$g;->a([B)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDeviceConnection;->requestWait()Landroid/hardware/usb/UsbRequest;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2
    invoke-virtual {v0}, Landroid/hardware/usb/UsbRequest;->getEndpoint()Landroid/hardware/usb/UsbEndpoint;

    move-result-object v1

    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    .line 3
    invoke-virtual {v0}, Landroid/hardware/usb/UsbRequest;->getEndpoint()Landroid/hardware/usb/UsbEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v0

    const/16 v1, 0x80

    if-ne v0, v1, :cond_2

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/g;->d()[B

    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/i;->d(Lcom/e39/ak/e39ibus/app/d3/b/i;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->e:Lcom/e39/ak/e39ibus/app/d3/b/i;

    check-cast v1, Lcom/e39/ak/e39ibus/app/d3/b/e;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/d3/b/e;->q:Lcom/e39/ak/e39ibus/app/d3/b/e$a;

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a([B)V

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/d3/b/g;->b()V

    .line 8
    array-length v1, v0

    if-le v1, v2, :cond_1

    .line 9
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->Q([B)[B

    move-result-object v0

    .line 10
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->d([B)V

    goto :goto_0

    .line 11
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/d3/b/g;->b()V

    .line 12
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->d([B)V

    .line 13
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->g:Landroid/hardware/usb/UsbRequest;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/d3/b/g;->f()Ljava/nio/ByteBuffer;

    move-result-object v1

    const/16 v2, 0x4000

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbRequest;->queue(Ljava/nio/ByteBuffer;I)Z

    :cond_2
    return-void
.end method

.method public c()Landroid/hardware/usb/UsbRequest;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->g:Landroid/hardware/usb/UsbRequest;

    return-object v0
.end method

.method public e(Lcom/e39/ak/e39ibus/app/d3/b/j$g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->f:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

    return-void
.end method

.method public f(Landroid/hardware/usb/UsbRequest;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->g:Landroid/hardware/usb/UsbRequest;

    return-void
.end method

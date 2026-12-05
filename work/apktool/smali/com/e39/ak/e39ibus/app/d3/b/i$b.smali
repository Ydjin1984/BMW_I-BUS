.class public Lcom/e39/ak/e39ibus/app/d3/b/i$b;
.super Lcom/e39/ak/e39ibus/app/d3/b/a;
.source "UsbSerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d3/b/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "b"
.end annotation


# instance fields
.field private final e:Lcom/e39/ak/e39ibus/app/d3/b/i;

.field private f:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

.field private g:Landroid/hardware/usb/UsbEndpoint;

.field final synthetic h:Lcom/e39/ak/e39ibus/app/d3/b/i;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/i;Lcom/e39/ak/e39ibus/app/d3/b/i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/a;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->e:Lcom/e39/ak/e39ibus/app/d3/b/i;

    return-void
.end method

.method private c([B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/j$g;->a([B)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->g:Landroid/hardware/usb/UsbEndpoint;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/d3/b/g;->c()[B

    move-result-object v2

    const/16 v4, 0x4000

    invoke-virtual {v3, v0, v2, v4, v1}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v1

    :cond_0
    if-lez v1, :cond_2

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/g;->e(I)[B

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->h:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/i;->d(Lcom/e39/ak/e39ibus/app/d3/b/i;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->e:Lcom/e39/ak/e39ibus/app/d3/b/i;

    check-cast v1, Lcom/e39/ak/e39ibus/app/d3/b/e;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/d3/b/e;->q:Lcom/e39/ak/e39ibus/app/d3/b/e$a;

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/e$a;->a([B)V

    .line 6
    array-length v1, v0

    const/4 v2, 0x2

    if-le v1, v2, :cond_2

    .line 7
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d3/b/e;->Q([B)[B

    move-result-object v0

    .line 8
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->c([B)V

    goto :goto_0

    .line 9
    :cond_1
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->c([B)V

    :cond_2
    :goto_0
    return-void
.end method

.method public d(Lcom/e39/ak/e39ibus/app/d3/b/j$g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->f:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

    return-void
.end method

.method public e(Landroid/hardware/usb/UsbEndpoint;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->g:Landroid/hardware/usb/UsbEndpoint;

    return-void
.end method

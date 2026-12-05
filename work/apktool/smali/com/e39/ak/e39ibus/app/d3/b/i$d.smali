.class Lcom/e39/ak/e39ibus/app/d3/b/i$d;
.super Lcom/e39/ak/e39ibus/app/d3/b/a;
.source "UsbSerialDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d3/b/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "d"
.end annotation


# instance fields
.field private e:Landroid/hardware/usb/UsbEndpoint;

.field final synthetic f:Lcom/e39/ak/e39ibus/app/d3/b/i;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->f:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/a;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/d3/b/i;Lcom/e39/ak/e39ibus/app/d3/b/i$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/i$d;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/i;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->f:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/g;->g()[B

    move-result-object v0

    .line 2
    array-length v1, v0

    if-lez v1, :cond_1

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->f:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->e:Landroid/hardware/usb/UsbEndpoint;

    array-length v3, v0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->f:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/i;->e(Lcom/e39/ak/e39ibus/app/d3/b/i;)I

    move-result v2

    if-ne v2, v1, :cond_0

    const-string v1, "UsbSerialDevice"

    const-string v2, "connection lost, try reconnect"

    .line 5
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->f:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/b/i;->g(Lcom/e39/ak/e39ibus/app/d3/b/i;)Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 7
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.e39.ak.e39ibus.app.usbservice.FIND_DEVICE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    const-string v3, "reconnect"

    .line 8
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 9
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->f:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/d3/b/i;->g(Lcom/e39/ak/e39ibus/app/d3/b/i;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 10
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->f:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-static {v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->f(Lcom/e39/ak/e39ibus/app/d3/b/i;I)I

    :cond_1
    return-void
.end method

.method public c(Landroid/hardware/usb/UsbEndpoint;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->e:Landroid/hardware/usb/UsbEndpoint;

    return-void
.end method

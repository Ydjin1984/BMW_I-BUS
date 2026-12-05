.class public abstract Lcom/e39/ak/e39ibus/app/d3/b/i;
.super Ljava/lang/Object;
.source "UsbSerialDevice.java"

# interfaces
.implements Lcom/e39/ak/e39ibus/app/d3/b/j;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/d3/b/i$b;,
        Lcom/e39/ak/e39ibus/app/d3/b/i$d;,
        Lcom/e39/ak/e39ibus/app/d3/b/i$c;
    }
.end annotation


# static fields
.field static final a:Z


# instance fields
.field protected final b:Landroid/hardware/usb/UsbDevice;

.field protected c:Landroid/hardware/usb/UsbDeviceConnection;

.field protected d:Lcom/e39/ak/e39ibus/app/d3/b/g;

.field protected e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

.field protected f:Lcom/e39/ak/e39ibus/app/d3/b/i$d;

.field protected g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

.field protected h:Z

.field protected i:Z

.field private j:Ljava/lang/String;

.field private k:I

.field private l:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->a:Z

    return-void
.end method

.method public constructor <init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->j:Ljava/lang/String;

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->k:I

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->b:Landroid/hardware/usb/UsbDevice;

    .line 5
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->c:Landroid/hardware/usb/UsbDeviceConnection;

    const/4 p1, 0x1

    .line 6
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->h:Z

    .line 7
    new-instance p1, Lcom/e39/ak/e39ibus/app/d3/b/g;

    sget-boolean p2, Lcom/e39/ak/e39ibus/app/d3/b/i;->a:Z

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/g;-><init>(Z)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    return-void
.end method

.method static synthetic d(Lcom/e39/ak/e39ibus/app/d3/b/i;)Z
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->l()Z

    move-result p0

    return p0
.end method

.method static synthetic e(Lcom/e39/ak/e39ibus/app/d3/b/i;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->k:I

    return p0
.end method

.method static synthetic f(Lcom/e39/ak/e39ibus/app/d3/b/i;I)I
    .locals 0

    .line 1
    iput p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->k:I

    return p1
.end method

.method static synthetic g(Lcom/e39/ak/e39ibus/app/d3/b/i;)Landroid/content/Context;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->l:Landroid/content/Context;

    return-object p0
.end method

.method public static i(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;)Lcom/e39/ak/e39ibus/app/d3/b/i;
    .locals 1

    const/4 v0, -0x1

    .line 1
    invoke-static {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->j(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)Lcom/e39/ak/e39ibus/app/d3/b/i;

    move-result-object p0

    return-object p0
.end method

.method public static j(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)Lcom/e39/ak/e39ibus/app/d3/b/i;
    .locals 4

    const/4 v0, 0x0

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v1

    .line 2
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v2

    .line 3
    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/a/c;->a(II)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 4
    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/b/e;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/e;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V

    return-object v1

    .line 5
    :cond_0
    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/a/b;->a(II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 6
    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/b/d;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/d;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V

    return-object v1

    .line 7
    :cond_1
    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/a/d;->a(II)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 8
    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/b/f;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/f;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V

    return-object v1

    .line 9
    :cond_2
    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/a/a;->a(II)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 10
    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/b/c;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/c;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V

    return-object v1

    .line 11
    :cond_3
    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->k(Landroid/hardware/usb/UsbDevice;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 12
    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/b/b;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/b;-><init>(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    :cond_4
    return-object v0
.end method

.method public static k(Landroid/hardware/usb/UsbDevice;)Z
    .locals 7

    .line 1
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    add-int/lit8 v4, v0, -0x1

    if-gt v2, v4, :cond_1

    .line 2
    invoke-virtual {p0, v2}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v4

    .line 3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "usbInterface"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-virtual {v4}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_0

    const-string p0, "isCDC"

    .line 5
    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private l()Z
    .locals 1

    .line 1
    instance-of v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/e;

    return v0
.end method

.method public static n(Landroid/hardware/usb/UsbDevice;)Z
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v1

    .line 3
    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/a/c;->a(II)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    return v3

    .line 4
    :cond_0
    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/a/b;->a(II)Z

    move-result v2

    if-eqz v2, :cond_1

    return v3

    .line 5
    :cond_1
    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/a/d;->a(II)Z

    move-result v2

    if-eqz v2, :cond_2

    return v3

    .line 6
    :cond_2
    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/d3/a/a;->a(II)Z

    move-result v0

    if-eqz v0, :cond_3

    return v3

    .line 7
    :cond_3
    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->k(Landroid/hardware/usb/UsbDevice;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v3

    :cond_4
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method protected A(Landroid/hardware/usb/UsbRequest;Landroid/hardware/usb/UsbEndpoint;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->f:Lcom/e39/ak/e39ibus/app/d3/b/i$d;

    invoke-virtual {v0, p2}, Lcom/e39/ak/e39ibus/app/d3/b/i$d;->c(Landroid/hardware/usb/UsbEndpoint;)V

    .line 2
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/d3/b/i;->a:Z

    if-eqz p2, :cond_0

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->f(Landroid/hardware/usb/UsbRequest;)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    invoke-virtual {p1}, Landroid/hardware/usb/UsbRequest;->getEndpoint()Landroid/hardware/usb/UsbEndpoint;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->e(Landroid/hardware/usb/UsbEndpoint;)V

    :goto_0
    return-void
.end method

.method public B([B)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->h:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/g;->h([B)V

    :cond_0
    return-void
.end method

.method public abstract h()V
.end method

.method public m()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->i:Z

    return v0
.end method

.method protected o()V
    .locals 3

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    if-eqz v2, :cond_0

    .line 2
    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/d3/b/a;->b()V

    .line 3
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/a;->b()V

    .line 6
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    :cond_1
    :goto_0
    return-void
.end method

.method protected p()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->f:Lcom/e39/ak/e39ibus/app/d3/b/i$d;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/a;->b()V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->f:Lcom/e39/ak/e39ibus/app/d3/b/i$d;

    :cond_0
    return-void
.end method

.method public abstract q()Z
.end method

.method public r(Lcom/e39/ak/e39ibus/app/d3/b/j$g;)I
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->h:Z

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 2
    :cond_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->a:Z

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    if-eqz v0, :cond_2

    .line 4
    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->e(Lcom/e39/ak/e39ibus/app/d3/b/j$g;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/d3/b/i$c;->c()Landroid/hardware/usb/UsbRequest;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->d:Lcom/e39/ak/e39ibus/app/d3/b/g;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/g;->f()Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, 0x4000

    invoke-virtual {p1, v0, v1}, Landroid/hardware/usb/UsbRequest;->queue(Ljava/nio/ByteBuffer;I)Z

    goto :goto_0

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/d3/b/i$b;->d(Lcom/e39/ak/e39ibus/app/d3/b/j$g;)V

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method protected s()V
    .locals 2

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/d3/b/i;->a:Z

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    if-nez v1, :cond_0

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    invoke-direct {v0, p0, p0}, Lcom/e39/ak/e39ibus/app/d3/b/i$c;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/i;Lcom/e39/ak/e39ibus/app/d3/b/i;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    .line 3
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->e:Lcom/e39/ak/e39ibus/app/d3/b/i$c;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    if-nez v0, :cond_1

    .line 6
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    invoke-direct {v0, p0, p0}, Lcom/e39/ak/e39ibus/app/d3/b/i$b;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/i;Lcom/e39/ak/e39ibus/app/d3/b/i;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    .line 7
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 8
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->g:Lcom/e39/ak/e39ibus/app/d3/b/i$b;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    return-void
.end method

.method protected t()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->f:Lcom/e39/ak/e39ibus/app/d3/b/i$d;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/d3/b/i$d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/e39/ak/e39ibus/app/d3/b/i$d;-><init>(Lcom/e39/ak/e39ibus/app/d3/b/i;Lcom/e39/ak/e39ibus/app/d3/b/i$a;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->f:Lcom/e39/ak/e39ibus/app/d3/b/i$d;

    .line 3
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->f:Lcom/e39/ak/e39ibus/app/d3/b/i$d;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract u(I)V
.end method

.method public v(Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d3/b/i;->l:Landroid/content/Context;

    return-void
.end method

.method public abstract w(I)V
.end method

.method public abstract x(I)V
.end method

.method public abstract y(I)V
.end method

.method public abstract z(I)V
.end method

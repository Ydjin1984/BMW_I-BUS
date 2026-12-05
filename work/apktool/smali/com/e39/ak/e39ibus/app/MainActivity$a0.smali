.class Lcom/e39/ak/e39ibus/app/MainActivity$a0;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a0;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a0;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->X(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/UsbService;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a0;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    check-cast p2, Lcom/e39/ak/e39ibus/app/UsbService$i;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/UsbService$i;->a()Lcom/e39/ak/e39ibus/app/UsbService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/MainActivity;->Y(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/UsbService;)Lcom/e39/ak/e39ibus/app/UsbService;

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a0;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->X(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/UsbService;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a0;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/MainActivity;->Z(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/MainActivity$h0;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->u(Landroid/os/Handler;)V

    :cond_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a0;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->Y(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/UsbService;)Lcom/e39/ak/e39ibus/app/UsbService;

    return-void
.end method

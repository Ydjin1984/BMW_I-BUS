.class public Lcom/e39/ak/e39ibus/app/c3;
.super Landroid/content/BroadcastReceiver;
.source "USBReadyReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "com.e39.ak.e39ibus.app..connectivityservices.USB_READY_V7"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c3$a;

    invoke-direct {v0, p0, p1}, Lcom/e39/ak/e39ibus/app/c3$a;-><init>(Lcom/e39/ak/e39ibus/app/c3;Landroid/content/Context;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

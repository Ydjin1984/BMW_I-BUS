.class Lcom/e39/ak/e39ibus/app/c3$a;
.super Ljava/lang/Object;
.source "USBReadyReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c3;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/c3;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c3;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c3$a;->c:Lcom/e39/ak/e39ibus/app/c3;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c3$a;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-wide/16 v0, 0x1f4

    .line 1
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 3
    :goto_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->T:Z

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 6
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->w()V

    const-wide/16 v0, 0x64

    .line 7
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 8
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 9
    :goto_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->z()V

    .line 10
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 12
    :goto_2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->p()V

    .line 13
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.e39.ak.e39ibus.app..connectivityservices.USB_READY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c3$a;->b:Landroid/content/Context;

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    return-void
.end method

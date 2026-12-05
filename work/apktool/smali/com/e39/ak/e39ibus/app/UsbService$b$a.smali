.class Lcom/e39/ak/e39ibus/app/UsbService$b$a;
.super Ljava/lang/Object;
.source "UsbService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/UsbService$b;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Landroid/content/Context;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/UsbService$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService$b;Landroid/content/Intent;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e5ba438230125L    # 3.7257533605326493E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-wide v2, 0x2d5e5b8238230125L    # 3.7256896897342254E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_6

    if-eqz v0, :cond_0

    .line 3
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->d(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbManager;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->a(Lcom/e39/ak/e39ibus/app/UsbService;Landroid/hardware/usb/UsbDeviceConnection;)Landroid/hardware/usb/UsbDeviceConnection;

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$g;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService$g;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;Lcom/e39/ak/e39ibus/app/UsbService$a;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_6

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 5
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_6

    .line 6
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e5a7738230125L    # 3.7251896866995443E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->c:Landroid/content/Context;

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_6

    .line 8
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5e5a3638230125L    # 3.7250679631143223E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_6

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    .line 9
    :try_start_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e5a0438230125L    # 3.7249743295872285E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 10
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    if-nez v0, :cond_18

    .line 11
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->h()V

    .line 12
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    .line 13
    invoke-static {}, Lcom/e39/ak/e39ibus/app/UsbService;->e()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 14
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->C:Z

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->g(Lcom/e39/ak/e39ibus/app/UsbService;)V

    goto/16 :goto_6

    .line 16
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e5af738230125L    # 3.7254293885289046E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 17
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-wide v4, v0, Lcom/e39/ak/e39ibus/app/UsbService;->U:J

    const-wide/16 v6, 0x1388

    add-long/2addr v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-gez v0, :cond_18

    .line 18
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->h()V

    .line 19
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    .line 20
    invoke-static {}, Lcom/e39/ak/e39ibus/app/UsbService;->e()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 21
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->C:Z

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/e39/ak/e39ibus/app/UsbService;->U:J

    .line 23
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->d(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v3

    invoke-virtual {v3}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/usb/UsbDevice;

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->c(Lcom/e39/ak/e39ibus/app/UsbService;Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDevice;

    .line 24
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->d(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbManager;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->a(Lcom/e39/ak/e39ibus/app/UsbService;Landroid/hardware/usb/UsbDeviceConnection;)Landroid/hardware/usb/UsbDeviceConnection;

    .line 25
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$g;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService$g;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;Lcom/e39/ak/e39ibus/app/UsbService$a;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto/16 :goto_6

    .line 26
    :cond_3
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->m()Z

    move-result v0

    if-nez v0, :cond_4

    .line 27
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    if-nez v1, :cond_18

    .line 28
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->g(Lcom/e39/ak/e39ibus/app/UsbService;)V

    goto/16 :goto_6

    .line 29
    :cond_4
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_6

    goto/16 :goto_6

    :catch_2
    move-exception v0

    .line 30
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 31
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    if-nez v1, :cond_18

    .line 32
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->g(Lcom/e39/ak/e39ibus/app/UsbService;)V

    goto/16 :goto_6

    .line 33
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5e5ae938230125L    # 3.7254031711413183E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_6

    const/16 v1, 0x1a

    const v4, 0x7f12043f

    if-eqz v0, :cond_a

    .line 34
    :try_start_5
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz v0, :cond_6

    .line 35
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 36
    :cond_6
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz v0, :cond_7

    .line 37
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    .line 38
    :cond_7
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_8

    .line 39
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->h()V

    .line 40
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v0}, Landroid/app/Service;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V

    .line 41
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_9

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    const v1, 0x7f120335

    invoke-virtual {v0, v1}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->h(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    .line 43
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    const-wide v4, 0x2d5e5abc38230125L    # 3.725318900966934E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 44
    invoke-virtual {v1, v3, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_1

    .line 45
    :cond_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->X:Lcom/e39/ak/e39ibus/app/d1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d1;->b()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_6

    goto :goto_1

    :catch_3
    move-exception v0

    .line 46
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 47
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->c:Landroid/content/Context;

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-wide v3, 0x2d5e5ab338230125L    # 3.725302046932057E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 48
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    goto/16 :goto_6

    .line 49
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5e597c38230125L    # 3.7247196463935332E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 50
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    if-nez v1, :cond_b

    .line 51
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->g(Lcom/e39/ak/e39ibus/app/UsbService;)V

    .line 52
    :cond_b
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 53
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 54
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 55
    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 56
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 57
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e594c38230125L    # 3.724629758207523E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v4, :cond_c

    .line 58
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 59
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e593938230125L    # 3.7245941774672275E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e593a38230125L    # 3.7245960501377693E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e593738230125L    # 3.7245904321261437E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_d
    const-wide v1, 0x2d5e593138230125L    # 3.7245791961028925E-90

    .line 60
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_6

    .line 61
    :cond_e
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5e592438230125L    # 3.724554851385848E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_6

    if-eqz v0, :cond_15

    .line 62
    :try_start_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 63
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->d(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_10

    .line 65
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 66
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v6

    invoke-virtual {v6}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v7

    if-ne v6, v7, :cond_f

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v6

    invoke-virtual {v6}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v5}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v5
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_7} :catch_6

    if-ne v6, v5, :cond_f

    const/4 v0, 0x1

    goto :goto_3

    :catch_4
    move-exception v0

    .line 67
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catch Ljava/lang/Error; {:try_start_8 .. :try_end_8} :catch_6

    :cond_10
    const/4 v0, 0x0

    :goto_3
    if-nez v0, :cond_18

    .line 68
    :try_start_9
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz v0, :cond_11

    .line 69
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 70
    :cond_11
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz v0, :cond_12

    .line 71
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    .line 72
    :cond_12
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_13

    .line 73
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->h()V

    .line 74
    :cond_13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v0}, Landroid/app/Service;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V

    .line 75
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_14

    .line 76
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v0, v4}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->h(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    const-wide v4, 0x2d5e59f438230125L    # 3.7249443668585584E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 78
    invoke-virtual {v1, v3, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_4

    .line 79
    :cond_14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->d:Lcom/e39/ak/e39ibus/app/UsbService$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$b;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->X:Lcom/e39/ak/e39ibus/app/d1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d1;->b()V

    .line 80
    :goto_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->c:Landroid/content/Context;

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-wide v3, 0x2d5e59eb38230125L    # 3.7249275128236816E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5
    .catch Ljava/lang/Error; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_5

    :catch_5
    move-exception v0

    .line 81
    :try_start_a
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 82
    :goto_5
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    goto/16 :goto_6

    .line 83
    :cond_15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5e59b438230125L    # 3.7248245159438783E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 84
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_18

    .line 85
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-interface {v0, v3}, Lcom/e39/ak/e39ibus/app/d3/b/j;->c(Z)V

    goto :goto_6

    .line 86
    :cond_16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5e598938230125L    # 3.7247439911105776E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 87
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_18

    .line 88
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-interface {v0, v2}, Lcom/e39/ak/e39ibus/app/d3/b/j;->c(Z)V

    goto :goto_6

    .line 89
    :cond_17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5e586338230125L    # 3.724193425971266E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-wide v0, 0x2d5e584338230125L    # 3.7241335005139258E-90

    .line 90
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e583438230125L    # 3.7241054104557976E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->c:Landroid/content/Context;

    const-class v2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 92
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 93
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$b$a;->c:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6
    .catch Ljava/lang/Error; {:try_start_a .. :try_end_a} :catch_6

    :catch_6
    :cond_18
    :goto_6
    return-void
.end method

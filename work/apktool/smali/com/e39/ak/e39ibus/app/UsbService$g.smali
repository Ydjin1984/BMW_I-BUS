.class Lcom/e39/ak/e39ibus/app/UsbService$g;
.super Ljava/lang/Thread;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/UsbService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "g"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/UsbService;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;Lcom/e39/ak/e39ibus/app/UsbService$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/UsbService$g;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->m()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v0

    const/16 v1, 0x1a86

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_7

    .line 3
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    const-wide v0, 0x2d5e589338230125L    # 3.724283314157276E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e588438230125L    # 3.7242552240991478E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v4

    invoke-virtual {v4}, Landroid/hardware/usb/UsbDevice;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x0

    const/4 v4, 0x0

    .line 5
    :cond_0
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    if-eqz v5, :cond_3

    const-wide/16 v5, 0x1f4

    add-long/2addr v5, v0

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-gez v9, :cond_1

    .line 7
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/t1/c;->g:Z

    const-wide v0, 0x2d5e5f7b38230125L    # 3.7275941956753142E-90

    .line 8
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5e5f6c38230125L    # 3.727566105617186E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 10
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-int/lit8 v4, v4, 0x1

    :cond_1
    const/4 v5, 0x3

    if-ne v4, v5, :cond_2

    goto :goto_0

    .line 12
    :cond_2
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    if-nez v5, :cond_0

    .line 13
    :cond_3
    :goto_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    if-eqz v0, :cond_5

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->B0:Z

    if-eqz v1, :cond_6

    .line 15
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->C0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v3, :cond_6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService;->C0:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eq v0, v1, :cond_6

    .line 16
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->h()V

    .line 17
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->C0:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbDevice;

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->c(Lcom/e39/ak/e39ibus/app/UsbService;Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDevice;

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->d(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbManager;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_5

    if-eqz v0, :cond_4

    .line 20
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->d(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbManager;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->a(Lcom/e39/ak/e39ibus/app/UsbService;Landroid/hardware/usb/UsbDeviceConnection;)Landroid/hardware/usb/UsbDeviceConnection;

    .line 21
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$g;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService$g;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 22
    :goto_1
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_2

    .line 23
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->j(Lcom/e39/ak/e39ibus/app/UsbService;)V

    goto :goto_2

    .line 24
    :cond_5
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->g:Z

    .line 25
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/t1/c;->K(Z)V

    .line 26
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5e5f6538230125L    # 3.727552996923393E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    .line 27
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v0

    const/16 v1, 0x10c4

    if-ne v0, v1, :cond_8

    .line 28
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    .line 29
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5e5f6038230125L    # 3.7275436335706836E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_5

    .line 30
    :cond_8
    :goto_3
    :try_start_3
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v0, :cond_9

    .line 31
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e5f5f38230125L    # 3.7275417609001417E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 32
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->i(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_4

    .line 33
    :cond_9
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e5f2138230125L    # 3.7274256553265453E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 34
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->i(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_4

    :catch_2
    move-exception v0

    .line 35
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 36
    :goto_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_5

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_a

    .line 37
    :try_start_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->X:Lcom/e39/ak/e39ibus/app/d1;

    if-eqz v1, :cond_b

    .line 38
    new-instance v1, Lcom/e39/ak/e39ibus/app/d1;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v2}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/d1;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->X:Lcom/e39/ak/e39ibus/app/d1;

    .line 39
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->X:Lcom/e39/ak/e39ibus/app/d1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d1;->a()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_3
    move-exception v0

    .line 40
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_5

    .line 41
    :cond_a
    :try_start_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    const v1, 0x7f120095

    invoke-virtual {v0, v1}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->h(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    .line 42
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    const-wide v4, 0x2d5e5fee38230125L    # 3.72780955278763E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_b

    if-eqz v0, :cond_b

    .line 43
    invoke-virtual {v1, v3, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_5

    :catch_4
    move-exception v0

    .line 44
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 45
    :cond_b
    :goto_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$g;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    const v1, 0x7f12043e

    invoke-virtual {v0, v1}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Error; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_6

    :catch_5
    move-exception v0

    .line 46
    invoke-virtual {v0}, Ljava/lang/Error;->printStackTrace()V

    :cond_c
    :goto_6
    return-void
.end method

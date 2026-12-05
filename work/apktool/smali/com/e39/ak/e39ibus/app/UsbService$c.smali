.class Lcom/e39/ak/e39ibus/app/UsbService$c;
.super Ljava/lang/Object;
.source "UsbService.java"

# interfaces
.implements Lcom/e39/ak/e39ibus/app/d3/b/j$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/UsbService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/UsbService;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$c;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a([B)V
    .locals 5

    .line 1
    array-length v0, p1

    if-lez v0, :cond_3

    .line 2
    :try_start_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 3
    aget-byte v0, p1, v1

    const/16 v2, -0x56

    if-ne v0, v2, :cond_0

    array-length v0, p1

    const/4 v2, 0x3

    if-le v0, v2, :cond_0

    const/4 v0, 0x1

    .line 4
    aget-byte v0, p1, v0

    if-ne v0, v2, :cond_2

    .line 5
    aget-byte v0, p1, v2

    sput-byte v0, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    const-wide v2, 0x2d5e582e38230125L    # 3.7240941744325463E-90

    .line 6
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e582338230125L    # 3.7240735750565857E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-byte v3, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e581138230125L    # 3.724039866986832E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/UsbService;->k([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-wide v2, 0x2d5e580a38230125L    # 3.7240267582930388E-90

    .line 7
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e58ff38230125L    # 3.7244855625757986E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/UsbService;->k([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 8
    :cond_1
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 9
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 10
    sget-object p1, Lcom/e39/ak/e39ibus/app/UsbService;->H:Landroid/os/Handler;

    if-eqz p1, :cond_2

    .line 11
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 12
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$c;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const v2, 0x7f1204ce

    invoke-virtual {p1, v2}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x2d5e58eb38230125L    # 3.724448109164961E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_3

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/e39/ak/e39ibus/app/UsbService;->K:J

    .line 14
    sget-object p1, Lcom/e39/ak/e39ibus/app/UsbService;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    const-wide v0, 0x2d5e58e538230125L    # 3.72443687314171E-90

    .line 15
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e58de38230125L    # 3.7244237644479167E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

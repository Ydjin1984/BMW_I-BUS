.class Lcom/e39/ak/e39ibus/app/UsbService$h$a;
.super Landroid/os/Handler;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/UsbService$h;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/UsbService$h;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService$h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 9

    .line 1
    sget-wide v0, Lcom/e39/ak/e39ibus/app/UsbService;->J:J

    const-wide/16 v2, 0x32

    add-long/2addr v0, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v0, v2

    if-gez v6, :cond_2

    .line 2
    sput-byte v5, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    const-wide v0, 0x2d5e5fdd38230125L    # 3.727777717388418E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e5fd638230125L    # 3.727764608694625E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5e5fc638230125L    # 3.727734645965955E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const-wide v6, 0x2d5e5fb638230125L    # 3.727704683237285E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    add-int/2addr v2, v4

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/m1/a;->e0:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/e39/ak/e39ibus/app/m1/a;->f0:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/e39/ak/e39ibus/app/m1/a;->d0:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5e5fa638230125L    # 3.727674720508615E-90

    .line 8
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e5f9a38230125L    # 3.7276522484621124E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->i(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 10
    :cond_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 11
    :cond_1
    sput v5, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    .line 12
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/e39/ak/e39ibus/app/UsbService;->J:J

    .line 13
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, [B

    array-length v1, v1

    const/4 v2, 0x3

    const/4 v3, 0x2

    if-le v1, v2, :cond_4

    check-cast v0, [B

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->Q([B)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, [B

    array-length v1, v1

    check-cast v0, [B

    aget-byte v0, v0, v4

    add-int/2addr v0, v3

    if-ne v1, v0, :cond_4

    .line 14
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_3

    const-wide v0, 0x2d5e5f8838230125L    # 3.7276185403923586E-90

    .line 15
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e5e7d38230125L    # 3.7271185373576775E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5e5e6e38230125L    # 3.7270904472995494E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const-wide v6, 0x2d5e5e5e38230125L    # 3.7270604845708793E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    add-int/2addr v2, v4

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 17
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 18
    sput-byte v5, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    .line 19
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/e39/ak/e39ibus/app/m1/a;->d0:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5e5e4e38230125L    # 3.7270305218422093E-90

    .line 20
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e5e4238230125L    # 3.7270080497957068E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 21
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->i(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 22
    :cond_3
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [B

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/UsbService;->k([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/UsbService;->r()V

    goto/16 :goto_2

    :cond_4
    new-array v0, v4, [B

    .line 24
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [B

    sput-object p1, Lcom/e39/ak/e39ibus/app/UsbService;->I:[B

    const/4 p1, 0x0

    .line 25
    :goto_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->I:[B

    array-length v2, v1

    if-ge p1, v2, :cond_8

    .line 26
    aget-byte v1, v1, p1

    aput-byte v1, v0, v5

    .line 27
    sget v1, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    add-int/2addr v1, v4

    sput v1, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    if-ne v1, v3, :cond_5

    .line 28
    aget-byte v1, v0, v5

    add-int/2addr v1, v3

    sput v1, Lcom/e39/ak/e39ibus/app/UsbService;->F:I

    if-nez v1, :cond_5

    .line 29
    sput v5, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    const-wide v1, 0x2d5e5e3138230125L    # 3.726976214396495E-90

    .line 30
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e5e2a38230125L    # 3.7269631057027017E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-wide v6, 0x2d5e5e1b38230125L    # 3.7269350156445736E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const-wide v7, 0x2d5e5e0b38230125L    # 3.7269050529159035E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    add-int/2addr v6, v4

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 32
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 33
    sput-byte v5, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    .line 34
    new-instance v1, Landroid/content/Intent;

    sget-object v2, Lcom/e39/ak/e39ibus/app/m1/a;->d0:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v6, 0x2d5e5efb38230125L    # 3.727354493845954E-90

    .line 35
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5e5eef38230125L    # 3.7273320217994515E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 36
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/UsbService;->i(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v2

    invoke-virtual {v2, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 37
    :cond_5
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->k([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    sget-byte v1, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    aget-byte v2, v0, v5

    if-ne v1, v2, :cond_6

    sget v1, Lcom/e39/ak/e39ibus/app/UsbService;->F:I

    sget v2, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    if-ne v1, v2, :cond_6

    .line 39
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->r()V

    .line 40
    sput-byte v5, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    .line 41
    sput v5, Lcom/e39/ak/e39ibus/app/UsbService;->F:I

    .line 42
    sput v5, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    goto/16 :goto_1

    .line 43
    :cond_6
    sget v1, Lcom/e39/ak/e39ibus/app/UsbService;->F:I

    sget v2, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    if-ne v1, v2, :cond_7

    .line 44
    sput v5, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    .line 45
    sput v5, Lcom/e39/ak/e39ibus/app/UsbService;->F:I

    const-wide v1, 0x2d5e5ee238230125L    # 3.727307677082407E-90

    .line 46
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e5ed738230125L    # 3.7272870777064464E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-wide v6, 0x2d5e5ec638230125L    # 3.7272552423072345E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const-wide v7, 0x2d5e5eb638230125L    # 3.7272252795785645E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    add-int/2addr v6, v4

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 48
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 49
    sput-byte v5, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    .line 50
    new-instance v1, Landroid/content/Intent;

    sget-object v2, Lcom/e39/ak/e39ibus/app/m1/a;->d0:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v6, 0x2d5e5ea638230125L    # 3.7271953168498945E-90

    .line 51
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5e5e9a38230125L    # 3.727172844803392E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 52
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;->a:Lcom/e39/ak/e39ibus/app/UsbService$h;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/UsbService;->i(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v2

    invoke-virtual {v2, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 53
    :cond_7
    sget-byte v1, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    aget-byte v2, v0, v5

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->l(BB)B

    move-result v1

    sput-byte v1, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    .line 54
    aget-byte v1, v0, v5

    sput-byte v1, Lcom/e39/ak/e39ibus/app/UsbService;->D:B

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_0

    :cond_8
    :goto_2
    return-void
.end method

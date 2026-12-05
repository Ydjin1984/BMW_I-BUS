.class Lcom/e39/ak/e39ibus/app/UsbService$a;
.super Ljava/util/TimerTask;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/UsbService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/UsbService;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->l0:Z

    if-eqz v0, :cond_0

    const-wide v0, 0x2d5e4fa238230125L    # 3.7199967712869197E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->l0:Z

    goto :goto_0

    :cond_0
    const-wide v0, 0x2d5e518c38230125L    # 3.7209143798524394E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->l0:Z

    .line 6
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5e5b2338230125L    # 3.725511786032747E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5e5bf738230125L    # 3.725908792187625E-90

    .line 7
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v0, v1}, Landroid/app/Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 9
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e5bee38230125L    # 3.725891938152748E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-wide v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->m0:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->m0:J

    const-wide v1, 0x2d5e5bcc38230125L    # 3.7258282673543243E-90

    .line 11
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e5bca38230125L    # 3.7258245220132406E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-wide v3, v3, Lcom/e39/ak/e39ibus/app/UsbService;->m0:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v1, 0x2d5e5bb938230125L    # 3.7257926866140287E-90

    .line 12
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e5bb138230125L    # 3.7257777052496937E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-wide v3, v3, Lcom/e39/ak/e39ibus/app/UsbService;->m0:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 13
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$a;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-virtual {v1, v0}, Landroid/app/Service;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

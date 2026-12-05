.class Lcom/e39/ak/e39ibus/app/UsbService$e;
.super Ljava/lang/Object;
.source "UsbService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/UsbService;->onCreate()V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$e;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$e;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const v2, 0x7f120172

    invoke-virtual {v0, v2}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$e;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->A0:Lcom/e39/ak/e39ibus/app/u0;

    if-nez v1, :cond_0

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/u0;

    invoke-virtual {v0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/u0;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/UsbService;->A0:Lcom/e39/ak/e39ibus/app/u0;

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$e;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->A0:Lcom/e39/ak/e39ibus/app/u0;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/u0;->b:Ljava/lang/Process;

    if-nez v1, :cond_1

    .line 5
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/u0;->c()V

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$e;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->A0:Lcom/e39/ak/e39ibus/app/u0;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/u0;->c:Z

    if-nez v0, :cond_3

    const-wide v0, 0x2d5e58ce38230125L    # 3.7243938017192466E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e58c738230125L    # 3.7243806930254535E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$e;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->A0:Lcom/e39/ak/e39ibus/app/u0;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/u0;->c()V

    goto :goto_1

    :cond_2
    const-wide v0, 0x2d5e58b038230125L    # 3.7243376216029903E-90

    .line 9
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e58a938230125L    # 3.724324512909197E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    const-wide v1, 0x2d5e589e38230125L    # 3.7243039135332366E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

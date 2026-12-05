.class Lcom/e39/ak/e39ibus/app/UsbService$f;
.super Ljava/lang/Object;
.source "UsbService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/UsbService;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$f;->c:Lcom/e39/ak/e39ibus/app/UsbService;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/UsbService$f;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$f;->b:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$f;->c:Lcom/e39/ak/e39ibus/app/UsbService;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/UsbService;->j0:Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService$f;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 4
    invoke-static {}, Landroid/os/Looper;->loop()V

    :cond_0
    return-void
.end method

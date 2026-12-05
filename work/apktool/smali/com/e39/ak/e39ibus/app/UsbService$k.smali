.class public Lcom/e39/ak/e39ibus/app/UsbService$k;
.super Landroid/os/HandlerThread;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/UsbService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "k"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/UsbService;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$k;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    .line 2
    invoke-direct {p0, p2, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected onLooperPrepared()V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$k$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/UsbService$k$a;-><init>(Lcom/e39/ak/e39ibus/app/UsbService$k;)V

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->f(Landroid/os/Handler;)Landroid/os/Handler;

    return-void
.end method

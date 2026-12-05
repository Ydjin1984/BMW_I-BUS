.class public Lcom/e39/ak/e39ibus/app/UsbService$h;
.super Ljava/lang/Thread;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/UsbService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "h"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/UsbService;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$h;->b:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    .line 1
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$h$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/UsbService$h$a;-><init>(Lcom/e39/ak/e39ibus/app/UsbService$h;)V

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->H:Landroid/os/Handler;

    .line 3
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method

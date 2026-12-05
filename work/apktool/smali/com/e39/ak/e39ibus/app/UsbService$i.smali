.class public Lcom/e39/ak/e39ibus/app/UsbService$i;
.super Landroid/os/Binder;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/UsbService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "i"
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/UsbService;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/UsbService;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService$i;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/e39/ak/e39ibus/app/UsbService;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService$i;->a:Lcom/e39/ak/e39ibus/app/UsbService;

    return-object v0
.end method

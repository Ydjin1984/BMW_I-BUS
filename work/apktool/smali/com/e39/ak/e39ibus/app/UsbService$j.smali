.class public Lcom/e39/ak/e39ibus/app/UsbService$j;
.super Ljava/lang/Thread;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/UsbService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "j"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->Q:Z

    .line 2
    :goto_0
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->Q:Z

    if-eqz v1, :cond_1

    .line 3
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    sget-wide v3, Lcom/e39/ak/e39ibus/app/UsbService;->K:J

    const-wide/16 v5, 0xa

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-gtz v7, :cond_0

    const/4 v2, 0x1

    :cond_0
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    .line 4
    :cond_1
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->Q:Z

    return-void
.end method

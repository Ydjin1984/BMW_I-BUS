.class public Lcom/e39/ak/e39ibus/app/j2/e$m;
.super Ljava/lang/Thread;
.source "PDC.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "m"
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
    .locals 2

    .line 1
    :cond_0
    :goto_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x190

    .line 2
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 4
    :goto_1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->n1:Z

    if-nez v0, :cond_0

    .line 5
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/e;->f0:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    :cond_1
    return-void
.end method

.class public Lcom/e39/ak/e39ibus/app/r1/d$c;
.super Ljava/lang/Thread;
.source "LightsInfoFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/r1/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/d;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/r1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/d$c;->b:Lcom/e39/ak/e39ibus/app/r1/d;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 2
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$c;->b:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->c0:Z

    if-eqz v0, :cond_0

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->k0:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v0, 0xc8

    .line 4
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_0
    return-void
.end method

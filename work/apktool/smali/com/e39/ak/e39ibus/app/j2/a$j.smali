.class Lcom/e39/ak/e39ibus/app/j2/a$j;
.super Ljava/util/TimerTask;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->W2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->m0:Z

    if-nez v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1$n;->b:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_0
    return-void
.end method

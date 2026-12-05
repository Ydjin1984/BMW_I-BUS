.class Lcom/e39/ak/e39ibus/app/j2/a$y1;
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
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->F0:[I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 2
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->K0:Z

    return-void
.end method

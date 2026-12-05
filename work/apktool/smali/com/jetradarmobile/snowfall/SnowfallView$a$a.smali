.class final Lcom/jetradarmobile/snowfall/SnowfallView$a$a;
.super Le/t/d/j;
.source "SnowfallView.kt"

# interfaces
.implements Le/t/c/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jetradarmobile/snowfall/SnowfallView$a;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/a<",
        "Landroid/os/Handler;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic c:Lcom/jetradarmobile/snowfall/SnowfallView$a;


# direct methods
.method constructor <init>(Lcom/jetradarmobile/snowfall/SnowfallView$a;)V
    .locals 0

    iput-object p1, p0, Lcom/jetradarmobile/snowfall/SnowfallView$a$a;->c:Lcom/jetradarmobile/snowfall/SnowfallView$a;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/jetradarmobile/snowfall/SnowfallView$a$a;->g()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public final g()Landroid/os/Handler;
    .locals 2

    .line 1
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/SnowfallView$a$a;->c:Lcom/jetradarmobile/snowfall/SnowfallView$a;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-object v0
.end method

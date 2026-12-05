.class Lcom/e39/ak/e39ibus/app/MainActivity$h0;
.super Landroid/os/Handler;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "h0"
.end annotation


# instance fields
.field private final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/e39/ak/e39ibus/app/MainActivity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 2
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1

    const/16 p1, 0xb

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v0, Lcom/e39/ak/e39ibus/app/MainActivity$h0$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$h0$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$h0;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 4
    :cond_1
    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x2d5ee87138230125L    # 3.7932537702146014E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    .line 7
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->u0(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

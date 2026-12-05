.class Lcom/e39/ak/e39ibus/app/f3/e/b$c;
.super Ljava/lang/Object;
.source "CameraManager.java"

# interfaces
.implements Landroid/hardware/Camera$ErrorCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/f3/e/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/f3/e/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f3/e/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$c;->a:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILandroid/hardware/Camera;)V
    .locals 2

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$c;->a:Lcom/e39/ak/e39ibus/app/f3/e/b;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CAMERA ERR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->g(Lcom/e39/ak/e39ibus/app/f3/e/b;Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$c;->a:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->f(Lcom/e39/ak/e39ibus/app/f3/e/b;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$c;->a:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->h(Lcom/e39/ak/e39ibus/app/f3/e/b;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$c;->a:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->i(Lcom/e39/ak/e39ibus/app/f3/e/b;)V

    return-void
.end method

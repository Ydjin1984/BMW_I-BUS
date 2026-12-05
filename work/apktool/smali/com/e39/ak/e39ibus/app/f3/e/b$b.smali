.class Lcom/e39/ak/e39ibus/app/f3/e/b$b;
.super Landroid/content/BroadcastReceiver;
.source "CameraManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/f3/e/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/f3/e/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f3/e/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$b;->a:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.USB_CAMERA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const v0, 0x8011

    if-eq p1, v0, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const p2, 0x8012

    if-ne p1, p2, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$b;->a:Lcom/e39/ak/e39ibus/app/f3/e/b;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->e(Lcom/e39/ak/e39ibus/app/f3/e/b;Z)V

    :cond_0
    return-void
.end method

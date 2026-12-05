.class Lcom/e39/ak/e39ibus/app/f3/b$a;
.super Lcom/e39/ak/e39ibus/app/f3/a;
.source "CarManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/f3/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/f3/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f3/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/b$a;->a:Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/f3/a;-><init>()V

    return-void
.end method


# virtual methods
.method public t(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b$a;->a:Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f3/b;->a(Lcom/e39/ak/e39ibus/app/f3/b;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b$a;->a:Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f3/b;->b(Lcom/e39/ak/e39ibus/app/f3/b;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 3
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 4
    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/b$a;->a:Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/f3/b;->b(Lcom/e39/ak/e39ibus/app/f3/b;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

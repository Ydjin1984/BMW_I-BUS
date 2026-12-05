.class Lcom/e39/ak/e39ibus/app/m1/a$a;
.super Landroid/content/BroadcastReceiver;
.source "ExpertFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/m1/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/m1/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$a;->a:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/m1/a;->d0:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide v0, 0x2d5e95f638230125L    # 3.753712331722871E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$a;->a:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/m1/a$a$a;

    invoke-direct {v0, p0, p2}, Lcom/e39/ak/e39ibus/app/m1/a$a$a;-><init>(Lcom/e39/ak/e39ibus/app/m1/a$a;Landroid/content/Intent;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

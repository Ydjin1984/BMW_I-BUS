.class Lcom/e39/ak/e39ibus/app/f1/b/a$j;
.super Landroid/content/BroadcastReceiver;
.source "Equalizer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/f1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$j;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.e39.ak.e39ibus.app.NEW_DSP_DATA"

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "com.e39.ak.e39ibus.app.NEW_DSP_VOLUME"

    .line 2
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$j;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/a;->b2(I)V

    :cond_0
    const-string p1, "com.e39.ak.e39ibus.app.NEW_DSP_EQ_DATA"

    .line 4
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$j;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/a;->W1([I)V

    :cond_1
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/n1$n;
.super Landroid/content/BroadcastReceiver;
.source "HeightControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/n1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/n1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/n1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.e39.ak.e39ibus.app.DEEP_OBD_OBD_DATA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    const/16 v1, 0x8

    if-eqz p1, :cond_1

    const-string p1, "OBD_OFFSET_HL"

    .line 2
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "OBD_OFFSET_HR"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 3
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    .line 4
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    .line 5
    :try_start_0
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iput-boolean v0, v5, Lcom/e39/ak/e39ibus/app/n1;->D0:Z

    .line 6
    iget-boolean v6, v5, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    if-nez v6, :cond_0

    .line 7
    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iput-boolean v0, v5, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    .line 10
    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/n1;->r0:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 11
    :cond_0
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "HeightControl"

    .line 13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OBD EHC OFFSET L: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " R: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 14
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 15
    :cond_1
    :goto_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v2, "com.e39.ak.e39ibus.app.NEW_OBC_DATA"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "com.e39.ak.e39ibus.app.NEW_SPEED_DATA"

    .line 16
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "com.e39.ak.e39ibus.app.NEW_RPM_DATA"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 17
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_2

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_2

    .line 18
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/n1;->Y1(Z)V

    goto :goto_1

    .line 19
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {v0, v4}, Lcom/e39/ak/e39ibus/app/n1;->Y1(Z)V

    .line 20
    :goto_1
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_3

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->k0:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->t0:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->k0:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->clearAnimation()V

    goto :goto_2

    .line 24
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->k0:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->t0:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/n1;->k0:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/n1;->T1(Lcom/e39/ak/e39ibus/app/n1;)Landroid/view/animation/Animation;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 27
    :goto_2
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_4

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->j0:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 29
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->s0:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 30
    :cond_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->j0:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 31
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$n;->a:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->s0:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_5
    :goto_3
    return-void
.end method

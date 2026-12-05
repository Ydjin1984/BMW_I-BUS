.class Lcom/e39/ak/e39ibus/app/v1$k;
.super Landroid/content/BroadcastReceiver;
.source "LightControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/v1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$k;->a:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5edd3c38230125L    # 3.7878810784299566E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$k;->a:Lcom/e39/ak/e39ibus/app/v1;

    iput-boolean v0, p1, Lcom/e39/ak/e39ibus/app/v1;->w1:Z

    .line 3
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x2d5edd2438230125L    # 3.7878361343369516E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-wide v1, 0x2d5edd0538230125L    # 3.7877780815501534E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-wide v1, 0x2d5eddfd38230125L    # 3.788242503844539E-90

    .line 5
    :try_start_0
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 6
    sget-object p2, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1$k;->a:Lcom/e39/ak/e39ibus/app/v1;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    const-wide v2, 0x2d5eddf538230125L    # 3.788227522480204E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5eddf338230125L    # 3.78822377713912E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5eddec38230125L    # 3.788210668445327E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    aput v2, p2, v1

    const/4 p2, 0x3

    new-array v1, p2, [I

    const-wide v2, 0x2d5eddef38230125L    # 3.7882162864569526E-90

    .line 7
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x2d5edde538230125L    # 3.788197559751534E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p2, :cond_1

    .line 8
    aget-object v4, p1, v3

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    const/4 p2, 0x0

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x17

    if-ge p1, v4, :cond_4

    .line 9
    sget-object v4, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/v1$k;->a:Lcom/e39/ak/e39ibus/app/v1;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    aget-object v4, v4, v5

    aget v5, v1, p2

    shl-int v6, v0, v3

    and-int/2addr v5, v6

    if-ne v5, v6, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    aput-boolean v5, v4, p1

    const/4 v4, 0x7

    if-ne v3, v4, :cond_3

    add-int/lit8 p2, p2, 0x1

    const/4 v3, 0x0

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 10
    :cond_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$k;->a:Lcom/e39/ak/e39ibus/app/v1;

    iget p1, p1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/v1;->q2(I)V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$k;->a:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/v1;->P0:Landroid/widget/EditText;

    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    iget p1, p1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    aget p1, v0, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$k;->a:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->M0:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 13
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_4
    return-void
.end method

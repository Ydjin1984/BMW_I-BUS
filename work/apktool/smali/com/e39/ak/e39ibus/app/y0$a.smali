.class Lcom/e39/ak/e39ibus/app/y0$a;
.super Landroid/content/BroadcastReceiver;
.source "CD_Changer_Fragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/y0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/y0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/y0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e869d38230125L    # 3.746354609163837E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-wide v0, 0x2d5e857538230125L    # 3.7458002986834413E-90

    .line 2
    :try_start_0
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-wide v1, 0x2d5e856b38230125L    # 3.7457815719780225E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-eqz p1, :cond_0

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/y0;->m0:Landroid/widget/ImageButton;

    const v1, 0x1080023

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/y0;->m0:Landroid/widget/ImageButton;

    const v1, 0x1080024

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    :cond_1
    :goto_0
    const-wide v1, 0x2d5e855938230125L    # 3.7457478639082687E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const-wide v1, 0x2d5e854c38230125L    # 3.7457235191912243E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    :cond_2
    const-wide v1, 0x2d5e854338230125L    # 3.7457066651563474E-90

    .line 8
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-wide v1, 0x2d5e853638230125L    # 3.745682320439303E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const-wide v1, 0x2d5e852838230125L    # 3.7456561030517167E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-wide v2, 0x2d5e852238230125L    # 3.7456448670284655E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Lcom/e39/ak/e39ibus/app/x0;->c(II)Ljava/lang/String;

    move-result-object p1

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    if-eqz v0, :cond_3

    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e851138230125L    # 3.7456130316292536E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 12
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/y0;->x0:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    const-wide v0, 0x2d5e850c38230125L    # 3.745603668276544E-90

    .line 13
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$a;->a:Lcom/e39/ak/e39ibus/app/y0;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    const-wide v0, 0x2d5e850738230125L    # 3.745594304923835E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getBooleanArrayExtra(Ljava/lang/String;)[Z

    move-result-object p2

    iput-object p2, p1, Lcom/e39/ak/e39ibus/app/x0;->g:[Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-wide p1, 0x2d5e85fe38230125L    # 3.7460568545476784E-90

    .line 15
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e85f338230125L    # 3.7460362551717177E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->X:Ljava/lang/String;

    const-wide v1, 0x2d5e0ce738230125L    # 3.688005940420037E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y3:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const v1, 0x7f08023f

    .line 4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const v2, 0x7f060033

    const v3, 0x7f0600d0

    if-eqz v1, :cond_2

    .line 6
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f120101

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 8
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v5, 0x2d5e0ce338230125L    # 3.6879984497378695E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 10
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-boolean v4, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r4:Z

    .line 12
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->i2:Landroid/view/animation/Animation;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v1, :cond_6

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v0, :cond_6

    .line 14
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v4, 0x2d5e0cdf38230125L    # 3.687990959055702E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_1

    .line 16
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 17
    :cond_4
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->X:Ljava/lang/String;

    const-wide v1, 0x2d5e0cdb38230125L    # 3.6879834683735345E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 18
    invoke-virtual {v0}, Landroid/widget/TextView;->clearAnimation()V

    .line 19
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v1, 0x2d5e0cd638230125L    # 3.687974105020825E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 20
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060022

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 21
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0600e4

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 22
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    :goto_1
    return-void
.end method

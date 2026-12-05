.class Lcom/e39/ak/e39ibus/app/j2/b$o;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->X1([I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/b;->n1:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    const/4 v2, 0x5

    aget v0, v0, v2

    const/4 v3, 0x1

    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    const/4 v4, 0x3

    if-eq v0, v3, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    invoke-static {v0, v1, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    invoke-static {v0, v3, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_3

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->D1:Landroid/view/animation/Animation;

    invoke-virtual {v5, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 8
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v0, v3, :cond_2

    if-eq v0, v4, :cond_2

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->e1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_0

    .line 10
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->d1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_0

    .line 11
    :cond_3
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v0, v3, :cond_4

    if-eq v0, v4, :cond_4

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->e1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_0

    .line 13
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->d1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 14
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    const/4 v5, 0x2

    invoke-static {v0, v1, v5}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_5

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->D1:Landroid/view/animation/Animation;

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->d1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_1

    .line 18
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->d1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->d1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 20
    :cond_6
    :goto_1
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v0, v3, :cond_d

    if-eq v0, v4, :cond_d

    .line 21
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    const-string v6, ""

    const-string v7, "*"

    if-ne v0, v3, :cond_8

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-nez v0, :cond_7

    .line 23
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 24
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/j2/b;->j1:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/j2/b;->j1:Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Lcom/e39/ak/e39ibus/app/j2/b;->Z1(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_2

    .line 25
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 26
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 27
    :cond_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/j2/b;->j1:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Lcom/e39/ak/e39ibus/app/j2/b;->Z1(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 28
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    invoke-static {v0, v1, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_b

    .line 29
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->c1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-nez v0, :cond_a

    .line 30
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->c1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 31
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/j2/b;->k1:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/j2/b;->k1:Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v8, v6}, Lcom/e39/ak/e39ibus/app/j2/b;->Z1(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_3

    .line 32
    :cond_b
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->c1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->c1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 34
    :cond_c
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/j2/b;->k1:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v8, v6}, Lcom/e39/ak/e39ibus/app/j2/b;->Z1(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 35
    :cond_d
    :goto_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_f

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    .line 36
    invoke-static {v0, v1, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_f

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    .line 37
    invoke-static {v0, v3, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_f

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->b:[I

    aget v0, v0, v2

    .line 38
    invoke-static {v0, v1, v5}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_f

    .line 39
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->m1:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->e1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->e1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 43
    :cond_e
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->d1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 44
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->d1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 45
    :cond_f
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$o;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iput-boolean v3, v0, Lcom/e39/ak/e39ibus/app/j2/b;->n1:Z

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/j2/a$d2;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnDragListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "d2"
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 9

    .line 1
    invoke-virtual {p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x1

    .line 2
    :try_start_0
    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result p2

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq p2, v2, :cond_9

    const/4 v2, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const v6, 0x7f0801d7

    if-eq p2, v2, :cond_6

    if-eq p2, v5, :cond_4

    const/4 v0, 0x5

    if-eq p2, v0, :cond_2

    const/4 v0, 0x6

    if-eq p2, v0, :cond_0

    goto/16 :goto_5

    .line 3
    :cond_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_1

    .line 4
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e1bad38230125L    # 3.6950883804094154E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->w2:Ljava/lang/String;

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0x2d5e1baf38230125L    # 3.695092125750499E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    const-wide v2, 0x2d5e1ba938230125L    # 3.695080889727248E-90

    .line 7
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5e1b9d38230125L    # 3.6950584176807453E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    .line 10
    invoke-virtual {v0, p2}, Lcom/e39/ak/e39ibus/app/j2/a;->F2([Ljava/lang/String;)V

    .line 11
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-object v4, p2, Lcom/e39/ak/e39ibus/app/j2/a;->H4:Landroid/view/View;

    .line 12
    :cond_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_13

    .line 13
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_5

    .line 14
    :cond_2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_3

    .line 15
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0600d0

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 16
    :cond_3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_13

    .line 17
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f060067

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    goto/16 :goto_5

    .line 19
    :cond_4
    :try_start_1
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-object v4, p1, Lcom/e39/ak/e39ibus/app/j2/a;->H4:Landroid/view/View;

    .line 25
    iget-boolean p2, p1, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    if-eqz p2, :cond_13

    .line 26
    iput-boolean v3, p1, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    const-wide p1, 0x2d5e1bd438230125L    # 3.6951614145605486E-90

    .line 27
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e1bc938230125L    # 3.695140815184588E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e1bc638230125L    # 3.6951351971729623E-90

    .line 29
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e1bbb38230125L    # 3.6951145977970016E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    :goto_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v3, p2, :cond_5

    .line 31
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e1bb138230125L    # 3.695095871091583E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 32
    :cond_5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e1bb338230125L    # 3.6950996164326666E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_5

    :catch_0
    move-exception p1

    .line 33
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_5

    .line 34
    :cond_6
    :try_start_3
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 35
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 36
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 37
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 38
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 39
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-object v4, p2, Lcom/e39/ak/e39ibus/app/j2/a;->H4:Landroid/view/View;

    .line 40
    iget-boolean v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    if-eqz v0, :cond_13

    .line 41
    iput-boolean v3, p2, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    .line 42
    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_7

    .line 43
    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_13

    .line 44
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e1b0238230125L    # 3.6947681537467544E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->w2:Ljava/lang/String;

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0x2d5e1bfc38230125L    # 3.6952363213822236E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/j2/a;->j2([Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_7
    const-wide p1, 0x2d5e1bfe38230125L    # 3.6952400667233074E-90

    .line 45
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e1bf338230125L    # 3.6952194673473467E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e1be838230125L    # 3.695198867971386E-90

    .line 47
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e1be238230125L    # 3.695187631948135E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    :goto_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v3, p2, :cond_8

    .line 49
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e1bd838230125L    # 3.695168905242716E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 50
    :cond_8
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e1bda38230125L    # 3.6951726505838E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_5

    :catch_1
    move-exception p1

    .line 51
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_5

    :cond_9
    if-ne v0, p1, :cond_a

    return v1

    .line 52
    :cond_a
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->H4:Landroid/view/View;

    if-eq v2, p1, :cond_b

    .line 53
    iput-object p1, p2, Lcom/e39/ak/e39ibus/app/j2/a;->H4:Landroid/view/View;

    const/4 v2, 0x1

    goto :goto_2

    :cond_b
    const/4 v2, 0x0

    .line 54
    :goto_2
    iget-object v4, p2, Lcom/e39/ak/e39ibus/app/j2/a;->f4:Landroid/widget/ImageView;

    if-eq p1, v4, :cond_10

    iget-object v4, p2, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    if-eq p1, v4, :cond_10

    .line 55
    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->x2:Ljava/util/ArrayList;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_10

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->x2:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_10

    .line 56
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e1b4f38230125L    # 3.694912349378479E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->w2:Ljava/lang/String;

    invoke-interface {p2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide v4, 0x2d5e1b4938230125L    # 3.6949011133552277E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 57
    array-length v4, p2

    if-ge v4, v1, :cond_c

    .line 58
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e1b4b38230125L    # 3.6949048586963114E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->w2:Ljava/lang/String;

    invoke-interface {p2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 59
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e1b4538230125L    # 3.69489362267306E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->w2:Ljava/lang/String;

    invoke-interface {p2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide v4, 0x2d5e1b4738230125L    # 3.694897368014144E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 60
    :cond_c
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    if-nez v5, :cond_d

    .line 61
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    .line 62
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 63
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-boolean v1, p2, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    :cond_d
    const-wide v4, 0x2d5e1b4138230125L    # 3.6948861319908927E-90

    .line 64
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5e1b3738230125L    # 3.694867405285474E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {p2, v5}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p2

    .line 66
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v4

    if-nez v2, :cond_e

    .line 67
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->I4:I

    if-eq p2, v5, :cond_10

    :cond_e
    const-wide v5, 0x2d5e1b2d38230125L    # 3.694848678580055E-90

    .line 68
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5e1b2538230125L    # 3.69483369721572E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5e1b1d38230125L    # 3.694818715851385E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    .line 69
    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5e1b1a38230125L    # 3.6948130978397595E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5e1b0d38230125L    # 3.694788753122715E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5e1b0438230125L    # 3.694771899087838E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 70
    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 72
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, p2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 73
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    new-array p2, p2, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 74
    :goto_3
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_f

    .line 75
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, p2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 76
    :cond_f
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v4, p2}, Lcom/e39/ak/e39ibus/app/j2/a;->F2([Ljava/lang/String;)V

    .line 77
    :cond_10
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, p2, Lcom/e39/ak/e39ibus/app/j2/a;->e4:Landroid/widget/ImageView;

    if-ne p1, v4, :cond_13

    if-eqz v2, :cond_13

    .line 78
    iput-boolean v1, p2, Lcom/e39/ak/e39ibus/app/j2/a;->G4:Z

    .line 79
    iget-object p1, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e1b0638230125L    # 3.694775644428922E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->w2:Ljava/lang/String;

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x2d5e1b0038230125L    # 3.6947644084056707E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 80
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    .line 81
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 82
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-le p1, v1, :cond_11

    .line 83
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 84
    :cond_11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 85
    :goto_4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v3, p2, :cond_12

    .line 86
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->E4:Ljava/util/ArrayList;

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    aput-object p2, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 87
    :cond_12
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d2;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->F2([Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_5

    :catch_2
    move-exception p1

    .line 88
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_13
    :goto_5
    return v1
.end method

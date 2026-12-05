.class Lcom/e39/ak/e39ibus/app/c1$a$a;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1$a;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/TableLayout;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/c1$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1$a;Landroid/widget/TableLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->b:Landroid/widget/TableLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/b1/f;->y:Lcom/e39/ak/e39ibus/app/b1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 3
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/f;->y:Lcom/e39/ak/e39ibus/app/b1/d;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/a;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x17

    const v6, 0x7f060019

    if-lt v4, v5, :cond_0

    .line 6
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 7
    :cond_0
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_1
    const/high16 v4, 0x41a00000    # 20.0f

    .line 8
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 9
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 10
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    new-instance v4, Lcom/e39/ak/e39ibus/app/c1$a$a$a;

    invoke-direct {v4, p0, v2}, Lcom/e39/ak/e39ibus/app/c1$a$a$a;-><init>(Lcom/e39/ak/e39ibus/app/c1$a$a;Landroid/widget/TableRow;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v2, 0x0

    .line 11
    :goto_2
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/b1/f;->y:Lcom/e39/ak/e39ibus/app/b1/d;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 12
    new-instance v3, Landroid/widget/TableRow;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 13
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/b1/f;->y:Lcom/e39/ak/e39ibus/app/b1/d;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/b1/e;

    invoke-virtual {v4, v3, v5}, Lcom/e39/ak/e39ibus/app/c1;->Y1(Landroid/widget/TableRow;Lcom/e39/ak/e39ibus/app/b1/e;)V

    .line 14
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1$a$a;->c:Lcom/e39/ak/e39ibus/app/c1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    new-instance v5, Lcom/e39/ak/e39ibus/app/c1$a$a$b;

    invoke-direct {v5, p0, v3}, Lcom/e39/ak/e39ibus/app/c1$a$a$b;-><init>(Lcom/e39/ak/e39ibus/app/c1$a$a;Landroid/widget/TableRow;)V

    invoke-virtual {v4, v5}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

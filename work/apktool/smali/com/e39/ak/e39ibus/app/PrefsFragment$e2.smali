.class Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;
.super Landroid/widget/ArrayAdapter;
.source "PrefsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->G2(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/e39/ak/e39ibus/app/s1/c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroid/content/Context;ILjava/util/List;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput p5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->b:I

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    if-nez p2, :cond_0

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c0074

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    :cond_0
    const p3, 0x7f0900de

    .line 2
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o2(Lcom/e39/ak/e39ibus/app/PrefsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const p3, 0x7f0900e4

    .line 4
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/CheckedTextView;

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    .line 6
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 7
    iget v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->b:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v3, 0x7f120176

    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x2d5e414138230125L    # 3.713103471022271E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 9
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v3, 0x7f120177

    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x2d5e414038230125L    # 3.713101598351729E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 10
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->w0:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 11
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->w0:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/e39/ak/e39ibus/app/s1/c;

    .line 12
    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 13
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-wide v3, 0x2d5e414338230125L    # 3.7131072163633547E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 14
    invoke-virtual {p3, v2}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->w0:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 16
    invoke-virtual {p3, v0}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    .line 17
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;->c:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o2(Lcom/e39/ak/e39ibus/app/PrefsFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/CheckedTextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

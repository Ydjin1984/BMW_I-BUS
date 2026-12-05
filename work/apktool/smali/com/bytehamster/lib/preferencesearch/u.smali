.class Lcom/bytehamster/lib/preferencesearch/u;
.super Landroidx/recyclerview/widget/RecyclerView$g;
.source "SearchPreferenceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytehamster/lib/preferencesearch/u$b;,
        Lcom/bytehamster/lib/preferencesearch/u$a;,
        Lcom/bytehamster/lib/preferencesearch/u$d;,
        Lcom/bytehamster/lib/preferencesearch/u$c;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$g<",
        "Lcom/bytehamster/lib/preferencesearch/u$d;",
        ">;"
    }
.end annotation


# instance fields
.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytehamster/lib/preferencesearch/l;",
            ">;"
        }
    .end annotation
.end field

.field private d:Lcom/bytehamster/lib/preferencesearch/t;

.field private e:Lcom/bytehamster/lib/preferencesearch/u$c;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$g;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/u;->c:Ljava/util/List;

    return-void
.end method

.method private synthetic D(Lcom/bytehamster/lib/preferencesearch/l;Lcom/bytehamster/lib/preferencesearch/u$d;Landroid/view/View;)V
    .locals 0

    .line 1
    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/u;->e:Lcom/bytehamster/lib/preferencesearch/u$c;

    if-eqz p3, :cond_0

    .line 2
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$d0;->j()I

    move-result p2

    invoke-interface {p3, p1, p2}, Lcom/bytehamster/lib/preferencesearch/u$c;->e(Lcom/bytehamster/lib/preferencesearch/l;I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public synthetic E(Lcom/bytehamster/lib/preferencesearch/l;Lcom/bytehamster/lib/preferencesearch/u$d;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytehamster/lib/preferencesearch/u;->D(Lcom/bytehamster/lib/preferencesearch/l;Lcom/bytehamster/lib/preferencesearch/u$d;Landroid/view/View;)V

    return-void
.end method

.method public F(Lcom/bytehamster/lib/preferencesearch/u$d;I)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/u;->c:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytehamster/lib/preferencesearch/l;

    .line 2
    invoke-virtual {p0, p2}, Lcom/bytehamster/lib/preferencesearch/u;->i(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 3
    move-object p2, p1

    check-cast p2, Lcom/bytehamster/lib/preferencesearch/u$a;

    .line 4
    move-object v1, v0

    check-cast v1, Lcom/bytehamster/lib/preferencesearch/k;

    .line 5
    iget-object p2, p2, Lcom/bytehamster/lib/preferencesearch/u$a;->u:Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/bytehamster/lib/preferencesearch/k;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 6
    :cond_0
    invoke-virtual {p0, p2}, Lcom/bytehamster/lib/preferencesearch/u;->i(I)I

    move-result p2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_3

    .line 7
    move-object p2, p1

    check-cast p2, Lcom/bytehamster/lib/preferencesearch/u$b;

    .line 8
    move-object v1, v0

    check-cast v1, Lcom/bytehamster/lib/preferencesearch/m;

    .line 9
    iget-object v2, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->u:Landroid/widget/TextView;

    iget-object v3, v1, Lcom/bytehamster/lib/preferencesearch/m;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    iget-object v2, v1, Lcom/bytehamster/lib/preferencesearch/m;->c:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/16 v3, 0x8

    if-eqz v2, :cond_1

    .line 11
    iget-object v2, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->v:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 12
    :cond_1
    iget-object v2, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->v:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 13
    iget-object v2, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->v:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/bytehamster/lib/preferencesearch/m;->c:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 14
    :goto_0
    iget-object v2, p0, Lcom/bytehamster/lib/preferencesearch/u;->d:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {v2}, Lcom/bytehamster/lib/preferencesearch/t;->g()Z

    move-result v2

    const v4, 0x3f19999a    # 0.6f

    if-eqz v2, :cond_2

    .line 15
    iget-object v2, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->w:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/bytehamster/lib/preferencesearch/m;->f:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 16
    iget-object v1, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->w:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 17
    iget-object p2, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->v:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_1

    .line 18
    :cond_2
    iget-object v1, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->w:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 19
    iget-object p2, p2, Lcom/bytehamster/lib/preferencesearch/u$b;->v:Landroid/widget/TextView;

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 20
    :cond_3
    :goto_1
    iget-object p2, p1, Lcom/bytehamster/lib/preferencesearch/u$d;->t:Landroid/view/View;

    new-instance v1, Lcom/bytehamster/lib/preferencesearch/a;

    invoke-direct {v1, p0, v0, p1}, Lcom/bytehamster/lib/preferencesearch/a;-><init>(Lcom/bytehamster/lib/preferencesearch/u;Lcom/bytehamster/lib/preferencesearch/l;Lcom/bytehamster/lib/preferencesearch/u$d;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public G(Landroid/view/ViewGroup;I)Lcom/bytehamster/lib/preferencesearch/u$d;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    if-ne p2, v1, :cond_0

    .line 1
    new-instance p2, Lcom/bytehamster/lib/preferencesearch/u$b;

    .line 2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/bytehamster/lib/preferencesearch/r;->c:I

    invoke-virtual {v1, v2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/bytehamster/lib/preferencesearch/u$b;-><init>(Landroid/view/View;)V

    return-object p2

    .line 3
    :cond_0
    new-instance p2, Lcom/bytehamster/lib/preferencesearch/u$a;

    .line 4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/bytehamster/lib/preferencesearch/r;->b:I

    invoke-virtual {v1, v2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/bytehamster/lib/preferencesearch/u$a;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method H(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytehamster/lib/preferencesearch/l;",
            ">;)V"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/u;->c:Ljava/util/List;

    .line 2
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$g;->l()V

    return-void
.end method

.method I(Lcom/bytehamster/lib/preferencesearch/u$c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/u;->e:Lcom/bytehamster/lib/preferencesearch/u$c;

    return-void
.end method

.method J(Lcom/bytehamster/lib/preferencesearch/t;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/u;->d:Lcom/bytehamster/lib/preferencesearch/t;

    return-void
.end method

.method public g()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/u;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public i(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/u;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytehamster/lib/preferencesearch/l;

    invoke-virtual {p1}, Lcom/bytehamster/lib/preferencesearch/l;->a()I

    move-result p1

    return p1
.end method

.method public bridge synthetic s(Landroidx/recyclerview/widget/RecyclerView$d0;I)V
    .locals 0

    .line 1
    check-cast p1, Lcom/bytehamster/lib/preferencesearch/u$d;

    invoke-virtual {p0, p1, p2}, Lcom/bytehamster/lib/preferencesearch/u;->F(Lcom/bytehamster/lib/preferencesearch/u$d;I)V

    return-void
.end method

.method public bridge synthetic u(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$d0;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/bytehamster/lib/preferencesearch/u;->G(Landroid/view/ViewGroup;I)Lcom/bytehamster/lib/preferencesearch/u$d;

    move-result-object p1

    return-object p1
.end method

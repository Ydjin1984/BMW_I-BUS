.class public Lcom/bytehamster/lib/preferencesearch/v;
.super Landroidx/fragment/app/Fragment;
.source "SearchPreferenceFragment.java"

# interfaces
.implements Lcom/bytehamster/lib/preferencesearch/u$c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytehamster/lib/preferencesearch/v$b;,
        Lcom/bytehamster/lib/preferencesearch/v$c;
    }
.end annotation


# instance fields
.field private c0:Lcom/bytehamster/lib/preferencesearch/n;

.field private d0:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytehamster/lib/preferencesearch/m;",
            ">;"
        }
    .end annotation
.end field

.field private e0:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytehamster/lib/preferencesearch/k;",
            ">;"
        }
    .end annotation
.end field

.field private f0:Landroid/content/SharedPreferences;

.field private g0:Lcom/bytehamster/lib/preferencesearch/v$c;

.field private h0:Lcom/bytehamster/lib/preferencesearch/t;

.field private i0:Lcom/bytehamster/lib/preferencesearch/u;

.field private j0:Lcom/bytehamster/lib/preferencesearch/v$b;

.field private k0:Ljava/lang/CharSequence;

.field private l0:Landroid/text/TextWatcher;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->k0:Ljava/lang/CharSequence;

    .line 3
    new-instance v0, Lcom/bytehamster/lib/preferencesearch/v$a;

    invoke-direct {v0, p0}, Lcom/bytehamster/lib/preferencesearch/v$a;-><init>(Lcom/bytehamster/lib/preferencesearch/v;)V

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->l0:Landroid/text/TextWatcher;

    return-void
.end method

.method static synthetic T1(Lcom/bytehamster/lib/preferencesearch/v;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->l2(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic U1(Lcom/bytehamster/lib/preferencesearch/v;)Lcom/bytehamster/lib/preferencesearch/v$c;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    return-object p0
.end method

.method private V1(Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Lcom/bytehamster/lib/preferencesearch/k;

    invoke-direct {v0, p1}, Lcom/bytehamster/lib/preferencesearch/k;-><init>(Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 3
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x5

    if-lt p1, v1, :cond_0

    .line 4
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 6
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->h2()V

    .line 7
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->l2(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private W1()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 3
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->h2()V

    .line 4
    invoke-direct {p0, v1}, Lcom/bytehamster/lib/preferencesearch/v;->l2(Ljava/lang/String;)V

    return-void
.end method

.method private X1()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private synthetic Y1(Landroid/view/MenuItem;)Z
    .locals 1

    .line 1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->c:I

    if-ne p1, v0, :cond_0

    .line 2
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->W1()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private synthetic a2(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic c2(Landroid/view/View;)V
    .locals 3

    .line 1
    new-instance p1, Landroidx/appcompat/widget/q0;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v1}, Lcom/bytehamster/lib/preferencesearch/v$c;->b(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroidx/appcompat/widget/q0;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 2
    invoke-virtual {p1}, Landroidx/appcompat/widget/q0;->b()Landroid/view/MenuInflater;

    move-result-object v0

    sget v1, Lcom/bytehamster/lib/preferencesearch/s;->a:I

    invoke-virtual {p1}, Landroidx/appcompat/widget/q0;->a()Landroid/view/Menu;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 3
    new-instance v0, Lcom/bytehamster/lib/preferencesearch/b;

    invoke-direct {v0, p0}, Lcom/bytehamster/lib/preferencesearch/b;-><init>(Lcom/bytehamster/lib/preferencesearch/v;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/q0;->c(Landroidx/appcompat/widget/q0$d;)V

    .line 4
    invoke-virtual {p1}, Landroidx/appcompat/widget/q0;->d()V

    return-void
.end method

.method private synthetic e2()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 3
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v1}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_0
    return-void
.end method

.method private g2()V
    .locals 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    .line 2
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {v0}, Lcom/bytehamster/lib/preferencesearch/t;->i()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->f0:Landroid/content/SharedPreferences;

    const-string v1, "history_size"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 4
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/v;->f0:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "history_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5
    iget-object v3, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    new-instance v4, Lcom/bytehamster/lib/preferencesearch/k;

    invoke-direct {v4, v1}, Lcom/bytehamster/lib/preferencesearch/k;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private h2()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "history_size"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x0

    .line 3
    :goto_0
    iget-object v2, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "history_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytehamster/lib/preferencesearch/k;

    invoke-virtual {v3}, Lcom/bytehamster/lib/preferencesearch/k;->b()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private i2(Z)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_0

    .line 1
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/v$c;->d(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/v$c;->e(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/v$c;->d(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/v$c;->e(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private j2()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v$c;->d(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v$c;->e(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 3
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->i0:Lcom/bytehamster/lib/preferencesearch/u;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1}, Lcom/bytehamster/lib/preferencesearch/u;->H(Ljava/util/List;)V

    .line 4
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->e0:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/bytehamster/lib/preferencesearch/v;->i2(Z)V

    return-void
.end method

.method private k2()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object v0

    new-instance v1, Lcom/bytehamster/lib/preferencesearch/e;

    invoke-direct {v1, p0}, Lcom/bytehamster/lib/preferencesearch/e;-><init>(Lcom/bytehamster/lib/preferencesearch/v;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private l2(Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->j2()V

    return-void

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->c0:Lcom/bytehamster/lib/preferencesearch/n;

    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {v1}, Lcom/bytehamster/lib/preferencesearch/t;->h()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/bytehamster/lib/preferencesearch/n;->m(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->d0:Ljava/util/List;

    .line 4
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->i0:Lcom/bytehamster/lib/preferencesearch/u;

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/v;->d0:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, v0}, Lcom/bytehamster/lib/preferencesearch/u;->H(Ljava/util/List;)V

    .line 5
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->d0:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->i2(Z)V

    return-void
.end method


# virtual methods
.method public Q0()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    .line 2
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {v0}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytehamster/lib/preferencesearch/v;->l2(Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {v0}, Lcom/bytehamster/lib/preferencesearch/t;->j()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->k2()V

    :cond_0
    return-void
.end method

.method public synthetic Z1(Landroid/view/MenuItem;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->Y1(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public synthetic b2(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->a2(Landroid/view/View;)V

    return-void
.end method

.method public synthetic d2(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->c2(Landroid/view/View;)V

    return-void
.end method

.method public e(Lcom/bytehamster/lib/preferencesearch/l;I)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Lcom/bytehamster/lib/preferencesearch/l;->a()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 2
    check-cast p1, Lcom/bytehamster/lib/preferencesearch/k;

    invoke-virtual {p1}, Lcom/bytehamster/lib/preferencesearch/k;->b()Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 5
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->j0:Lcom/bytehamster/lib/preferencesearch/v$b;

    if-eqz p2, :cond_2

    .line 6
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/bytehamster/lib/preferencesearch/v$b;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/v;->V1(Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->X1()V

    .line 9
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    check-cast p1, Lcom/bytehamster/lib/preferencesearch/x;

    .line 10
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v;->d0:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytehamster/lib/preferencesearch/m;

    const/4 v0, 0x0

    .line 11
    iget-object v2, p2, Lcom/bytehamster/lib/preferencesearch/m;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 12
    iget-object v0, p2, Lcom/bytehamster/lib/preferencesearch/m;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 13
    :cond_1
    new-instance v1, Lcom/bytehamster/lib/preferencesearch/w;

    iget-object v2, p2, Lcom/bytehamster/lib/preferencesearch/m;->d:Ljava/lang/String;

    iget p2, p2, Lcom/bytehamster/lib/preferencesearch/m;->i:I

    invoke-direct {v1, v2, p2, v0}, Lcom/bytehamster/lib/preferencesearch/w;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 14
    invoke-interface {p1, v1}, Lcom/bytehamster/lib/preferencesearch/x;->n(Lcom/bytehamster/lib/preferencesearch/w;)V
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    return-void

    .line 15
    :catch_0
    new-instance p1, Ljava/lang/ClassCastException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " must implement SearchPreferenceResultListener"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic f2()V
    .locals 0

    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->e2()V

    return-void
.end method

.method public v0(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->v0(Landroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p1

    const-string v0, "preferenceSearch"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->f0:Landroid/content/SharedPreferences;

    .line 3
    new-instance p1, Lcom/bytehamster/lib/preferencesearch/n;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/bytehamster/lib/preferencesearch/n;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->c0:Lcom/bytehamster/lib/preferencesearch/n;

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->t()Landroid/os/Bundle;

    move-result-object p1

    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/t;->a(Landroid/os/Bundle;)Lcom/bytehamster/lib/preferencesearch/t;

    move-result-object p1

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    .line 5
    invoke-virtual {p1}, Lcom/bytehamster/lib/preferencesearch/t;->b()Ljava/util/ArrayList;

    move-result-object p1

    .line 6
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytehamster/lib/preferencesearch/t$b;

    .line 7
    iget-object v1, p0, Lcom/bytehamster/lib/preferencesearch/v;->c0:Lcom/bytehamster/lib/preferencesearch/n;

    invoke-virtual {v1, v0}, Lcom/bytehamster/lib/preferencesearch/n;->b(Lcom/bytehamster/lib/preferencesearch/t$b;)V

    goto :goto_0

    .line 8
    :cond_0
    invoke-direct {p0}, Lcom/bytehamster/lib/preferencesearch/v;->g2()V

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 1
    sget p3, Lcom/bytehamster/lib/preferencesearch/r;->a:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2
    new-instance p2, Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-direct {p2, p1}, Lcom/bytehamster/lib/preferencesearch/v$c;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    .line 3
    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->a(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/ImageView;

    move-result-object p2

    new-instance p3, Lcom/bytehamster/lib/preferencesearch/d;

    invoke-direct {p3, p0}, Lcom/bytehamster/lib/preferencesearch/d;-><init>(Lcom/bytehamster/lib/preferencesearch/v;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p2}, Lcom/bytehamster/lib/preferencesearch/t;->i()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 5
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->b(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 6
    :cond_0
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p2}, Lcom/bytehamster/lib/preferencesearch/t;->d()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 7
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p2

    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p3}, Lcom/bytehamster/lib/preferencesearch/t;->d()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 8
    :cond_1
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p2}, Lcom/bytehamster/lib/preferencesearch/t;->e()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 9
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->d(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p3}, Lcom/bytehamster/lib/preferencesearch/t;->e()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    :cond_2
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->b(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/ImageView;

    move-result-object p2

    new-instance p3, Lcom/bytehamster/lib/preferencesearch/c;

    invoke-direct {p3, p0}, Lcom/bytehamster/lib/preferencesearch/c;-><init>(Lcom/bytehamster/lib/preferencesearch/v;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 11
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->e(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p2

    new-instance p3, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p3, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    .line 12
    new-instance p2, Lcom/bytehamster/lib/preferencesearch/u;

    invoke-direct {p2}, Lcom/bytehamster/lib/preferencesearch/u;-><init>()V

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->i0:Lcom/bytehamster/lib/preferencesearch/u;

    .line 13
    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p2, p3}, Lcom/bytehamster/lib/preferencesearch/u;->J(Lcom/bytehamster/lib/preferencesearch/t;)V

    .line 14
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->i0:Lcom/bytehamster/lib/preferencesearch/u;

    invoke-virtual {p2, p0}, Lcom/bytehamster/lib/preferencesearch/u;->I(Lcom/bytehamster/lib/preferencesearch/u$c;)V

    .line 15
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->e(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p2

    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/v;->i0:Lcom/bytehamster/lib/preferencesearch/u;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$g;)V

    .line 16
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p2

    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/v;->l0:Landroid/text/TextWatcher;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 17
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p2}, Lcom/bytehamster/lib/preferencesearch/t;->j()Z

    move-result p2

    if-nez p2, :cond_3

    .line 18
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->f(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/cardview/widget/CardView;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 19
    :cond_3
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->k0:Ljava/lang/CharSequence;

    if-eqz p2, :cond_4

    .line 20
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->g0:Lcom/bytehamster/lib/preferencesearch/v$c;

    invoke-static {p2}, Lcom/bytehamster/lib/preferencesearch/v$c;->c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;

    move-result-object p2

    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/v;->k0:Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 21
    :cond_4
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/v;->h0:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p2}, Lcom/bytehamster/lib/preferencesearch/t;->c()Lcom/bytehamster/lib/preferencesearch/y/b;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 22
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, p1, p2}, Lcom/bytehamster/lib/preferencesearch/y/a;->c(Landroid/content/Context;Landroid/view/View;Lcom/bytehamster/lib/preferencesearch/y/b;)V

    :cond_5
    return-object p1
.end method

.class public Lcom/bytehamster/lib/preferencesearch/w;
.super Ljava/lang/Object;
.source "SearchPreferenceResult.java"


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:I

.field private final c:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/w;->a:Ljava/lang/String;

    .line 3
    iput p2, p0, Lcom/bytehamster/lib/preferencesearch/w;->b:I

    .line 4
    iput-object p3, p0, Lcom/bytehamster/lib/preferencesearch/w;->c:Ljava/lang/String;

    return-void
.end method

.method private b(Landroidx/preference/g;)V
    .locals 8

    .line 1
    invoke-virtual {p0}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    if-nez v6, :cond_0

    const-string p1, "doHighlight"

    const-string v0, "Preference not found on given screen"

    .line 2
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3
    :cond_0
    invoke-virtual {p1}, Landroidx/preference/g;->W1()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$g;

    move-result-object v1

    .line 5
    instance-of v2, v1, Landroidx/preference/PreferenceGroup$c;

    if-eqz v2, :cond_1

    .line 6
    check-cast v1, Landroidx/preference/PreferenceGroup$c;

    .line 7
    invoke-interface {v1, v6}, Landroidx/preference/PreferenceGroup$c;->d(Landroidx/preference/Preference;)I

    move-result v4

    const/4 v1, -0x1

    if-eq v4, v1, :cond_1

    .line 8
    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->j1(I)V

    .line 9
    new-instance v7, Lcom/bytehamster/lib/preferencesearch/i;

    move-object v1, v7

    move-object v2, p0

    move-object v3, v0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/bytehamster/lib/preferencesearch/i;-><init>(Lcom/bytehamster/lib/preferencesearch/w;Landroidx/recyclerview/widget/RecyclerView;ILandroidx/preference/g;Landroidx/preference/Preference;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v7, v1, v2}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 10
    :cond_1
    invoke-direct {p0, p1, v6}, Lcom/bytehamster/lib/preferencesearch/w;->h(Landroidx/preference/g;Landroidx/preference/Preference;)V

    return-void
.end method

.method private h(Landroidx/preference/g;Landroidx/preference/Preference;)V
    .locals 5

    .line 1
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x1010036

    const/4 v3, 0x1

    .line 3
    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 4
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    iget v0, v0, Landroid/util/TypedValue;->data:I

    new-array v3, v3, [I

    const/4 v4, 0x0

    aput v2, v3, v4

    invoke-virtual {v1, v0, v3}, Landroid/app/Activity;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v0

    const v1, -0xc0ae4b

    .line 5
    invoke-virtual {v0, v4, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    .line 6
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 7
    invoke-virtual {p2}, Landroidx/preference/Preference;->o()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 8
    invoke-virtual {p2}, Landroidx/preference/Preference;->J()Z

    move-result v2

    .line 9
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/bytehamster/lib/preferencesearch/p;->a:I

    invoke-static {v3, v4}, Lb/a/k/a/a;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 10
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v3, v1, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 11
    invoke-virtual {p2, v3}, Landroidx/preference/Preference;->t0(Landroid/graphics/drawable/Drawable;)V

    .line 12
    invoke-virtual {p1, p2}, Landroidx/preference/g;->g2(Landroidx/preference/Preference;)V

    .line 13
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/bytehamster/lib/preferencesearch/g;

    invoke-direct {v1, p2, v0, v2}, Lcom/bytehamster/lib/preferencesearch/g;-><init>(Landroidx/preference/Preference;Landroid/graphics/drawable/Drawable;Z)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic i(Landroidx/recyclerview/widget/RecyclerView;ILandroidx/preference/g;Landroidx/preference/Preference;)V
    .locals 1

    .line 1
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->X(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->b:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 3
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p2, v0, :cond_0

    instance-of p2, p1, Landroid/graphics/drawable/RippleDrawable;

    if-eqz p2, :cond_0

    .line 4
    check-cast p1, Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {p0, p1}, Lcom/bytehamster/lib/preferencesearch/w;->c(Landroid/graphics/drawable/RippleDrawable;)V

    return-void

    .line 5
    :cond_0
    invoke-direct {p0, p3, p4}, Lcom/bytehamster/lib/preferencesearch/w;->h(Landroidx/preference/g;Landroidx/preference/Preference;)V

    return-void
.end method

.method static synthetic k(Landroid/graphics/drawable/RippleDrawable;)V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    .line 1
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/RippleDrawable;->setState([I)Z

    return-void
.end method

.method private synthetic l(Landroidx/preference/g;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/w;->b(Landroidx/preference/g;)V

    return-void
.end method

.method static synthetic n(Landroidx/preference/Preference;Landroid/graphics/drawable/Drawable;Z)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->t0(Landroid/graphics/drawable/Drawable;)V

    .line 2
    invoke-virtual {p0, p2}, Landroidx/preference/Preference;->u0(Z)V

    return-void
.end method


# virtual methods
.method public a(Landroidx/appcompat/app/e;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    const-string v1, "SearchPreferenceFragment"

    invoke-virtual {p1, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/fragment/app/x;->p(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    return-void
.end method

.method protected c(Landroid/graphics/drawable/RippleDrawable;)V
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 1
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 2
    fill-array-data v1, :array_0

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/RippleDrawable;->setState([I)Z

    .line 3
    new-instance v1, Lcom/bytehamster/lib/preferencesearch/f;

    invoke-direct {v1, p1}, Lcom/bytehamster/lib/preferencesearch/f;-><init>(Landroid/graphics/drawable/RippleDrawable;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    nop

    :array_0
    .array-data 4
        0x10100a7
        0x101009e
    .end array-data
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/w;->a:Ljava/lang/String;

    return-object v0
.end method

.method public e()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/bytehamster/lib/preferencesearch/w;->b:I

    return v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/w;->c:Ljava/lang/String;

    return-object v0
.end method

.method public g(Landroidx/preference/g;)V
    .locals 2

    .line 1
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/bytehamster/lib/preferencesearch/h;

    invoke-direct {v1, p0, p1}, Lcom/bytehamster/lib/preferencesearch/h;-><init>(Lcom/bytehamster/lib/preferencesearch/w;Landroidx/preference/g;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public synthetic j(Landroidx/recyclerview/widget/RecyclerView;ILandroidx/preference/g;Landroidx/preference/Preference;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytehamster/lib/preferencesearch/w;->i(Landroidx/recyclerview/widget/RecyclerView;ILandroidx/preference/g;Landroidx/preference/Preference;)V

    return-void
.end method

.method public synthetic m(Landroidx/preference/g;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytehamster/lib/preferencesearch/w;->l(Landroidx/preference/g;)V

    return-void
.end method

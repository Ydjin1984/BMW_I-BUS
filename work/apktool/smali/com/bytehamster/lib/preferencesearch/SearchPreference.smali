.class public Lcom/bytehamster/lib/preferencesearch/SearchPreference;
.super Landroidx/preference/Preference;
.source "SearchPreference.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private R:Lcom/bytehamster/lib/preferencesearch/t;

.field private S:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 12
    new-instance p1, Lcom/bytehamster/lib/preferencesearch/t;

    invoke-direct {p1}, Lcom/bytehamster/lib/preferencesearch/t;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->R:Lcom/bytehamster/lib/preferencesearch/t;

    const/4 p1, 0x0

    .line 13
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->S:Ljava/lang/String;

    .line 14
    sget p1, Lcom/bytehamster/lib/preferencesearch/r;->d:I

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->w0(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 6
    invoke-direct {p0, p1, p2}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 7
    new-instance p1, Lcom/bytehamster/lib/preferencesearch/t;

    invoke-direct {p1}, Lcom/bytehamster/lib/preferencesearch/t;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->R:Lcom/bytehamster/lib/preferencesearch/t;

    const/4 p1, 0x0

    .line 8
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->S:Ljava/lang/String;

    .line 9
    sget p1, Lcom/bytehamster/lib/preferencesearch/r;->d:I

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->w0(I)V

    .line 10
    invoke-direct {p0, p2}, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->N0(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 2
    new-instance p1, Lcom/bytehamster/lib/preferencesearch/t;

    invoke-direct {p1}, Lcom/bytehamster/lib/preferencesearch/t;-><init>()V

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->R:Lcom/bytehamster/lib/preferencesearch/t;

    const/4 p1, 0x0

    .line 3
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->S:Ljava/lang/String;

    .line 4
    sget p1, Lcom/bytehamster/lib/preferencesearch/r;->d:I

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->w0(I)V

    .line 5
    invoke-direct {p0, p2}, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->N0(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private N0(Landroid/util/AttributeSet;)V
    .locals 5

    .line 1
    invoke-virtual {p0}, Landroidx/preference/Preference;->k()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [I

    sget v3, Lcom/bytehamster/lib/preferencesearch/o;->b:I

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {v0, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2
    invoke-virtual {v0, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 3
    invoke-virtual {v0, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->S:Ljava/lang/String;

    .line 4
    iget-object v2, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->R:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {v0, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytehamster/lib/preferencesearch/t;->m(Ljava/lang/String;)V

    .line 5
    :cond_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 6
    invoke-virtual {p0}, Landroidx/preference/Preference;->k()Landroid/content/Context;

    move-result-object v0

    new-array v2, v1, [I

    sget v3, Lcom/bytehamster/lib/preferencesearch/o;->a:I

    aput v3, v2, v4

    invoke-virtual {v0, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 7
    invoke-virtual {v0, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 8
    iget-object v2, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->R:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {v0, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytehamster/lib/preferencesearch/t;->l(Ljava/lang/String;)V

    .line 9
    :cond_1
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 10
    invoke-virtual {p0}, Landroidx/preference/Preference;->k()Landroid/content/Context;

    move-result-object v0

    new-array v1, v1, [I

    sget v2, Lcom/bytehamster/lib/preferencesearch/o;->c:I

    aput v2, v1, v4

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 11
    invoke-virtual {p1, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 12
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->R:Lcom/bytehamster/lib/preferencesearch/t;

    invoke-virtual {p1, v4}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytehamster/lib/preferencesearch/t;->n(Ljava/lang/String;)V

    .line 13
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public M0()Lcom/bytehamster/lib/preferencesearch/t;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->R:Lcom/bytehamster/lib/preferencesearch/t;

    return-object v0
.end method

.method public T(Landroidx/preference/l;)V
    .locals 3

    .line 1
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->g:I

    invoke-virtual {p1, v0}, Landroidx/preference/l;->M(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const/4 v1, 0x0

    .line 2
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 3
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 4
    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5
    iget-object v2, p0, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->S:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 6
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 7
    :cond_0
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->h:I

    invoke-virtual {p1, v0}, Landroidx/preference/l;->M(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 8
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->b:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 9
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->b:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->M0()Lcom/bytehamster/lib/preferencesearch/t;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytehamster/lib/preferencesearch/t;->o()Lcom/bytehamster/lib/preferencesearch/v;

    return-void
.end method

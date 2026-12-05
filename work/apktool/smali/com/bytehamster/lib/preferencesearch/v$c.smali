.class Lcom/bytehamster/lib/preferencesearch/v$c;
.super Ljava/lang/Object;
.source "SearchPreferenceFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytehamster/lib/preferencesearch/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field private a:Landroid/widget/ImageView;

.field private b:Landroid/widget/ImageView;

.field private c:Landroid/widget/EditText;

.field private d:Landroidx/recyclerview/widget/RecyclerView;

.field private e:Landroid/widget/TextView;

.field private f:Landroidx/cardview/widget/CardView;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->c:Landroid/widget/EditText;

    .line 3
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->b:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->a:Landroid/widget/ImageView;

    .line 4
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->d:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->d:Landroidx/recyclerview/widget/RecyclerView;

    .line 5
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->e:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->b:Landroid/widget/ImageView;

    .line 6
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->f:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->e:Landroid/widget/TextView;

    .line 7
    sget v0, Lcom/bytehamster/lib/preferencesearch/q;->h:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/cardview/widget/CardView;

    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->f:Landroidx/cardview/widget/CardView;

    return-void
.end method

.method static synthetic a(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/ImageView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->a:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic b(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/ImageView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->b:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic c(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/EditText;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->c:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic d(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroid/widget/TextView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->e:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic e(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->d:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static synthetic f(Lcom/bytehamster/lib/preferencesearch/v$c;)Landroidx/cardview/widget/CardView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/bytehamster/lib/preferencesearch/v$c;->f:Landroidx/cardview/widget/CardView;

    return-object p0
.end method

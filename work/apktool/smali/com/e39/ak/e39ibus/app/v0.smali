.class public Lcom/e39/ak/e39ibus/app/v0;
.super Ljava/lang/Object;
.source "AppSelection.java"


# instance fields
.field a:Landroid/app/Activity;

.field b:Landroid/widget/ListView;

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/e39/ak/e39ibus/app/s1/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/v0;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/v0;->c:Ljava/util/List;

    return-object p0
.end method

.method private b(Landroid/app/AlertDialog;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v0;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/e39/ak/e39ibus/app/v0$c;

    invoke-direct {v1, p0, p2, p1}, Lcom/e39/ak/e39ibus/app/v0$c;-><init>(Lcom/e39/ak/e39ibus/app/v0;ILandroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private d()V
    .locals 2

    .line 1
    :try_start_0
    new-instance v0, Lcom/e39/ak/e39ibus/app/s1/d;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/s1/d;-><init>(Landroid/app/Activity;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/AsyncTask;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/v0;->c:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private e(Landroid/view/View;I)V
    .locals 7

    const v0, 0x7f0900e3

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v0;->b:Landroid/widget/ListView;

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 3
    new-instance p1, Lcom/e39/ak/e39ibus/app/v0$a;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/v0;->c:Ljava/util/List;

    const v4, 0x7f0c0074

    move-object v1, p1

    move-object v2, p0

    move v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/e39/ak/e39ibus/app/v0$a;-><init>(Lcom/e39/ak/e39ibus/app/v0;Landroid/content/Context;ILjava/util/List;I)V

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->c:Ljava/util/List;

    new-instance v2, Lcom/e39/ak/e39ibus/app/v0$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/v0$b;-><init>(Lcom/e39/ak/e39ibus/app/v0;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-le p2, v2, :cond_0

    .line 5
    new-instance p2, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/s1/c;-><init>()V

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    const v3, 0x7f120010

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p2, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p2, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    .line 8
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x1080028

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p2, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    .line 9
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v0;->c:Ljava/util/List;

    invoke-interface {v2, v1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 10
    new-instance p2, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/s1/c;-><init>()V

    .line 11
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    const v2, 0x7f120011

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    .line 12
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    .line 13
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x108000f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->c:Ljava/util/List;

    invoke-interface {v1, v0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_0

    .line 15
    :cond_0
    new-instance p2, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/s1/c;-><init>()V

    const-string v0, ""

    .line 16
    iput-object v0, p2, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    const v2, 0x7f120443

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x108005a

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p2, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v0;->c:Ljava/util/List;

    invoke-interface {v0, v1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 20
    :goto_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v0;->b:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method


# virtual methods
.method public c(I)V
    .locals 4

    .line 1
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c0026

    const/4 v3, 0x0

    .line 4
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 5
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/v0;->d()V

    .line 6
    invoke-direct {p0, v1, p1}, Lcom/e39/ak/e39ibus/app/v0;->e(Landroid/view/View;I)V

    .line 7
    invoke-direct {p0, v0, p1}, Lcom/e39/ak/e39ibus/app/v0;->b(Landroid/app/AlertDialog;I)V

    .line 8
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 9
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.class public Lcom/onegravity/colorpicker/a;
.super Ljava/lang/Object;
.source "ColorPicker.java"

# interfaces
.implements Lcom/onegravity/colorpicker/e;
.implements Landroid/widget/TabHost$OnTabChangeListener;


# static fields
.field private static b:I


# instance fields
.field private final c:I

.field private final d:Landroid/content/Context;

.field private final e:I

.field private f:I

.field private final g:Z

.field private h:Landroid/app/Dialog;

.field private final i:Lcom/onegravity/colorpicker/b;

.field private j:Lcom/onegravity/colorpicker/c;

.field private k:Lcom/onegravity/colorpicker/d;

.field private l:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;IZLcom/onegravity/colorpicker/b;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget v0, Lcom/onegravity/colorpicker/a;->b:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/onegravity/colorpicker/a;->b:I

    iput v0, p0, Lcom/onegravity/colorpicker/a;->c:I

    .line 3
    iput-object p1, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    .line 4
    iput p2, p0, Lcom/onegravity/colorpicker/a;->e:I

    .line 5
    iput p2, p0, Lcom/onegravity/colorpicker/a;->f:I

    .line 6
    iput-boolean p3, p0, Lcom/onegravity/colorpicker/a;->g:Z

    .line 7
    iput-object p4, p0, Lcom/onegravity/colorpicker/a;->i:Lcom/onegravity/colorpicker/b;

    return-void
.end method

.method static synthetic c(Lcom/onegravity/colorpicker/a;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/onegravity/colorpicker/a;->e:I

    return p0
.end method

.method static synthetic d(Lcom/onegravity/colorpicker/a;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/a;->l(I)V

    return-void
.end method

.method static synthetic e(Lcom/onegravity/colorpicker/a;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/onegravity/colorpicker/a;->f:I

    return p0
.end method

.method static synthetic f(Lcom/onegravity/colorpicker/a;)Lcom/onegravity/colorpicker/c;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/a;->j:Lcom/onegravity/colorpicker/c;

    return-object p0
.end method

.method static synthetic g(Lcom/onegravity/colorpicker/a;Lcom/onegravity/colorpicker/c;)Lcom/onegravity/colorpicker/c;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/a;->j:Lcom/onegravity/colorpicker/c;

    return-object p1
.end method

.method static synthetic h(Lcom/onegravity/colorpicker/a;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/onegravity/colorpicker/a;->g:Z

    return p0
.end method

.method static synthetic i(Lcom/onegravity/colorpicker/a;)Landroid/content/Context;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic j(Lcom/onegravity/colorpicker/a;)Lcom/onegravity/colorpicker/d;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/a;->k:Lcom/onegravity/colorpicker/d;

    return-object p0
.end method

.method static synthetic k(Lcom/onegravity/colorpicker/a;Lcom/onegravity/colorpicker/d;)Lcom/onegravity/colorpicker/d;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/a;->k:Lcom/onegravity/colorpicker/d;

    return-object p1
.end method

.method private l(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->i:Lcom/onegravity/colorpicker/b;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Lcom/onegravity/colorpicker/e;->b(I)V

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpicker/a;->i:Lcom/onegravity/colorpicker/b;

    invoke-interface {p1}, Lcom/onegravity/colorpicker/b;->a()V

    :cond_0
    return-void
.end method

.method private m(Landroid/view/View;)V
    .locals 5

    const v0, 0x1020012

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TabHost;

    .line 2
    invoke-virtual {p1}, Landroid/widget/TabHost;->setup()V

    .line 3
    invoke-virtual {p1}, Landroid/widget/TabHost;->clearAllTabs()V

    const/4 v0, 0x0

    .line 4
    invoke-virtual {p1, v0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 5
    new-instance v0, Lcom/onegravity/colorpicker/a$d;

    invoke-direct {v0, p0}, Lcom/onegravity/colorpicker/a$d;-><init>(Lcom/onegravity/colorpicker/a;)V

    const-string v1, "wheel"

    .line 6
    invoke-virtual {p1, v1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    sget v4, Lcom/onegravity/colorpicker/j;->b:I

    .line 7
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    .line 8
    invoke-virtual {v2, v0}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    .line 9
    invoke-virtual {p1, v2}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    const-string v2, "exact"

    .line 10
    invoke-virtual {p1, v2}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    sget v4, Lcom/onegravity/colorpicker/j;->a:I

    .line 11
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    .line 12
    invoke-virtual {v2, v0}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    .line 13
    invoke-virtual {p1, v0}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 14
    invoke-virtual {p1, p0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 15
    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->l:Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v1, v0

    .line 16
    :cond_0
    invoke-virtual {p1, v1}, Landroid/widget/TabHost;->setCurrentTabByTag(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public b(I)V
    .locals 1

    .line 1
    iput p1, p0, Lcom/onegravity/colorpicker/a;->f:I

    .line 2
    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->i:Lcom/onegravity/colorpicker/b;

    if-eqz v0, :cond_0

    .line 3
    invoke-interface {v0, p1}, Lcom/onegravity/colorpicker/e;->b(I)V

    :cond_0
    return-void
.end method

.method public n()I
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/onegravity/colorpicker/i;->b:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 2
    invoke-direct {p0, v0}, Lcom/onegravity/colorpicker/a;->m(Landroid/view/View;)V

    .line 3
    new-instance v1, Landroidx/appcompat/app/d$a;

    iget-object v2, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/appcompat/app/d$a;-><init>(Landroid/content/Context;)V

    .line 4
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/d$a;->r(Landroid/view/View;)Landroidx/appcompat/app/d$a;

    move-result-object v0

    const/4 v1, 0x1

    .line 5
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/d$a;->d(Z)Landroidx/appcompat/app/d$a;

    move-result-object v0

    new-instance v1, Lcom/onegravity/colorpicker/a$c;

    invoke-direct {v1, p0}, Lcom/onegravity/colorpicker/a$c;-><init>(Lcom/onegravity/colorpicker/a;)V

    const v2, 0x104000a

    .line 6
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/d$a;->m(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/d$a;

    move-result-object v0

    new-instance v1, Lcom/onegravity/colorpicker/a$b;

    invoke-direct {v1, p0}, Lcom/onegravity/colorpicker/a$b;-><init>(Lcom/onegravity/colorpicker/a;)V

    const/high16 v2, 0x1040000

    .line 7
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/d$a;->i(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/d$a;

    move-result-object v0

    new-instance v1, Lcom/onegravity/colorpicker/a$a;

    invoke-direct {v1, p0}, Lcom/onegravity/colorpicker/a$a;-><init>(Lcom/onegravity/colorpicker/a;)V

    .line 8
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/d$a;->k(Landroid/content/DialogInterface$OnCancelListener;)Landroidx/appcompat/app/d$a;

    move-result-object v0

    .line 9
    invoke-virtual {v0}, Landroidx/appcompat/app/d$a;->a()Landroidx/appcompat/app/d;

    move-result-object v0

    iput-object v0, p0, Lcom/onegravity/colorpicker/a;->h:Landroid/app/Dialog;

    const/4 v1, 0x0

    .line 10
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 11
    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->h:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 12
    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->h:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x20008

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 13
    iget v0, p0, Lcom/onegravity/colorpicker/a;->c:I

    return v0
.end method

.method public onTabChanged(Ljava/lang/String;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/a;->l:Ljava/lang/String;

    const-string v0, "wheel"

    .line 2
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->j:Lcom/onegravity/colorpicker/c;

    if-eqz v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpicker/a;->k:Lcom/onegravity/colorpicker/d;

    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/d;->k(Landroid/content/Context;)V

    .line 4
    iget-object p1, p0, Lcom/onegravity/colorpicker/a;->j:Lcom/onegravity/colorpicker/c;

    iget v0, p0, Lcom/onegravity/colorpicker/a;->f:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/c;->a(I)V

    goto :goto_0

    :cond_0
    const-string v0, "exact"

    .line 5
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/onegravity/colorpicker/a;->k:Lcom/onegravity/colorpicker/d;

    if-eqz p1, :cond_1

    .line 6
    iget-object p1, p0, Lcom/onegravity/colorpicker/a;->j:Lcom/onegravity/colorpicker/c;

    invoke-virtual {p1}, Lcom/onegravity/colorpicker/c;->c()V

    .line 7
    iget-object p1, p0, Lcom/onegravity/colorpicker/a;->k:Lcom/onegravity/colorpicker/d;

    iget-object v0, p0, Lcom/onegravity/colorpicker/a;->d:Landroid/content/Context;

    iget v1, p0, Lcom/onegravity/colorpicker/a;->f:I

    invoke-virtual {p1, v0, v1}, Lcom/onegravity/colorpicker/d;->i(Landroid/content/Context;I)V

    :cond_1
    :goto_0
    return-void
.end method

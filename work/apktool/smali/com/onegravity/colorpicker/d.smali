.class public Lcom/onegravity/colorpicker/d;
.super Ljava/lang/Object;
.source "ExactComponent.java"


# instance fields
.field private final a:Lcom/onegravity/colorpicker/e;

.field private b:Landroid/widget/EditText;

.field private c:Landroid/widget/EditText;

.field private d:Landroid/widget/EditText;

.field private e:Landroid/widget/EditText;

.field private f:Lcom/onegravity/colorpicker/ColorWheelView;

.field private final g:I

.field private final h:Z

.field private i:I

.field private j:Z

.field private final k:Landroid/text/TextWatcher;


# direct methods
.method constructor <init>(IIZLcom/onegravity/colorpicker/e;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lcom/onegravity/colorpicker/d$a;

    invoke-direct {v0, p0}, Lcom/onegravity/colorpicker/d$a;-><init>(Lcom/onegravity/colorpicker/d;)V

    iput-object v0, p0, Lcom/onegravity/colorpicker/d;->k:Landroid/text/TextWatcher;

    .line 3
    iput p1, p0, Lcom/onegravity/colorpicker/d;->g:I

    .line 4
    iput p2, p0, Lcom/onegravity/colorpicker/d;->i:I

    .line 5
    iput-boolean p3, p0, Lcom/onegravity/colorpicker/d;->h:Z

    .line 6
    iput-object p4, p0, Lcom/onegravity/colorpicker/d;->a:Lcom/onegravity/colorpicker/e;

    return-void
.end method

.method static synthetic a(Lcom/onegravity/colorpicker/d;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/onegravity/colorpicker/d;->j:Z

    return p0
.end method

.method static synthetic b(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/d;->b:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic c(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/d;->c:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic d(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/d;->d:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic e(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/d;->e:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic f(Lcom/onegravity/colorpicker/d;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/onegravity/colorpicker/d;->h:Z

    return p0
.end method

.method static synthetic g(Lcom/onegravity/colorpicker/d;)Lcom/onegravity/colorpicker/ColorWheelView;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/d;->f:Lcom/onegravity/colorpicker/ColorWheelView;

    return-object p0
.end method

.method static synthetic h(Lcom/onegravity/colorpicker/d;)Lcom/onegravity/colorpicker/e;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/onegravity/colorpicker/d;->a:Lcom/onegravity/colorpicker/e;

    return-object p0
.end method

.method private l(I)V
    .locals 4

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/onegravity/colorpicker/d;->j:Z

    .line 2
    invoke-static {p1}, Lcom/onegravity/colorpicker/m;->b(I)[Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->b:Landroid/widget/EditText;

    const/4 v2, 0x0

    aget-object v3, p1, v2

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->c:Landroid/widget/EditText;

    aget-object v0, p1, v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->d:Landroid/widget/EditText;

    const/4 v1, 0x2

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->e:Landroid/widget/EditText;

    const/4 v1, 0x3

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iput-boolean v2, p0, Lcom/onegravity/colorpicker/d;->j:Z

    return-void
.end method


# virtual methods
.method i(Landroid/content/Context;I)V
    .locals 1

    .line 1
    iput p2, p0, Lcom/onegravity/colorpicker/d;->i:I

    .line 2
    invoke-direct {p0, p2}, Lcom/onegravity/colorpicker/d;->l(I)V

    .line 3
    iget-object p2, p0, Lcom/onegravity/colorpicker/d;->f:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/d;->g:I

    invoke-virtual {p2, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setOldCenterColor(I)V

    .line 4
    iget-object p2, p0, Lcom/onegravity/colorpicker/d;->f:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/d;->i:I

    invoke-virtual {p2, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    const-string p2, "input_method"

    .line 5
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 6
    iget-object p2, p0, Lcom/onegravity/colorpicker/d;->c:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method j(Landroid/content/Context;)Landroid/view/View;
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/onegravity/colorpicker/i;->a:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 2
    sget v0, Lcom/onegravity/colorpicker/h;->b:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/onegravity/colorpicker/d;->b:Landroid/widget/EditText;

    .line 3
    sget v0, Lcom/onegravity/colorpicker/h;->e:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/onegravity/colorpicker/d;->c:Landroid/widget/EditText;

    .line 4
    sget v0, Lcom/onegravity/colorpicker/h;->d:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/onegravity/colorpicker/d;->d:Landroid/widget/EditText;

    .line 5
    sget v0, Lcom/onegravity/colorpicker/h;->c:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/onegravity/colorpicker/d;->e:Landroid/widget/EditText;

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/text/InputFilter;

    .line 6
    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 7
    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->b:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 8
    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->c:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 9
    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->d:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 10
    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->e:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 11
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->b:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/onegravity/colorpicker/d;->h:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setVisibility(I)V

    .line 12
    iget v0, p0, Lcom/onegravity/colorpicker/d;->g:I

    invoke-direct {p0, v0}, Lcom/onegravity/colorpicker/d;->l(I)V

    .line 13
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->b:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->k:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 14
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->c:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->k:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 15
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->d:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->k:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 16
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->e:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/onegravity/colorpicker/d;->k:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 17
    sget v0, Lcom/onegravity/colorpicker/h;->h:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/onegravity/colorpicker/ColorWheelView;

    iput-object v0, p0, Lcom/onegravity/colorpicker/d;->f:Lcom/onegravity/colorpicker/ColorWheelView;

    .line 18
    iget v1, p0, Lcom/onegravity/colorpicker/d;->g:I

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ColorWheelView;->setOldCenterColor(I)V

    .line 19
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->f:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v1, p0, Lcom/onegravity/colorpicker/d;->i:I

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    return-object p1
.end method

.method k(Landroid/content/Context;)V
    .locals 2

    const-string v0, "input_method"

    .line 1
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 2
    iget-object v0, p0, Lcom/onegravity/colorpicker/d;->b:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

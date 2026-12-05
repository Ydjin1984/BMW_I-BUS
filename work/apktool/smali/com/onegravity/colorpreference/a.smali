.class public Lcom/onegravity/colorpreference/a;
.super Landroid/app/DialogFragment;
.source "ColorDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/onegravity/colorpreference/a$a;
    }
.end annotation


# instance fields
.field private b:Landroid/widget/GridLayout;

.field private c:Lcom/onegravity/colorpreference/a$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    return-void
.end method

.method private b()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpreference/a;->c:Lcom/onegravity/colorpreference/a$a;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/onegravity/colorpreference/a;->b:Landroid/widget/GridLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroid/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 3
    :cond_1
    iget-object v1, p0, Lcom/onegravity/colorpreference/a;->b:Landroid/widget/GridLayout;

    invoke-virtual {v1}, Landroid/widget/GridLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 4
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 5
    iget-object v3, p0, Lcom/onegravity/colorpreference/a;->b:Landroid/widget/GridLayout;

    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v5, -0x80000000

    .line 6
    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 7
    invoke-static {v2, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 8
    invoke-virtual {v3, v4, v2}, Landroid/widget/GridLayout;->measure(II)V

    .line 9
    iget-object v2, p0, Lcom/onegravity/colorpreference/a;->b:Landroid/widget/GridLayout;

    invoke-virtual {v2}, Landroid/widget/GridLayout;->getMeasuredWidth()I

    move-result v2

    .line 10
    iget-object v3, p0, Lcom/onegravity/colorpreference/a;->b:Landroid/widget/GridLayout;

    invoke-virtual {v3}, Landroid/widget/GridLayout;->getMeasuredHeight()I

    move-result v3

    .line 11
    sget v4, Lcom/onegravity/colorpicker/g;->g:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v2, v1

    add-int/2addr v3, v1

    .line 12
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/Window;->setLayout(II)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public a(Lcom/onegravity/colorpreference/a$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpreference/a;->c:Lcom/onegravity/colorpreference/a$a;

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onAttach(Landroid/content/Context;)V

    .line 2
    instance-of v0, p1, Lcom/onegravity/colorpreference/a$a;

    if-eqz v0, :cond_0

    .line 3
    check-cast p1, Lcom/onegravity/colorpreference/a$a;

    invoke-virtual {p0, p1}, Lcom/onegravity/colorpreference/a;->a(Lcom/onegravity/colorpreference/a$a;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/app/DialogFragment;->onStart()V

    .line 2
    invoke-direct {p0}, Lcom/onegravity/colorpreference/a;->b()V

    return-void
.end method

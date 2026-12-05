.class public Lcom/bytehamster/lib/preferencesearch/y/a;
.super Ljava/lang/Object;
.source "AnimationUtils.java"


# direct methods
.method static synthetic a(Landroid/view/View;III)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3}, Lcom/bytehamster/lib/preferencesearch/y/a;->d(Landroid/view/View;III)V

    return-void
.end method

.method private static b(Landroid/view/View;)I
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 2
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_0

    .line 3
    check-cast p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static c(Landroid/content/Context;Landroid/view/View;Lcom/bytehamster/lib/preferencesearch/y/b;)V
    .locals 7

    .line 1
    invoke-virtual {p2}, Lcom/bytehamster/lib/preferencesearch/y/b;->l()I

    move-result v4

    .line 2
    invoke-static {p1}, Lcom/bytehamster/lib/preferencesearch/y/a;->b(Landroid/view/View;)I

    move-result v5

    .line 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 4
    new-instance v6, Lcom/bytehamster/lib/preferencesearch/y/a$a;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytehamster/lib/preferencesearch/y/a$a;-><init>(Landroid/view/View;Lcom/bytehamster/lib/preferencesearch/y/b;Landroid/content/Context;II)V

    invoke-virtual {p1, v6}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_0
    return-void
.end method

.method private static d(Landroid/view/View;III)V
    .locals 3

    .line 1
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 p1, 0x1

    aput p2, v1, p1

    .line 2
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    .line 3
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    .line 4
    new-instance p1, Lcom/bytehamster/lib/preferencesearch/y/a$b;

    invoke-direct {p1, p0}, Lcom/bytehamster/lib/preferencesearch/y/a$b;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    int-to-long p0, p3

    .line 5
    invoke-virtual {v0, p0, p1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 6
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

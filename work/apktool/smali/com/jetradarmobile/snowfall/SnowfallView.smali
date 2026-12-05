.class public final Lcom/jetradarmobile/snowfall/SnowfallView;
.super Landroid/view/View;
.source "SnowfallView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jetradarmobile/snowfall/SnowfallView$a;
    }
.end annotation


# instance fields
.field private final b:I

.field private final c:I

.field private final d:I

.field private final e:I

.field private final f:I

.field private final g:I

.field private final h:I

.field private final i:I

.field private final j:Z

.field private final k:Z

.field private final l:I

.field private final m:Landroid/graphics/Bitmap;

.field private final n:I

.field private final o:I

.field private final p:I

.field private final q:I

.field private final r:I

.field private final s:I

.field private final t:I

.field private final u:Z

.field private final v:Z

.field private w:Lcom/jetradarmobile/snowfall/SnowfallView$a;

.field private x:[Lcom/jetradarmobile/snowfall/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attrs"

    invoke-static {p2, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 v0, 0xc8

    .line 2
    iput v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->b:I

    const/16 v1, 0x96

    .line 3
    iput v1, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->c:I

    const/16 v2, 0xfa

    .line 4
    iput v2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->d:I

    const/16 v3, 0xa

    .line 5
    iput v3, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->e:I

    const/4 v4, 0x2

    .line 6
    iput v4, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->f:I

    const/16 v5, 0x8

    .line 7
    iput v5, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->g:I

    .line 8
    iput v4, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->h:I

    .line 9
    iput v5, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->i:I

    .line 10
    sget-object v6, Lcom/jetradarmobile/snowfall/b;->a:[I

    invoke-virtual {p1, p2, v6}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 11
    :try_start_0
    sget p2, Lcom/jetradarmobile/snowfall/b;->l:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->l:I

    .line 12
    sget p2, Lcom/jetradarmobile/snowfall/b;->e:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-static {p2}, Lcom/jetradarmobile/snowfall/a;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-object p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->m:Landroid/graphics/Bitmap;

    .line 13
    sget p2, Lcom/jetradarmobile/snowfall/b;->c:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->n:I

    .line 14
    sget p2, Lcom/jetradarmobile/snowfall/b;->b:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->o:I

    .line 15
    sget p2, Lcom/jetradarmobile/snowfall/b;->d:I

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->p:I

    .line 16
    sget p2, Lcom/jetradarmobile/snowfall/b;->g:I

    invoke-direct {p0, v4}, Lcom/jetradarmobile/snowfall/SnowfallView;->b(I)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->q:I

    .line 17
    sget p2, Lcom/jetradarmobile/snowfall/b;->f:I

    invoke-direct {p0, v5}, Lcom/jetradarmobile/snowfall/SnowfallView;->b(I)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->r:I

    .line 18
    sget p2, Lcom/jetradarmobile/snowfall/b;->i:I

    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->s:I

    .line 19
    sget p2, Lcom/jetradarmobile/snowfall/b;->h:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->t:I

    .line 20
    sget p2, Lcom/jetradarmobile/snowfall/b;->k:I

    iget-boolean v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->j:Z

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->u:Z

    .line 21
    sget p2, Lcom/jetradarmobile/snowfall/b;->j:I

    iget-boolean v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->k:Z

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->v:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method private final a()[Lcom/jetradarmobile/snowfall/d;
    .locals 14

    .line 1
    new-instance v13, Lcom/jetradarmobile/snowfall/d$a;

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 4
    iget-object v3, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->m:Landroid/graphics/Bitmap;

    .line 5
    iget v4, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->n:I

    .line 6
    iget v5, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->o:I

    .line 7
    iget v6, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->p:I

    .line 8
    iget v7, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->q:I

    .line 9
    iget v8, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->r:I

    .line 10
    iget v9, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->s:I

    .line 11
    iget v10, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->t:I

    .line 12
    iget-boolean v11, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->u:Z

    .line 13
    iget-boolean v12, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->v:Z

    move-object v0, v13

    .line 14
    invoke-direct/range {v0 .. v12}, Lcom/jetradarmobile/snowfall/d$a;-><init>(IILandroid/graphics/Bitmap;IIIIIIIZZ)V

    .line 15
    iget v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->l:I

    .line 16
    new-array v1, v0, [Lcom/jetradarmobile/snowfall/d;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 17
    new-instance v3, Lcom/jetradarmobile/snowfall/d;

    invoke-direct {v3, v13}, Lcom/jetradarmobile/snowfall/d;-><init>(Lcom/jetradarmobile/snowfall/d$a;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private final b(I)I
    .locals 2

    int-to-float p1, p1

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "resources"

    invoke-static {v0, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private final c()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->x:[Lcom/jetradarmobile/snowfall/d;

    if-eqz v0, :cond_1

    .line 2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 4
    invoke-virtual {v4}, Lcom/jetradarmobile/snowfall/d;->d()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    if-eqz v1, :cond_4

    .line 5
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-ne v0, v2, :cond_4

    .line 6
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->w:Lcom/jetradarmobile/snowfall/SnowfallView$a;

    if-nez v0, :cond_3

    const-string v2, "updateSnowflakesThread"

    invoke-static {v2}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/SnowfallView$a;->a()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/jetradarmobile/snowfall/SnowfallView$b;

    invoke-direct {v2, p0, v1}, Lcom/jetradarmobile/snowfall/SnowfallView$b;-><init>(Lcom/jetradarmobile/snowfall/SnowfallView;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 2
    new-instance v0, Lcom/jetradarmobile/snowfall/SnowfallView$a;

    invoke-direct {v0}, Lcom/jetradarmobile/snowfall/SnowfallView$a;-><init>()V

    iput-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->w:Lcom/jetradarmobile/snowfall/SnowfallView$a;

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->w:Lcom/jetradarmobile/snowfall/SnowfallView$a;

    if-nez v0, :cond_0

    const-string v1, "updateSnowflakesThread"

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 2
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->x:[Lcom/jetradarmobile/snowfall/d;

    if-eqz v0, :cond_2

    .line 4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 5
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 6
    invoke-virtual {v4}, Lcom/jetradarmobile/snowfall/d;->d()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    if-eqz v1, :cond_5

    .line 7
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-ne v0, v2, :cond_5

    .line 8
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jetradarmobile/snowfall/d;

    .line 9
    invoke-virtual {v1, p1}, Lcom/jetradarmobile/snowfall/d;->a(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 10
    :cond_4
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/SnowfallView;->c()V

    goto :goto_2

    :cond_5
    const/16 p1, 0x8

    .line 11
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/SnowfallView;->a()[Lcom/jetradarmobile/snowfall/d;

    move-result-object p1

    iput-object p1, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->x:[Lcom/jetradarmobile/snowfall/d;

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 4

    const-string v0, "changedView"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    if-ne p1, p0, :cond_0

    const/16 p1, 0x8

    if-ne p2, p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/jetradarmobile/snowfall/SnowfallView;->x:[Lcom/jetradarmobile/snowfall/d;

    if-eqz p1, :cond_0

    .line 3
    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget-object v1, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 4
    invoke-static {v1, v2, v3, v2}, Lcom/jetradarmobile/snowfall/d;->f(Lcom/jetradarmobile/snowfall/d;Ljava/lang/Double;ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

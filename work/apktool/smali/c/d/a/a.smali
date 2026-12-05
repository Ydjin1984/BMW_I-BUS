.class public Lc/d/a/a;
.super Landroid/graphics/drawable/Drawable;
.source "AlphaPatternDrawable.java"


# instance fields
.field private final a:I

.field private final b:Landroid/graphics/Paint;

.field private final c:Landroid/graphics/Paint;

.field private final d:Landroid/graphics/Paint;

.field private e:I

.field private f:I

.field private g:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 2
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lc/d/a/a;->b:Landroid/graphics/Paint;

    .line 3
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lc/d/a/a;->c:Landroid/graphics/Paint;

    .line 4
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lc/d/a/a;->d:Landroid/graphics/Paint;

    .line 5
    invoke-static {p1}, Lcom/onegravity/colorpicker/m;->d(Landroid/content/Context;)F

    move-result p1

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float p1, p1, v2

    float-to-int p1, p1

    .line 6
    iput p1, p0, Lc/d/a/a;->a:I

    const/4 p1, -0x1

    .line 7
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const p1, -0x343435

    .line 8
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private b()V
    .locals 10

    .line 1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_3

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Lcom/onegravity/colorpicker/m;->a(II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lc/d/a/a;->g:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    return-void

    .line 3
    :cond_1
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lc/d/a/a;->g:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 4
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 5
    :goto_0
    iget v5, p0, Lc/d/a/a;->f:I

    if-gt v4, v5, :cond_4

    move v6, v3

    const/4 v5, 0x0

    .line 6
    :goto_1
    iget v7, p0, Lc/d/a/a;->e:I

    if-gt v5, v7, :cond_3

    .line 7
    iget v7, p0, Lc/d/a/a;->a:I

    mul-int v8, v4, v7

    iput v8, v1, Landroid/graphics/Rect;->top:I

    mul-int v9, v5, v7

    .line 8
    iput v9, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v8, v7

    .line 9
    iput v8, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v9, v7

    .line 10
    iput v9, v1, Landroid/graphics/Rect;->right:I

    if-eqz v6, :cond_2

    .line 11
    iget-object v7, p0, Lc/d/a/a;->c:Landroid/graphics/Paint;

    goto :goto_2

    :cond_2
    iget-object v7, p0, Lc/d/a/a;->d:Landroid/graphics/Paint;

    :goto_2
    invoke-virtual {v0, v1, v7}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    xor-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    xor-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    return-void
.end method


# virtual methods
.method public a(II)Landroid/graphics/Bitmap;
    .locals 11

    const/4 v0, 0x0

    if-lez p1, :cond_5

    if-gtz p2, :cond_0

    goto :goto_3

    .line 1
    :cond_0
    invoke-static {p1, p2}, Lcom/onegravity/colorpicker/m;->a(II)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 2
    :cond_1
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-double v2, p1

    .line 3
    iget p1, p0, Lc/d/a/a;->a:I

    int-to-double v4, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p1, v2

    .line 4
    iget v2, p0, Lc/d/a/a;->a:I

    div-int/2addr p2, v2

    int-to-double v2, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p2, v2

    .line 5
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_0
    if-gt v5, p2, :cond_4

    move v7, v4

    const/4 v6, 0x0

    :goto_1
    if-gt v6, p1, :cond_3

    .line 6
    iget v8, p0, Lc/d/a/a;->a:I

    mul-int v9, v5, v8

    iput v9, v2, Landroid/graphics/Rect;->top:I

    mul-int v10, v6, v8

    .line 7
    iput v10, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v9, v8

    .line 8
    iput v9, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v10, v8

    .line 9
    iput v10, v2, Landroid/graphics/Rect;->right:I

    if-eqz v7, :cond_2

    .line 10
    iget-object v8, p0, Lc/d/a/a;->c:Landroid/graphics/Paint;

    goto :goto_2

    :cond_2
    iget-object v8, p0, Lc/d/a/a;->d:Landroid/graphics/Paint;

    :goto_2
    invoke-virtual {v0, v2, v8}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    xor-int/lit8 v7, v7, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    xor-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    return-object v1

    :cond_5
    :goto_3
    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lc/d/a/a;->g:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, p0, Lc/d/a/a;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 5

    .line 1
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 2
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 3
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-double v1, p1

    .line 4
    iget p1, p0, Lc/d/a/a;->a:I

    int-to-double v3, p1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int p1, v1

    iput p1, p0, Lc/d/a/a;->e:I

    .line 5
    iget p1, p0, Lc/d/a/a;->a:I

    div-int/2addr v0, p1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p0, Lc/d/a/a;->f:I

    .line 6
    invoke-direct {p0}, Lc/d/a/a;->b()V

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

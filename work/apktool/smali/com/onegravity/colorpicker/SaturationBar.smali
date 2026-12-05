.class public Lcom/onegravity/colorpicker/SaturationBar;
.super Landroid/view/View;
.source "SaturationBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/onegravity/colorpicker/SaturationBar$a;
    }
.end annotation


# instance fields
.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:Landroid/graphics/Paint;

.field private i:Landroid/graphics/Paint;

.field private j:Landroid/graphics/Paint;

.field private k:Landroid/graphics/RectF;

.field private l:Landroid/graphics/Shader;

.field private m:Z

.field private n:I

.field private o:[F

.field private p:F

.field private q:F

.field private r:Lcom/onegravity/colorpicker/ColorWheelView;

.field private s:Z

.field private t:Lcom/onegravity/colorpicker/SaturationBar$a;

.field private u:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->k:Landroid/graphics/RectF;

    const/4 p1, 0x3

    new-array p1, p1, [F

    .line 3
    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->o:[F

    const/4 p1, 0x0

    .line 4
    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    const/4 p1, 0x0

    .line 5
    invoke-direct {p0, p2, p1}, Lcom/onegravity/colorpicker/SaturationBar;->b(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private a(I)V
    .locals 3

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    sub-int/2addr p1, v0

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 2
    :cond_0
    iget v1, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    if-le p1, v1, :cond_1

    move p1, v1

    :cond_1
    :goto_0
    const/4 v1, 0x3

    new-array v1, v1, [F

    .line 3
    iget-object v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->o:[F

    aget v2, v2, v0

    aput v2, v1, v0

    const/4 v0, 0x1

    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->p:F

    int-to-float p1, p1

    mul-float v2, v2, p1

    aput v2, v1, v0

    const/4 p1, 0x2

    const/high16 v0, 0x3f800000    # 1.0f

    aput v0, v1, p1

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    return-void
.end method

.method private b(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/onegravity/colorpicker/k;->v:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 3
    sget v0, Lcom/onegravity/colorpicker/k;->A:I

    sget v1, Lcom/onegravity/colorpicker/g;->d:I

    .line 4
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 5
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->b:I

    .line 6
    sget v0, Lcom/onegravity/colorpicker/k;->w:I

    sget v1, Lcom/onegravity/colorpicker/g;->a:I

    .line 7
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 8
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    .line 9
    iput v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->d:I

    .line 10
    sget v0, Lcom/onegravity/colorpicker/k;->z:I

    sget v1, Lcom/onegravity/colorpicker/g;->c:I

    .line 11
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 12
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->e:I

    .line 13
    sget v0, Lcom/onegravity/colorpicker/k;->y:I

    sget v1, Lcom/onegravity/colorpicker/g;->b:I

    .line 14
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    .line 15
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    .line 16
    sget p2, Lcom/onegravity/colorpicker/k;->x:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    .line 17
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 18
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->h:Landroid/graphics/Paint;

    .line 19
    iget-object p2, p0, Lcom/onegravity/colorpicker/SaturationBar;->l:Landroid/graphics/Shader;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 20
    iget p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    iget p2, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    .line 21
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->j:Landroid/graphics/Paint;

    const/high16 p2, -0x1000000

    .line 22
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 23
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->j:Landroid/graphics/Paint;

    const/16 p2, 0x50

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    const p2, -0x7e0100

    .line 25
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 26
    iget p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    int-to-float p2, p1

    const/high16 v0, 0x3f800000    # 1.0f

    div-float p2, v0, p2

    iput p2, p0, Lcom/onegravity/colorpicker/SaturationBar;->p:F

    int-to-float p1, p1

    div-float/2addr p1, v0

    .line 27
    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->q:F

    return-void
.end method


# virtual methods
.method public getColor()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    return v0
.end method

.method public getOnSaturationChangedListener()Lcom/onegravity/colorpicker/SaturationBar$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->t:Lcom/onegravity/colorpicker/SaturationBar$a;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->k:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/onegravity/colorpicker/SaturationBar;->h:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 3
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    .line 4
    iget v1, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    goto :goto_0

    .line 5
    :cond_0
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    .line 6
    iget v1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    :goto_0
    int-to-float v0, v0

    int-to-float v1, v1

    .line 7
    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/SaturationBar;->j:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 8
    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->e:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->d:I

    iget v1, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 2
    iget-boolean v1, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    move p1, p2

    .line 3
    :goto_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    .line 4
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne p2, v1, :cond_1

    move v0, p1

    goto :goto_1

    :cond_1
    const/high16 v1, -0x80000000

    if-ne p2, v1, :cond_2

    .line 5
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 6
    :cond_2
    :goto_1
    iget p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    mul-int/lit8 p1, p1, 0x2

    sub-int/2addr v0, p1

    .line 7
    iput v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    .line 8
    iget-boolean p2, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    if-nez p2, :cond_3

    add-int/2addr v0, p1

    .line 9
    invoke-virtual {p0, p1, v0}, Landroid/view/View;->setMeasuredDimension(II)V

    goto :goto_2

    :cond_3
    add-int/2addr v0, p1

    .line 10
    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    :goto_2
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .line 1
    check-cast p1, Landroid/os/Bundle;

    const-string v0, "parent"

    .line 2
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    .line 3
    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    const-string v0, "color"

    .line 4
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloatArray(Ljava/lang/String;)[F

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/onegravity/colorpicker/SaturationBar;->setColor(I)V

    const-string v0, "saturation"

    .line 5
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/onegravity/colorpicker/SaturationBar;->setSaturation(F)V

    const-string v0, "orientation"

    const/4 v1, 0x1

    .line 6
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 2
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "parent"

    .line 3
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 4
    iget-object v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->o:[F

    const-string v2, "color"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putFloatArray(Ljava/lang/String;[F)V

    .line 5
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    const-string v2, "orientation"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 6
    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-static {v2, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v2, 0x1

    .line 7
    aget v0, v0, v2

    const-string v2, "saturation"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 22

    move-object/from16 v0, p0

    .line 1
    invoke-super/range {p0 .. p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2
    iget-boolean v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 3
    iget v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    iget v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    add-int/2addr v1, v3

    .line 4
    iget v4, v0, Lcom/onegravity/colorpicker/SaturationBar;->b:I

    mul-int/lit8 v5, v3, 0x2

    sub-int v5, p1, v5

    .line 5
    iput v5, v0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    .line 6
    iget-object v6, v0, Lcom/onegravity/colorpicker/SaturationBar;->k:Landroid/graphics/RectF;

    int-to-float v7, v3

    div-int/lit8 v8, v4, 0x2

    sub-int v8, v3, v8

    int-to-float v8, v8

    add-int/2addr v5, v3

    int-to-float v5, v5

    div-int/lit8 v9, v4, 0x2

    add-int/2addr v3, v9

    int-to-float v3, v3

    invoke-virtual {v6, v7, v8, v5, v3}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_0

    .line 7
    :cond_0
    iget v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->b:I

    .line 8
    iget v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    iget v4, v0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    add-int/2addr v3, v4

    mul-int/lit8 v5, v4, 0x2

    sub-int v5, p2, v5

    .line 9
    iput v5, v0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    .line 10
    iget-object v6, v0, Lcom/onegravity/colorpicker/SaturationBar;->k:Landroid/graphics/RectF;

    int-to-float v7, v4

    div-int/lit8 v8, v1, 0x2

    sub-int v8, v4, v8

    int-to-float v8, v8

    div-int/lit8 v9, v1, 0x2

    add-int/2addr v9, v4

    int-to-float v9, v9

    add-int/2addr v5, v4

    int-to-float v4, v5

    invoke-virtual {v6, v7, v8, v9, v4}, Landroid/graphics/RectF;->set(FFFF)V

    move v4, v3

    .line 11
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isInEditMode()Z

    move-result v3

    const/4 v5, 0x2

    if-nez v3, :cond_1

    .line 12
    new-instance v3, Landroid/graphics/LinearGradient;

    iget v6, v0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    int-to-float v7, v6

    const/4 v8, 0x0

    int-to-float v9, v1

    int-to-float v10, v4

    new-array v11, v5, [I

    const/4 v1, 0x0

    const/4 v4, -0x1

    aput v4, v11, v1

    const/16 v1, 0xff

    iget-object v4, v0, Lcom/onegravity/colorpicker/SaturationBar;->o:[F

    .line 13
    invoke-static {v1, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v1

    aput v1, v11, v2

    const/4 v12, 0x0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v6, v3

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->l:Landroid/graphics/Shader;

    goto :goto_1

    .line 14
    :cond_1
    new-instance v3, Landroid/graphics/LinearGradient;

    iget v6, v0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    int-to-float v15, v6

    const/16 v16, 0x0

    int-to-float v1, v1

    int-to-float v4, v4

    new-array v5, v5, [I

    fill-array-data v5, :array_0

    const/16 v20, 0x0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v14, v3

    move/from16 v17, v1

    move/from16 v18, v4

    move-object/from16 v19, v5

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->l:Landroid/graphics/Shader;

    const v1, -0x7e0100

    .line 15
    iget-object v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->o:[F

    invoke-static {v1, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 16
    :goto_1
    iget-object v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->h:Landroid/graphics/Paint;

    iget-object v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->l:Landroid/graphics/Shader;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 17
    iget v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    int-to-float v3, v1

    const/high16 v4, 0x3f800000    # 1.0f

    div-float v3, v4, v3

    iput v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->p:F

    int-to-float v1, v1

    div-float/2addr v1, v4

    .line 18
    iput v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->q:F

    const/4 v1, 0x3

    new-array v1, v1, [F

    .line 19
    iget v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-static {v3, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 20
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isInEditMode()Z

    move-result v3

    if-nez v3, :cond_2

    .line 21
    iget v3, v0, Lcom/onegravity/colorpicker/SaturationBar;->q:F

    aget v1, v1, v2

    mul-float v3, v3, v1

    iget v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    int-to-float v1, v1

    add-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    goto :goto_2

    .line 22
    :cond_2
    iget v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    iget v2, v0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    :goto_2
    return-void

    :array_0
    .array-data 4
        -0x1
        -0x7e0100
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 2
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    if-ne v0, v1, :cond_0

    .line 3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 5
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_a

    if-eq p1, v1, :cond_8

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    goto/16 :goto_2

    .line 6
    :cond_1
    iget-boolean p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->m:Z

    if-eqz p1, :cond_7

    .line 7
    iget p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    int-to-float v2, p1

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_3

    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    add-int/2addr v2, p1

    int-to-float v2, v2

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_3

    .line 8
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    .line 9
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/SaturationBar;->a(I)V

    .line 10
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 11
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    if-eqz p1, :cond_2

    .line 12
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 13
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->h(I)V

    .line 14
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->g(I)V

    .line 15
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_1

    :cond_3
    int-to-float v2, p1

    cmpg-float v2, v0, v2

    if-gez v2, :cond_5

    .line 16
    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    const/4 p1, -0x1

    .line 17
    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    .line 18
    iget-object v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 19
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    if-eqz p1, :cond_4

    .line 20
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 21
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->h(I)V

    .line 22
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->g(I)V

    .line 23
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_1

    .line 24
    :cond_5
    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    add-int v3, p1, v2

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_7

    add-int/2addr p1, v2

    .line 25
    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    .line 26
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->o:[F

    invoke-static {p1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    .line 27
    iget-object v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 28
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    if-eqz p1, :cond_6

    .line 29
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 30
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->h(I)V

    .line 31
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->g(I)V

    .line 32
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 33
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->t:Lcom/onegravity/colorpicker/SaturationBar$a;

    if-eqz p1, :cond_b

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->u:I

    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    if-eq v0, v2, :cond_b

    .line 34
    invoke-interface {p1, v2}, Lcom/onegravity/colorpicker/SaturationBar$a;->a(I)V

    .line 35
    iget p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->u:I

    goto :goto_2

    .line 36
    :cond_8
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    if-eqz p1, :cond_9

    .line 37
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 38
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->h(I)V

    .line 39
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->g(I)V

    :cond_9
    const/4 p1, 0x0

    .line 40
    iput-boolean p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->m:Z

    goto :goto_2

    .line 41
    :cond_a
    iput-boolean v1, p0, Lcom/onegravity/colorpicker/SaturationBar;->m:Z

    .line 42
    iget p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    int-to-float v2, p1

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_b

    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    add-int/2addr p1, v2

    int-to-float p1, p1

    cmpg-float p1, v0, p1

    if-gtz p1, :cond_b

    .line 43
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    .line 44
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/SaturationBar;->a(I)V

    .line 45
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_b
    :goto_2
    return v1
.end method

.method public setColor(I)V
    .locals 12

    .line 1
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->s:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 2
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    add-int/2addr v0, v2

    .line 3
    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->b:I

    goto :goto_0

    .line 4
    :cond_0
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->b:I

    .line 5
    iget v2, p0, Lcom/onegravity/colorpicker/SaturationBar;->c:I

    iget v3, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    add-int/2addr v2, v3

    .line 6
    :goto_0
    iget-object v3, p0, Lcom/onegravity/colorpicker/SaturationBar;->o:[F

    invoke-static {p1, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 7
    new-instance v3, Landroid/graphics/LinearGradient;

    iget v4, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    int-to-float v5, v4

    const/4 v6, 0x0

    int-to-float v7, v0

    int-to-float v8, v2

    const/4 v0, 0x2

    new-array v9, v0, [I

    const/4 v0, 0x0

    const/4 v2, -0x1

    aput v2, v9, v0

    aput p1, v9, v1

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v3, p0, Lcom/onegravity/colorpicker/SaturationBar;->l:Landroid/graphics/Shader;

    .line 8
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->h:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 9
    iget p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/SaturationBar;->a(I)V

    .line 10
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 11
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    if-eqz p1, :cond_2

    .line 12
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 13
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    invoke-virtual {p1}, Lcom/onegravity/colorpicker/ColorWheelView;->l()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 14
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->h(I)V

    goto :goto_1

    .line 15
    :cond_1
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    invoke-virtual {p1}, Lcom/onegravity/colorpicker/ColorWheelView;->k()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 16
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->g(I)V

    .line 17
    :cond_2
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setColorPicker(Lcom/onegravity/colorpicker/ColorWheelView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    return-void
.end method

.method public setOnSaturationChangedListener(Lcom/onegravity/colorpicker/SaturationBar$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->t:Lcom/onegravity/colorpicker/SaturationBar$a;

    return-void
.end method

.method public setSaturation(F)V
    .locals 1

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->q:F

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->f:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->g:I

    .line 2
    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/SaturationBar;->a(I)V

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->i:Landroid/graphics/Paint;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 4
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    if-eqz p1, :cond_0

    .line 5
    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 6
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->h(I)V

    .line 7
    iget-object p1, p0, Lcom/onegravity/colorpicker/SaturationBar;->r:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v0, p0, Lcom/onegravity/colorpicker/SaturationBar;->n:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->g(I)V

    .line 8
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

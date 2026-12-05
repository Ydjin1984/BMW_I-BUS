.class public Lcom/github/anastr/speedviewlib/PointerSpeedometer;
.super Lcom/github/anastr/speedviewlib/c;
.source "PointerSpeedometer.kt"


# instance fields
.field private A0:F

.field private final s0:Landroid/graphics/Paint;

.field private final t0:Landroid/graphics/Paint;

.field private final u0:Landroid/graphics/Paint;

.field private final v0:Landroid/graphics/Paint;

.field private final w0:Landroid/graphics/RectF;

.field private x0:I

.field private y0:I

.field private z0:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILe/t/d/g;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 2
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->s0:Landroid/graphics/Paint;

    .line 3
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->t0:Landroid/graphics/Paint;

    .line 4
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->u0:Landroid/graphics/Paint;

    .line 5
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    .line 6
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->w0:Landroid/graphics/RectF;

    const-wide v1, 0xffeeeeeeL

    long-to-int p3, v1

    .line 7
    iput p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    const-wide v1, 0xffffffffL

    long-to-int p3, v1

    .line 8
    iput p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    .line 9
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->z0:Z

    const/high16 p3, 0x41400000    # 12.0f

    .line 10
    invoke-virtual {p0, p3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->A0:F

    .line 11
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->t()V

    .line 12
    invoke-direct {p0, p1, p2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->u(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILe/t/d/g;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 13
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private final S()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->t0:Landroid/graphics/Paint;

    iget v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private final V()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->s0:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->s0:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->X()Landroid/graphics/SweepGradient;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method private final W()V
    .locals 10

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    iget v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    iget v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    const/16 v3, 0xa0

    invoke-static {v3, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 2
    iget v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    iget v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    iget v3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    .line 3
    new-instance v9, Landroid/graphics/RadialGradient;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v4, v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v2

    mul-float v2, v2, v3

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v6

    add-float/2addr v2, v6

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v2

    mul-float v2, v2, v3

    invoke-virtual {p0, v5}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v3

    add-float v5, v2, v3

    const/4 v2, 0x2

    new-array v7, v2, [I

    const/4 v3, 0x0

    aput v0, v7, v3

    const/4 v0, 0x1

    aput v1, v7, v0

    new-array v0, v2, [F

    fill-array-data v0, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v9

    move v3, v4

    move v4, v6

    move-object v6, v7

    move-object v7, v0

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 4
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->u0:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :array_0
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final X()Landroid/graphics/SweepGradient;
    .locals 14

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    iget v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    iget v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    const/16 v3, 0x96

    invoke-static {v3, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    .line 2
    iget v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    iget v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    iget v3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    const/16 v4, 0xdc

    invoke-static {v4, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    .line 3
    iget v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    iget v3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    iget v4, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    const/16 v5, 0x46

    invoke-static {v5, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    .line 4
    iget v3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v3

    iget v4, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v4

    iget v5, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-static {v5}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    const/16 v6, 0xf

    invoke-static {v6, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getOffsetSpeed()F

    move-result v4

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getEndDegree()I

    move-result v5

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getStartDegree()I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    mul-float v4, v4, v5

    const/high16 v5, 0x43b40000    # 360.0f

    div-float/2addr v4, v5

    .line 6
    new-instance v5, Landroid/graphics/SweepGradient;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v6, v6, v7

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v7

    const/4 v9, 0x6

    new-array v10, v9, [I

    const/4 v11, 0x0

    aput v0, v10, v11

    const/4 v12, 0x1

    aput v1, v10, v12

    iget v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    const/4 v13, 0x2

    aput v1, v10, v13

    const/4 v1, 0x3

    aput v2, v10, v1

    const/4 v2, 0x4

    aput v3, v10, v2

    const/4 v3, 0x5

    aput v0, v10, v3

    new-array v0, v9, [F

    const/4 v9, 0x0

    aput v9, v0, v11

    mul-float v9, v4, v7

    aput v9, v0, v12

    aput v4, v0, v13

    aput v4, v0, v1

    const v1, 0x3f7d70a4    # 0.99f

    aput v1, v0, v2

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, v0, v3

    invoke-direct {v5, v6, v8, v10, v0}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 7
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 8
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getStartDegree()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v7

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v7

    invoke-virtual {v0, v1, v2, v3}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 9
    invoke-virtual {v5, v0}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    return-object v5
.end method

.method private final t()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->s0:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->s0:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    const-wide v1, 0xffffffffL

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private final u(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    if-nez p2, :cond_0

    .line 1
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->S()V

    return-void

    .line 2
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v0, Lcom/github/anastr/speedviewlib/b;->D:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 3
    sget p2, Lcom/github/anastr/speedviewlib/b;->G:I

    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    .line 4
    sget p2, Lcom/github/anastr/speedviewlib/b;->F:I

    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    .line 5
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    sget v0, Lcom/github/anastr/speedviewlib/b;->E:I

    invoke-virtual {p2}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 6
    sget p2, Lcom/github/anastr/speedviewlib/b;->K:I

    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->A0:F

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setCenterCircleRadius(F)V

    .line 7
    sget p2, Lcom/github/anastr/speedviewlib/b;->H:I

    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->z0:Z

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->z0:Z

    .line 8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 9
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->S()V

    return-void
.end method


# virtual methods
.method protected D()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->I()Landroid/graphics/Canvas;

    move-result-object v0

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->V()V

    .line 3
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/c;->N(Landroid/graphics/Canvas;)V

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getTickNumber()I

    move-result v1

    if-lez v1, :cond_0

    .line 5
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/c;->P(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/c;->K(Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method protected J()V
    .locals 3

    const/16 v0, 0x8

    .line 1
    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setMarksNumber(I)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v1

    add-float/2addr v0, v1

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setMarksPadding(F)V

    .line 3
    sget-object v0, Lcom/github/anastr/speedviewlib/e/b;->b:Lcom/github/anastr/speedviewlib/e/b;

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setMarkStyle(Lcom/github/anastr/speedviewlib/e/b;)V

    const/high16 v0, 0x40a00000    # 5.0f

    .line 4
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setMarkHeight(F)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 5
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setMarkWidth(F)V

    .line 6
    new-instance v0, Lcom/github/anastr/speedviewlib/e/c/j;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/j;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    .line 7
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    .line 8
    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->a(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    const-wide v1, 0xffffffffL

    long-to-int v2, v1

    .line 9
    invoke-virtual {v0, v2}, Lcom/github/anastr/speedviewlib/e/c/c;->m(I)V

    const-wide v0, 0xff48cce9L

    long-to-int v1, v0

    .line 10
    invoke-super {p0, v1}, Lcom/github/anastr/speedviewlib/c;->setBackgroundCircleColor(I)V

    return-void
.end method

.method public final getCenterCircleColor()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public final getCenterCircleRadius()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->A0:F

    return v0
.end method

.method public final getPointerColor()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    return v0
.end method

.method public final getSpeedometerColor()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    return v0
.end method

.method protected o()V
    .locals 2

    const/high16 v0, 0x41200000    # 10.0f

    .line 1
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    const-wide v0, 0xffffffffL

    long-to-int v1, v0

    .line 2
    invoke-super {p0, v1}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 3
    invoke-super {p0, v1}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 4
    invoke-super {p0, v1}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    const/high16 v0, 0x41c00000    # 24.0f

    .line 5
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    const/high16 v0, 0x41300000    # 11.0f

    .line 6
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 7
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1}, Lcom/github/anastr/speedviewlib/c;->onDraw(Landroid/graphics/Canvas;)V

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->V()V

    .line 3
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v0

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->w0:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v0, v1}, Lcom/github/anastr/speedviewlib/f/a;->b(FF)F

    move-result v0

    .line 4
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->w0:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getStartDegree()I

    move-result v1

    int-to-float v1, v1

    add-float v3, v1, v0

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getEndDegree()I

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getStartDegree()I

    move-result v4

    sub-int/2addr v1, v4

    int-to-float v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v0, v0, v4

    sub-float v4, v1, v0

    iget-object v6, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->s0:Landroid/graphics/Paint;

    const/4 v5, 0x0

    move-object v1, p1

    .line 6
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 7
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->z0:Z

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_0

    .line 8
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/16 v0, 0x5a

    int-to-float v0, v0

    .line 9
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getDegree()F

    move-result v2

    add-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 10
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v2

    mul-float v2, v2, v1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v4

    add-float/2addr v2, v4

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v4

    mul-float v4, v4, v1

    invoke-virtual {p0, v3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->u0:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 11
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v2

    mul-float v2, v2, v1

    invoke-virtual {p0, v3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v3

    mul-float v3, v3, v1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p0, v4}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->t0:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 12
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 13
    :cond_0
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a;->q(Landroid/graphics/Canvas;)V

    .line 14
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/c;->L(Landroid/graphics/Canvas;)V

    .line 15
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->getCenterCircleColor()I

    move-result v0

    .line 16
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    float-to-int v3, v3

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    invoke-static {v3, v4, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 17
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    iget v4, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->A0:F

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {p0, v5}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 18
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 19
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    iget v1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->A0:F

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 20
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/c;->O(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Lcom/github/anastr/speedviewlib/c;->onSizeChanged(IIII)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float p1, p1, p2

    const/high16 p2, 0x41000000    # 8.0f

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result p2

    add-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p1, p2

    .line 3
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->w0:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result p3

    int-to-float p3, p3

    sub-float/2addr p3, p1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result p4

    int-to-float p4, p4

    sub-float/2addr p4, p1

    invoke-virtual {p2, p1, p1, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->W()V

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->D()V

    return-void
.end method

.method public final setCenterCircleColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->v0:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setCenterCircleRadius(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->A0:F

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setPointerColor(I)V
    .locals 1

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->y0:I

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->t0:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->W()V

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setSpeedometerColor(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->x0:I

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setWithPointer(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->z0:Z

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

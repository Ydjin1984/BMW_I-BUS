.class public Lcom/onegravity/colorpicker/ColorWheelView;
.super Landroid/view/View;
.source "ColorWheelView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/onegravity/colorpicker/ColorWheelView$a;
    }
.end annotation


# static fields
.field private static final b:[I


# instance fields
.field private A:F

.field private B:Landroid/graphics/Paint;

.field private C:Landroid/graphics/Paint;

.field private D:Landroid/graphics/Paint;

.field private final E:[F

.field private F:Lcom/onegravity/colorpicker/l;

.field private G:Lcom/onegravity/colorpicker/OpacityBar;

.field private H:Lcom/onegravity/colorpicker/SaturationBar;

.field private I:Lcom/onegravity/colorpicker/ValueBar;

.field private J:Lcom/onegravity/colorpicker/e;

.field private K:Lcom/onegravity/colorpicker/ColorWheelView$a;

.field private L:I

.field private M:I

.field private N:Lc/d/a/a;

.field private O:Z

.field private c:Landroid/graphics/Paint;

.field private d:Landroid/graphics/Paint;

.field private e:Landroid/graphics/Paint;

.field private f:I

.field private g:I

.field private h:I

.field private i:I

.field private j:I

.field private k:I

.field private l:I

.field private m:I

.field private n:I

.field private final o:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/RectF;

.field private final q:Landroid/graphics/Rect;

.field private final r:Landroid/graphics/Path;

.field private s:Z

.field private t:I

.field private u:I

.field private v:Z

.field private w:I

.field private x:F

.field private y:F

.field private z:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    sput-object v0, Lcom/onegravity/colorpicker/ColorWheelView;->b:[I

    return-void

    nop

    :array_0
    .array-data 4
        -0x10000
        -0xff01
        -0xffff01
        -0xff0001
        -0xff0100
        -0x100
        -0x10000
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->o:Landroid/graphics/RectF;

    .line 3
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->p:Landroid/graphics/RectF;

    .line 4
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->q:Landroid/graphics/Rect;

    .line 5
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->r:Landroid/graphics/Path;

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->s:Z

    const/4 v1, 0x3

    new-array v1, v1, [F

    .line 7
    iput-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    const/4 v1, 0x0

    .line 8
    iput-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->F:Lcom/onegravity/colorpicker/l;

    .line 9
    iput-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    .line 10
    iput-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    .line 11
    iput-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    .line 12
    invoke-direct {p0, p1, p2, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->m(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private d(IIF)I
    .locals 0

    sub-int/2addr p2, p1

    int-to-float p2, p2

    mul-float p3, p3, p2

    .line 1
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr p1, p2

    return p1
.end method

.method private e(F)I
    .locals 6

    float-to-double v0, p1

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    .line 1
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-float p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    add-float/2addr p1, v0

    :cond_0
    cmpg-float v1, p1, v1

    if-gtz v1, :cond_1

    .line 2
    sget-object p1, Lcom/onegravity/colorpicker/ColorWheelView;->b:[I

    const/4 v0, 0x0

    aget v1, p1, v0

    iput v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    .line 3
    aget p1, p1, v0

    return p1

    :cond_1
    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    .line 4
    sget-object p1, Lcom/onegravity/colorpicker/ColorWheelView;->b:[I

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget v0, p1, v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    .line 5
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget p1, p1, v0

    return p1

    .line 6
    :cond_2
    sget-object v0, Lcom/onegravity/colorpicker/ColorWheelView;->b:[I

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    mul-float p1, p1, v1

    float-to-int v1, p1

    int-to-float v2, v1

    sub-float/2addr p1, v2

    .line 7
    aget v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 8
    aget v0, v0, v1

    .line 9
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    invoke-direct {p0, v1, v3, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->d(IIF)I

    move-result v1

    .line 10
    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-direct {p0, v3, v4, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->d(IIF)I

    move-result v3

    .line 11
    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-direct {p0, v4, v5, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->d(IIF)I

    move-result v4

    .line 12
    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    invoke-direct {p0, v2, v0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->d(IIF)I

    move-result p1

    .line 13
    invoke-static {v1, v3, v4, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    .line 14
    invoke-static {v1, v3, v4, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method

.method private f(F)[F
    .locals 6

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->g:I

    int-to-double v0, v0

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v4

    double-to-float p1, v0

    .line 2
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->g:I

    int-to-double v0, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-float v0, v0

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 p1, 0x1

    aput v0, v1, p1

    return-object v1
.end method

.method private i(I)F
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 1
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p1, 0x0

    .line 2
    aget p1, v0, p1

    neg-float p1, p1

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private j()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private m(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 1
    invoke-direct {p0}, Lcom/onegravity/colorpicker/ColorWheelView;->j()V

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/onegravity/colorpicker/k;->J:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    .line 4
    sget v0, Lcom/onegravity/colorpicker/k;->O:I

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->O:Z

    .line 5
    sget v0, Lcom/onegravity/colorpicker/k;->Q:I

    sget v3, Lcom/onegravity/colorpicker/g;->k:I

    .line 6
    invoke-virtual {p3, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 7
    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->f:I

    .line 8
    sget v0, Lcom/onegravity/colorpicker/k;->P:I

    sget v3, Lcom/onegravity/colorpicker/g;->j:I

    .line 9
    invoke-virtual {p3, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 10
    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->g:I

    .line 11
    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->h:I

    .line 12
    sget v0, Lcom/onegravity/colorpicker/k;->L:I

    sget v3, Lcom/onegravity/colorpicker/g;->f:I

    .line 13
    invoke-virtual {p3, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 14
    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->i:I

    .line 15
    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->j:I

    .line 16
    sget v0, Lcom/onegravity/colorpicker/k;->K:I

    sget v3, Lcom/onegravity/colorpicker/g;->e:I

    .line 17
    invoke-virtual {p3, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 18
    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->k:I

    .line 19
    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->l:I

    .line 20
    sget v0, Lcom/onegravity/colorpicker/k;->N:I

    sget v3, Lcom/onegravity/colorpicker/g;->i:I

    .line 21
    invoke-virtual {p3, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 22
    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->m:I

    .line 23
    sget v0, Lcom/onegravity/colorpicker/k;->M:I

    sget v3, Lcom/onegravity/colorpicker/g;->h:I

    .line 24
    invoke-virtual {p3, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 25
    invoke-virtual {p2, v0, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->n:I

    .line 26
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    const p2, -0x4036f025

    .line 27
    iput p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    .line 28
    new-instance p2, Landroid/graphics/SweepGradient;

    sget-object p3, Lcom/onegravity/colorpicker/ColorWheelView;->b:[I

    const/4 v0, 0x0

    const/4 v3, 0x0

    invoke-direct {p2, v0, v0, p3, v3}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 29
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->c:Landroid/graphics/Paint;

    .line 30
    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 31
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->c:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->c:Landroid/graphics/Paint;

    iget p3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->f:I

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 33
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->d:Landroid/graphics/Paint;

    const/high16 p3, -0x1000000

    .line 34
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->d:Landroid/graphics/Paint;

    const/16 v0, 0x50

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 36
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->e:Landroid/graphics/Paint;

    .line 37
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 38
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->C:Landroid/graphics/Paint;

    .line 39
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 40
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->C:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 41
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->B:Landroid/graphics/Paint;

    .line 42
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 43
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->B:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 44
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->D:Landroid/graphics/Paint;

    .line 45
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->D:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 47
    iget p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, p2}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result p2

    iput p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    .line 48
    iget p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, p2}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result p2

    iput p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->u:I

    .line 49
    iput-boolean v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->v:Z

    .line 50
    new-instance p2, Lc/d/a/a;

    invoke-direct {p2, p1}, Lc/d/a/a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->N:Lc/d/a/a;

    return-void
.end method


# virtual methods
.method public a(Lcom/onegravity/colorpicker/OpacityBar;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    .line 2
    invoke-virtual {p1, p0}, Lcom/onegravity/colorpicker/OpacityBar;->setColorPicker(Lcom/onegravity/colorpicker/ColorWheelView;)V

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/OpacityBar;->setColor(I)V

    return-void
.end method

.method public b(Lcom/onegravity/colorpicker/SaturationBar;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    .line 2
    invoke-virtual {p1, p0}, Lcom/onegravity/colorpicker/SaturationBar;->setColorPicker(Lcom/onegravity/colorpicker/ColorWheelView;)V

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/SaturationBar;->setColor(I)V

    return-void
.end method

.method public c(Lcom/onegravity/colorpicker/ValueBar;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    .line 2
    invoke-virtual {p1, p0}, Lcom/onegravity/colorpicker/ValueBar;->setColorPicker(Lcom/onegravity/colorpicker/ColorWheelView;)V

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ValueBar;->setColor(I)V

    return-void
.end method

.method public g(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1}, Lcom/onegravity/colorpicker/OpacityBar;->setColor(I)V

    :cond_0
    return-void
.end method

.method public getColor()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    return v0
.end method

.method public getOldCenterColor()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->u:I

    return v0
.end method

.method public getOnColorChangedListener()Lcom/onegravity/colorpicker/e;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->J:Lcom/onegravity/colorpicker/e;

    return-object v0
.end method

.method public getOnColorSelectedListener()Lcom/onegravity/colorpicker/ColorWheelView$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->K:Lcom/onegravity/colorpicker/ColorWheelView$a;

    return-object v0
.end method

.method public getShowOldCenterColor()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->v:Z

    return v0
.end method

.method public h(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1}, Lcom/onegravity/colorpicker/ValueBar;->setColor(I)V

    :cond_0
    return-void
.end method

.method public k()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public l()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->x:F

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->O:Z

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->o:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->c:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 4
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->f(F)[F

    move-result-object v0

    const/4 v1, 0x0

    .line 5
    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    iget v5, p0, Lcom/onegravity/colorpicker/ColorWheelView;->n:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/onegravity/colorpicker/ColorWheelView;->d:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 6
    aget v1, v0, v1

    aget v0, v0, v3

    iget v2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->m:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->e:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 7
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->k:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->D:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->N:Lc/d/a/a;

    if-eqz v0, :cond_1

    .line 9
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 10
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->r:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 11
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->N:Lc/d/a/a;

    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->q:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 12
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->N:Lc/d/a/a;

    invoke-virtual {v0, p1}, Lc/d/a/a;->draw(Landroid/graphics/Canvas;)V

    .line 13
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 14
    :cond_1
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->v:Z

    if-eqz v0, :cond_2

    .line 15
    iget-object v2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->p:Landroid/graphics/RectF;

    const/high16 v3, 0x42b40000    # 90.0f

    const/high16 v4, 0x43340000    # 180.0f

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/onegravity/colorpicker/ColorWheelView;->B:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 16
    iget-object v8, p0, Lcom/onegravity/colorpicker/ColorWheelView;->p:Landroid/graphics/RectF;

    const/high16 v9, 0x43870000    # 270.0f

    const/high16 v10, 0x43340000    # 180.0f

    const/4 v11, 0x1

    iget-object v12, p0, Lcom/onegravity/colorpicker/ColorWheelView;->C:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_0

    .line 17
    :cond_2
    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->p:Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/onegravity/colorpicker/ColorWheelView;->C:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 1
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->h:I

    iget v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->n:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x2

    .line 2
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 3
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 4
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 5
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v3, -0x80000000

    const/high16 v4, 0x40000000    # 2.0f

    if-ne v1, v4, :cond_0

    goto :goto_0

    :cond_0
    if-ne v1, v3, :cond_1

    .line 6
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_1
    move p1, v0

    :goto_0
    if-ne v2, v4, :cond_2

    move v0, p2

    goto :goto_1

    :cond_2
    if-ne v2, v3, :cond_3

    .line 7
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 8
    :cond_3
    :goto_1
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 9
    div-int/lit8 p2, p1, 0x2

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->f:I

    sub-int/2addr p2, v0

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->n:I

    sub-int/2addr p2, v0

    iput p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->g:I

    .line 10
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->o:Landroid/graphics/RectF;

    neg-int v1, p2

    int-to-float v1, v1

    neg-int v2, p2

    int-to-float v2, v2

    int-to-float v3, p2

    int-to-float p2, p2

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 11
    iget p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->j:I

    int-to-float p2, p2

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->g:I

    int-to-float v1, v0

    iget v2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->h:I

    int-to-float v3, v2

    div-float/2addr v1, v3

    mul-float p2, p2, v1

    float-to-int p2, p2

    iput p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->i:I

    .line 12
    iget v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->l:I

    int-to-float v1, v1

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    mul-float v1, v1, v0

    float-to-int v0, v1

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->k:I

    .line 13
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->p:Landroid/graphics/RectF;

    neg-int v1, p2

    int-to-float v1, v1

    neg-int v2, p2

    int-to-float v2, v2

    int-to-float v3, p2

    int-to-float p2, p2

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 14
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->q:Landroid/graphics/Rect;

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->i:I

    neg-int v1, v0

    neg-int v2, v0

    invoke-virtual {p2, v1, v2, v0, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 15
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->r:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    .line 16
    iget-object p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->r:Landroid/graphics/Path;

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->i:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v0, v1

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v3, 0x0

    invoke-virtual {p2, v3, v3, v0, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 17
    iget-boolean p2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->O:Z

    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->i:I

    mul-int/lit8 p1, p1, 0x2

    .line 18
    :goto_2
    invoke-virtual {p0, p1, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    int-to-float p1, p1

    mul-float p1, p1, v1

    .line 19
    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->x:F

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 1
    check-cast p1, Landroid/os/Bundle;

    const-string v0, "parent"

    .line 2
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    .line 3
    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    const-string v0, "angle"

    .line 4
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    const-string v0, "color"

    .line 5
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->setOldCenterColor(I)V

    const-string v0, "showColor"

    .line 6
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->v:Z

    .line 7
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result p1

    .line 8
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->e:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 9
    invoke-virtual {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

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
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    const-string v2, "angle"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 5
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->u:I

    const-string v2, "color"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->v:Z

    const-string v2, "showColor"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->O:Z

    if-nez v0, :cond_0

    .line 2
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 3
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->x:F

    sub-float/2addr v0, v2

    .line 5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->x:F

    sub-float/2addr v2, v3

    .line 6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v3, 0x0

    if-eqz p1, :cond_a

    if-eq p1, v1, :cond_8

    const/4 v4, 0x2

    if-eq p1, v4, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto/16 :goto_0

    .line 7
    :cond_1
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->K:Lcom/onegravity/colorpicker/ColorWheelView$a;

    if-eqz p1, :cond_c

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    iget v2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->M:I

    if-eq v0, v2, :cond_c

    .line 8
    invoke-interface {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView$a;->a(I)V

    .line 9
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->M:I

    goto/16 :goto_0

    .line 10
    :cond_2
    iget-boolean p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->s:Z

    if-eqz p1, :cond_7

    .line 11
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->z:F

    sub-float/2addr v2, p1

    float-to-double v2, v2

    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->y:F

    sub-float/2addr v0, p1

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float p1, v2

    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    .line 12
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->e:Landroid/graphics/Paint;

    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 13
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result p1

    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    invoke-virtual {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 14
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    if-eqz p1, :cond_3

    .line 15
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/OpacityBar;->setColor(I)V

    .line 16
    :cond_3
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    if-eqz p1, :cond_4

    .line 17
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/ValueBar;->setColor(I)V

    .line 18
    :cond_4
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    if-eqz p1, :cond_5

    .line 19
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/SaturationBar;->setColor(I)V

    .line 20
    :cond_5
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->F:Lcom/onegravity/colorpicker/l;

    if-eqz p1, :cond_6

    .line 21
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/l;->setColor(I)V

    .line 22
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto/16 :goto_0

    .line 23
    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v3

    .line 24
    :cond_8
    iput-boolean v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->s:Z

    .line 25
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->D:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 26
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->K:Lcom/onegravity/colorpicker/ColorWheelView$a;

    if-eqz p1, :cond_9

    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    iget v2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->M:I

    if-eq v0, v2, :cond_9

    .line 27
    invoke-interface {p1, v0}, Lcom/onegravity/colorpicker/ColorWheelView$a;->a(I)V

    .line 28
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->M:I

    .line 29
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 30
    :cond_a
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->f(F)[F

    move-result-object p1

    .line 31
    aget v4, p1, v3

    iget v5, p0, Lcom/onegravity/colorpicker/ColorWheelView;->n:I

    int-to-float v6, v5

    sub-float/2addr v4, v6

    cmpl-float v4, v0, v4

    if-ltz v4, :cond_b

    aget v4, p1, v3

    int-to-float v6, v5

    add-float/2addr v4, v6

    cmpg-float v4, v0, v4

    if-gtz v4, :cond_b

    aget v4, p1, v1

    int-to-float v6, v5

    sub-float/2addr v4, v6

    cmpl-float v4, v2, v4

    if-ltz v4, :cond_b

    aget v4, p1, v1

    int-to-float v5, v5

    add-float/2addr v4, v5

    cmpg-float v4, v2, v4

    if-gtz v4, :cond_b

    .line 32
    aget v3, p1, v3

    sub-float/2addr v0, v3

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->y:F

    .line 33
    aget p1, p1, v1

    sub-float/2addr v2, p1

    iput v2, p0, Lcom/onegravity/colorpicker/ColorWheelView;->z:F

    .line 34
    iput-boolean v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->s:Z

    .line 35
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 36
    :cond_b
    iget p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->i:I

    neg-int v4, p1

    int-to-float v4, v4

    cmpl-float v4, v0, v4

    if-ltz v4, :cond_d

    int-to-float v4, p1

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_d

    neg-int v0, p1

    int-to-float v0, v0

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_d

    int-to-float p1, p1

    cmpg-float p1, v2, p1

    if-gtz p1, :cond_d

    iget-boolean p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->v:Z

    if-eqz p1, :cond_d

    .line 37
    iget-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->D:Landroid/graphics/Paint;

    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 38
    invoke-virtual {p0}, Lcom/onegravity/colorpicker/ColorWheelView;->getOldCenterColor()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->setColor(I)V

    .line 39
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_c
    :goto_0
    return v1

    .line 40
    :cond_d
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v3
.end method

.method public setColor(I)V
    .locals 5

    .line 1
    invoke-direct {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->i(I)F

    move-result v0

    iput v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    .line 2
    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->e:Landroid/graphics/Paint;

    invoke-direct {p0, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->C:Landroid/graphics/Paint;

    iget v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->A:F

    invoke-direct {p0, v1}, Lcom/onegravity/colorpicker/ColorWheelView;->e(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 4
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    if-eqz v0, :cond_0

    .line 5
    iget v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/OpacityBar;->setColor(I)V

    .line 6
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->G:Lcom/onegravity/colorpicker/OpacityBar;

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/OpacityBar;->setOpacity(I)V

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->F:Lcom/onegravity/colorpicker/l;

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz v0, :cond_2

    .line 8
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 9
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->F:Lcom/onegravity/colorpicker/l;

    iget v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {v0, v3}, Lcom/onegravity/colorpicker/l;->setColor(I)V

    .line 10
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    aget v3, v0, v1

    aget v4, v0, v2

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    .line 11
    iget-object v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->F:Lcom/onegravity/colorpicker/l;

    aget v0, v0, v1

    invoke-virtual {v3, v0}, Lcom/onegravity/colorpicker/l;->setSaturation(F)V

    goto :goto_0

    .line 12
    :cond_1
    iget-object v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->F:Lcom/onegravity/colorpicker/l;

    aget v0, v0, v2

    invoke-virtual {v3, v0}, Lcom/onegravity/colorpicker/l;->setValue(F)V

    .line 13
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    if-eqz v0, :cond_3

    .line 14
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 15
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    iget v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {v0, v3}, Lcom/onegravity/colorpicker/SaturationBar;->setColor(I)V

    .line 16
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    iget-object v3, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    aget v1, v3, v1

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/SaturationBar;->setSaturation(F)V

    .line 17
    :cond_3
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->H:Lcom/onegravity/colorpicker/SaturationBar;

    if-nez v1, :cond_4

    .line 18
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 19
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    iget v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->t:I

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ValueBar;->setColor(I)V

    .line 20
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ValueBar;->setValue(F)V

    goto :goto_1

    :cond_4
    if-eqz v0, :cond_5

    .line 21
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 22
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->I:Lcom/onegravity/colorpicker/ValueBar;

    iget-object v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->E:[F

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ValueBar;->setValue(F)V

    .line 23
    :cond_5
    :goto_1
    invoke-virtual {p0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 24
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setNewCenterColor(I)V
    .locals 2

    .line 1
    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->w:I

    .line 2
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->C:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    iget v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->u:I

    if-nez v0, :cond_0

    .line 4
    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->u:I

    .line 5
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->B:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->J:Lcom/onegravity/colorpicker/e;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->L:I

    if-eq p1, v1, :cond_1

    .line 7
    invoke-interface {v0, p1}, Lcom/onegravity/colorpicker/e;->b(I)V

    .line 8
    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->L:I

    .line 9
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setOldCenterColor(I)V
    .locals 1

    .line 1
    iput p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->u:I

    .line 2
    iget-object v0, p0, Lcom/onegravity/colorpicker/ColorWheelView;->B:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setOnColorChangedListener(Lcom/onegravity/colorpicker/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->J:Lcom/onegravity/colorpicker/e;

    return-void
.end method

.method public setOnColorSelectedListener(Lcom/onegravity/colorpicker/ColorWheelView$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->K:Lcom/onegravity/colorpicker/ColorWheelView$a;

    return-void
.end method

.method public setShowOldCenterColor(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/onegravity/colorpicker/ColorWheelView;->v:Z

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

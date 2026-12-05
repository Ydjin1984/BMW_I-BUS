.class public Lcom/onegravity/colorpreference/ColorPreferenceView;
.super Landroidx/appcompat/widget/r;
.source "ColorPreferenceView.java"


# instance fields
.field private e:I

.field private f:I

.field private g:Landroid/graphics/Paint;

.field private h:Landroid/graphics/Paint;

.field private final i:Landroid/graphics/Rect;

.field private j:Lc/d/a/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/r;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->i:Landroid/graphics/Rect;

    .line 3
    invoke-direct {p0, p1}, Lcom/onegravity/colorpreference/ColorPreferenceView;->c(Landroid/content/Context;)V

    return-void
.end method

.method private c(Landroid/content/Context;)V
    .locals 2

    const-string v0, "#IMAGE_VIEW_TAG#"

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 3
    invoke-static {p1}, Lcom/onegravity/colorpicker/m;->d(Landroid/content/Context;)F

    move-result v0

    const/high16 v1, 0x41f80000    # 31.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->e:I

    .line 4
    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    .line 5
    invoke-direct {p0, p1, v0}, Lcom/onegravity/colorpreference/ColorPreferenceView;->g(Landroid/content/Context;I)V

    .line 6
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static d(II)I
    .locals 2

    const/high16 v0, -0x1000000

    and-int/2addr v0, p0

    const/high16 v1, 0xff0000

    .line 1
    invoke-static {p0, v1, p1}, Lcom/onegravity/colorpreference/ColorPreferenceView;->e(III)I

    move-result v1

    add-int/2addr v0, v1

    const v1, 0xff00

    .line 2
    invoke-static {p0, v1, p1}, Lcom/onegravity/colorpreference/ColorPreferenceView;->e(III)I

    move-result v1

    add-int/2addr v0, v1

    const/16 v1, 0xff

    .line 3
    invoke-static {p0, v1, p1}, Lcom/onegravity/colorpreference/ColorPreferenceView;->e(III)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private static e(III)I
    .locals 0

    and-int/2addr p0, p1

    ushr-int/2addr p0, p2

    and-int/2addr p0, p1

    return p0
.end method

.method private f(II)V
    .locals 1

    .line 1
    iget v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->e:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 2
    iget p2, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    if-eq p1, p2, :cond_0

    .line 3
    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    .line 4
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget p2, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    invoke-direct {p0, p1, p2}, Lcom/onegravity/colorpreference/ColorPreferenceView;->g(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method private g(Landroid/content/Context;I)V
    .locals 2

    .line 1
    new-instance v0, Lc/d/a/a;

    invoke-direct {v0, p1}, Lc/d/a/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->j:Lc/d/a/a;

    add-int/lit8 p1, p2, -0x2

    .line 2
    invoke-virtual {v0, p1, p1}, Lc/d/a/a;->a(II)Landroid/graphics/Bitmap;

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->i:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    return-void
.end method


# virtual methods
.method public h(II)V
    .locals 1

    .line 1
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->g:Landroid/graphics/Paint;

    .line 2
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->h:Landroid/graphics/Paint;

    .line 4
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 5
    iget-object p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->h:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 6
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method

.method public i(IZ)V
    .locals 1

    const-string v0, "#IMAGE_VIEW_TAG#"

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v0, -0x1

    if-nez p2, :cond_0

    const/4 p2, 0x1

    .line 2
    invoke-static {p1, p2}, Lcom/onegravity/colorpreference/ColorPreferenceView;->d(II)I

    move-result p1

    .line 3
    invoke-static {v0, p2}, Lcom/onegravity/colorpreference/ColorPreferenceView;->d(II)I

    move-result v0

    .line 4
    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/onegravity/colorpreference/ColorPreferenceView;->h(II)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 2
    iget-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->j:Lc/d/a/a;

    if-eqz v0, :cond_0

    .line 3
    iget-object v1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->i:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 4
    iget-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->j:Lc/d/a/a;

    invoke-virtual {v0, p1}, Lc/d/a/a;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    const/4 v0, 0x0

    int-to-float v7, v0

    .line 5
    iget v1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    int-to-float v4, v1

    int-to-float v5, v1

    iget-object v6, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->g:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, v7

    move v3, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 6
    iget v1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    add-int/2addr v1, v0

    int-to-float v4, v1

    iget-object v6, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->h:Landroid/graphics/Paint;

    move-object v1, p1

    move v5, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 7
    iget v1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    add-int/2addr v1, v0

    int-to-float v5, v1

    iget-object v6, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->h:Landroid/graphics/Paint;

    move-object v1, p1

    move v4, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 8
    iget v1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    add-int v2, v0, v1

    int-to-float v2, v2

    add-int v3, v0, v1

    int-to-float v4, v3

    add-int/2addr v1, v0

    int-to-float v5, v1

    iget-object v6, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->h:Landroid/graphics/Paint;

    move-object v1, p1

    move v3, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 9
    iget v1, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->f:I

    add-int v2, v0, v1

    int-to-float v3, v2

    add-int v2, v0, v1

    int-to-float v4, v2

    add-int/2addr v0, v1

    int-to-float v5, v0

    iget-object v6, p0, Lcom/onegravity/colorpreference/ColorPreferenceView;->h:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 1
    invoke-super/range {p0 .. p5}, Landroid/widget/ImageView;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/onegravity/colorpreference/ColorPreferenceView;->f(II)V

    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;->onSizeChanged(IIII)V

    if-ne p1, p3, :cond_0

    if-eq p2, p4, :cond_1

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/onegravity/colorpreference/ColorPreferenceView;->f(II)V

    :cond_1
    return-void
.end method

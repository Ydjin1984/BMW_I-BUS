.class public final Lcom/github/anastr/speedviewlib/e/c/f;
.super Lcom/github/anastr/speedviewlib/e/c/c;
.source "NeedleIndicator.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/github/anastr/speedviewlib/e/c/c<",
        "Lcom/github/anastr/speedviewlib/e/c/f;",
        ">;"
    }
.end annotation


# instance fields
.field private final g:Landroid/graphics/Path;

.field private final h:Landroid/graphics/Path;

.field private final i:Landroid/graphics/Paint;

.field private j:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1}, Lcom/github/anastr/speedviewlib/e/c/c;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->g:Landroid/graphics/Path;

    .line 3
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->h:Landroid/graphics/Path;

    .line 4
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->i:Landroid/graphics/Paint;

    const/high16 v0, 0x41400000    # 12.0f

    .line 5
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/e/c/c;->a(F)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 6
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public b(Landroid/graphics/Canvas;F)V
    .locals 2

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v0, 0x42b40000    # 90.0f

    add-float/2addr p2, v0

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v1

    invoke-virtual {p1, p2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 3
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/e/c/f;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/e/c/f;->h:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/f;->i:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 5
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public c()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/c/f;->j:F

    return v0
.end method

.method public p()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/f;->g:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/f;->h:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/f;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x4070400000000000L    # 260.0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v4

    double-to-float v0, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v1, v1, v4

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {}, Le/t/d/i;->n()V

    :cond_1
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/github/anastr/speedviewlib/e/c/f;->j:F

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v0

    float-to-double v0, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-float v0, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v1

    mul-float v1, v1, v4

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-static {}, Le/t/d/i;->n()V

    :cond_2
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 6
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->g:Landroid/graphics/Path;

    iget v2, p0, Lcom/github/anastr/speedviewlib/e/c/f;->j:F

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 7
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v5

    add-float/2addr v3, v5

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v5

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v6

    add-float/2addr v5, v6

    invoke-direct {v0, v1, v2, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 8
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->g:Landroid/graphics/Path;

    const/high16 v2, 0x43820000    # 260.0f

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v1, v0, v2, v3}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    .line 9
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float v0, v0, v1

    .line 10
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->h:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v5

    mul-float v4, v4, v0

    sub-float/2addr v5, v4

    const v4, 0x3f19999a    # 0.6f

    add-float/2addr v5, v4

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 11
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 12
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->i:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 13
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/e/c/f;->i:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

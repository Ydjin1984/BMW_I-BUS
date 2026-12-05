.class public final Lcom/github/anastr/speedviewlib/e/c/i;
.super Lcom/github/anastr/speedviewlib/e/c/c;
.source "NormalSmallIndicator.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/github/anastr/speedviewlib/e/c/c<",
        "Lcom/github/anastr/speedviewlib/e/c/i;",
        ">;"
    }
.end annotation


# instance fields
.field private final g:Landroid/graphics/Path;

.field private h:F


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

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/i;->g:Landroid/graphics/Path;

    const/high16 p1, 0x41400000    # 12.0f

    .line 3
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/e/c/c;->a(F)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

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
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/e/c/i;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public c()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/c/i;->h:F

    return v0
.end method

.method public j()F
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    return v0
.end method

.method public p()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/i;->g:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/i;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    div-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v4

    if-nez v4, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v4}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v0, v0, v1

    div-float/2addr v0, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {}, Le/t/d/i;->n()V

    :cond_1
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/github/anastr/speedviewlib/e/c/i;->h:F

    .line 4
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/i;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/e/c/i;->h:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 5
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/i;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/e/c/i;->h:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 6
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/e/c/i;->h:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v4

    add-float/2addr v3, v4

    iget v4, p0, Lcom/github/anastr/speedviewlib/e/c/i;->h:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v5

    add-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 7
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/e/c/i;->g:Landroid/graphics/Path;

    const/4 v2, 0x0

    const/high16 v3, 0x43340000    # 180.0f

    invoke-virtual {v1, v0, v2, v3}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 8
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

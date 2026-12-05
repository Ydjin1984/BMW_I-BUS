.class public final Lcom/github/anastr/speedviewlib/e/c/k;
.super Lcom/github/anastr/speedviewlib/e/c/c;
.source "TriangleIndicator.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/github/anastr/speedviewlib/e/c/c<",
        "Lcom/github/anastr/speedviewlib/e/c/k;",
        ">;"
    }
.end annotation


# instance fields
.field private g:Landroid/graphics/Path;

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

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/k;->g:Landroid/graphics/Path;

    const/high16 p1, 0x41c80000    # 25.0f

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
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/e/c/k;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public c()F
    .locals 2

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method public j()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    return v0
.end method

.method public p()V
    .locals 12

    .line 1
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->g:Landroid/graphics/Path;

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {}, Le/t/d/i;->n()V

    :cond_1
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result v1

    add-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {p0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->a(F)F

    move-result v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    iget v2, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 5
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 6
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/k;->g:Landroid/graphics/Path;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v1

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v2

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v3

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    .line 8
    new-instance v0, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v5

    iget v6, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v7

    iget v1, p0, Lcom/github/anastr/speedviewlib/e/c/k;->h:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    add-float v8, v1, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v9

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 9
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

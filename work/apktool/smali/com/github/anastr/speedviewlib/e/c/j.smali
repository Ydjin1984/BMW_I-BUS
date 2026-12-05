.class public final Lcom/github/anastr/speedviewlib/e/c/j;
.super Lcom/github/anastr/speedviewlib/e/c/c;
.source "SpindleIndicator.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/github/anastr/speedviewlib/e/c/c<",
        "Lcom/github/anastr/speedviewlib/e/c/j;",
        ">;"
    }
.end annotation


# instance fields
.field private final g:Landroid/graphics/Path;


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

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/j;->g:Landroid/graphics/Path;

    const/high16 p1, 0x41800000    # 16.0f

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
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/e/c/j;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public j()F
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v0

    const v1, 0x3e3851ec    # 0.18f

    mul-float v0, v0, v1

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
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/j;->g:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/j;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/j;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v2

    const v3, 0x3eae147b    # 0.34f

    mul-float v2, v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v4

    if-nez v4, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v4}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v4

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v5

    const v6, 0x3e3851ec    # 0.18f

    mul-float v5, v5, v6

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v6

    if-nez v6, :cond_1

    invoke-static {}, Le/t/d/i;->n()V

    :cond_1
    invoke-virtual {v6}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 4
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/j;->g:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->k()F

    move-result v2

    mul-float v2, v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-static {}, Le/t/d/i;->n()V

    :cond_2
    invoke-virtual {v3}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

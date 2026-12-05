.class public Lcom/github/mikephil/charting/charts/c;
.super Lcom/github/mikephil/charting/charts/BarChart;
.source "HorizontalBarChart.java"


# instance fields
.field private w0:Landroid/graphics/RectF;


# virtual methods
.method protected S()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget v2, v1, Lc/a/a/a/c/a;->H:F

    iget v1, v1, Lc/a/a/a/c/a;->I:F

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v4, v3, Lc/a/a/a/c/a;->I:F

    iget v3, v3, Lc/a/a/a/c/a;->H:F

    invoke-virtual {v0, v2, v1, v4, v3}, Lc/a/a/a/l/f;->g(FFFF)V

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget v2, v1, Lc/a/a/a/c/a;->H:F

    iget v1, v1, Lc/a/a/a/c/a;->I:F

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v4, v3, Lc/a/a/a/c/a;->I:F

    iget v3, v3, Lc/a/a/a/c/a;->H:F

    invoke-virtual {v0, v2, v1, v4, v3}, Lc/a/a/a/l/f;->g(FFFF)V

    return-void
.end method

.method public getHighestVisibleX()F
    .locals 4

    .line 1
    sget-object v0, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/a;->c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;

    move-result-object v0

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v1}, Lc/a/a/a/l/i;->h()F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 2
    invoke-virtual {v2}, Lc/a/a/a/l/i;->j()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->q0:Lc/a/a/a/l/c;

    .line 3
    invoke-virtual {v0, v1, v2, v3}, Lc/a/a/a/l/f;->c(FFLc/a/a/a/l/c;)V

    .line 4
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v0, v0, Lc/a/a/a/c/a;->G:F

    float-to-double v0, v0

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->q0:Lc/a/a/a/l/c;

    iget-wide v2, v2, Lc/a/a/a/l/c;->f:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public getLowestVisibleX()F
    .locals 4

    .line 1
    sget-object v0, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/a;->c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;

    move-result-object v0

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v1}, Lc/a/a/a/l/i;->h()F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 2
    invoke-virtual {v2}, Lc/a/a/a/l/i;->f()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->p0:Lc/a/a/a/l/c;

    .line 3
    invoke-virtual {v0, v1, v2, v3}, Lc/a/a/a/l/f;->c(FFLc/a/a/a/l/c;)V

    .line 4
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v0, v0, Lc/a/a/a/c/a;->H:F

    float-to-double v0, v0

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->p0:Lc/a/a/a/l/c;

    iget-wide v2, v2, Lc/a/a/a/l/c;->f:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public h()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/c;->w0:Landroid/graphics/RectF;

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/a;->A(Landroid/graphics/RectF;)V

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/c;->w0:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x0

    add-float/2addr v1, v2

    .line 3
    iget v3, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v2

    .line 4
    iget v4, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v2

    .line 5
    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v0, v2

    .line 6
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/i;->W()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 7
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget-object v5, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    invoke-virtual {v5}, Lc/a/a/a/k/a;->c()Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v2, v5}, Lc/a/a/a/c/i;->M(Landroid/graphics/Paint;)F

    move-result v2

    add-float/2addr v3, v2

    .line 8
    :cond_0
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/i;->W()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 9
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget-object v5, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    invoke-virtual {v5}, Lc/a/a/a/k/a;->c()Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v2, v5}, Lc/a/a/a/c/i;->M(Landroid/graphics/Paint;)F

    move-result v2

    add-float/2addr v0, v2

    .line 10
    :cond_1
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v5, v2, Lc/a/a/a/c/h;->L:I

    int-to-float v5, v5

    .line 11
    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 12
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/h;->J()Lc/a/a/a/c/h$a;

    move-result-object v2

    sget-object v6, Lc/a/a/a/c/h$a;->c:Lc/a/a/a/c/h$a;

    if-ne v2, v6, :cond_2

    add-float/2addr v1, v5

    goto :goto_1

    .line 13
    :cond_2
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/h;->J()Lc/a/a/a/c/h$a;

    move-result-object v2

    sget-object v6, Lc/a/a/a/c/h$a;->b:Lc/a/a/a/c/h$a;

    if-ne v2, v6, :cond_3

    :goto_0
    add-float/2addr v4, v5

    goto :goto_1

    .line 14
    :cond_3
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/h;->J()Lc/a/a/a/c/h$a;

    move-result-object v2

    sget-object v6, Lc/a/a/a/c/h$a;->d:Lc/a/a/a/c/h$a;

    if-ne v2, v6, :cond_4

    add-float/2addr v1, v5

    goto :goto_0

    .line 15
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraTopOffset()F

    move-result v2

    add-float/2addr v3, v2

    .line 16
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraRightOffset()F

    move-result v2

    add-float/2addr v4, v2

    .line 17
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraBottomOffset()F

    move-result v2

    add-float/2addr v0, v2

    .line 18
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraLeftOffset()F

    move-result v2

    add-float/2addr v1, v2

    .line 19
    iget v2, p0, Lcom/github/mikephil/charting/charts/a;->V:F

    invoke-static {v2}, Lc/a/a/a/l/h;->e(F)F

    move-result v2

    .line 20
    iget-object v5, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 21
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 22
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 23
    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 24
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 25
    invoke-virtual {v5, v6, v7, v8, v2}, Lc/a/a/a/l/i;->K(FFFF)V

    .line 26
    iget-boolean v2, p0, Lcom/github/mikephil/charting/charts/b;->b:Z

    if-eqz v2, :cond_5

    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "offsetLeft: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", offsetTop: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", offsetRight: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", offsetBottom: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MPAndroidChart"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Content: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v2}, Lc/a/a/a/l/i;->o()Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    :cond_5
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->R()V

    .line 30
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/c;->S()V

    return-void
.end method

.method public m(FF)Lc/a/a/a/f/c;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    if-nez v0, :cond_1

    .line 2
    iget-boolean p1, p0, Lcom/github/mikephil/charting/charts/b;->b:Z

    if-eqz p1, :cond_0

    const-string p1, "MPAndroidChart"

    const-string p2, "Can\'t select by touch. No data set."

    .line 3
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    return-object p1

    .line 4
    :cond_1
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getHighlighter()Lc/a/a/a/f/e;

    move-result-object v0

    invoke-interface {v0, p2, p1}, Lc/a/a/a/f/e;->a(FF)Lc/a/a/a/f/c;

    move-result-object p1

    return-object p1
.end method

.method protected n(Lc/a/a/a/f/c;)[F
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 1
    invoke-virtual {p1}, Lc/a/a/a/f/c;->e()F

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    invoke-virtual {p1}, Lc/a/a/a/f/c;->d()F

    move-result p1

    const/4 v1, 0x1

    aput p1, v0, v1

    return-object v0
.end method

.method protected p()V
    .locals 4

    .line 1
    new-instance v0, Lc/a/a/a/l/b;

    invoke-direct {v0}, Lc/a/a/a/l/b;-><init>()V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 2
    invoke-super {p0}, Lcom/github/mikephil/charting/charts/BarChart;->p()V

    .line 3
    new-instance v0, Lc/a/a/a/l/g;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-direct {v0, v1}, Lc/a/a/a/l/g;-><init>(Lc/a/a/a/l/i;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    .line 4
    new-instance v0, Lc/a/a/a/l/g;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-direct {v0, v1}, Lc/a/a/a/l/g;-><init>(Lc/a/a/a/l/i;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    .line 5
    new-instance v0, Lc/a/a/a/k/e;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->v:Lc/a/a/a/a/a;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-direct {v0, p0, v1, v2}, Lc/a/a/a/k/e;-><init>(Lc/a/a/a/g/a/a;Lc/a/a/a/a/a;Lc/a/a/a/l/i;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    .line 6
    new-instance v0, Lc/a/a/a/f/d;

    invoke-direct {v0, p0}, Lc/a/a/a/f/d;-><init>(Lc/a/a/a/g/a/a;)V

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/b;->setHighlighter(Lc/a/a/a/f/b;)V

    .line 7
    new-instance v0, Lc/a/a/a/k/k;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    invoke-direct {v0, v1, v2, v3}, Lc/a/a/a/k/k;-><init>(Lc/a/a/a/l/i;Lc/a/a/a/c/i;Lc/a/a/a/l/f;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    .line 8
    new-instance v0, Lc/a/a/a/k/k;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    invoke-direct {v0, v1, v2, v3}, Lc/a/a/a/k/k;-><init>(Lc/a/a/a/l/i;Lc/a/a/a/c/i;Lc/a/a/a/l/f;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    .line 9
    new-instance v0, Lc/a/a/a/k/i;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    invoke-direct {v0, v1, v2, v3, p0}, Lc/a/a/a/k/i;-><init>(Lc/a/a/a/l/i;Lc/a/a/a/c/h;Lc/a/a/a/l/f;Lcom/github/mikephil/charting/charts/BarChart;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    return-void
.end method

.method public setVisibleXRangeMaximum(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v0, v0, Lc/a/a/a/c/a;->I:F

    div-float/2addr v0, p1

    .line 2
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {p1, v0}, Lc/a/a/a/l/i;->R(F)V

    return-void
.end method

.method public setVisibleXRangeMinimum(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v0, v0, Lc/a/a/a/c/a;->I:F

    div-float/2addr v0, p1

    .line 2
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {p1, v0}, Lc/a/a/a/l/i;->P(F)V

    return-void
.end method

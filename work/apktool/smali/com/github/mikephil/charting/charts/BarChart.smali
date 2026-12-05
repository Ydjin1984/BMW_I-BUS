.class public Lcom/github/mikephil/charting/charts/BarChart;
.super Lcom/github/mikephil/charting/charts/a;
.source "BarChart.java"

# interfaces
.implements Lc/a/a/a/g/a/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/github/mikephil/charting/charts/a<",
        "Lc/a/a/a/d/a;",
        ">;",
        "Lc/a/a/a/g/a/a;"
    }
.end annotation


# instance fields
.field protected s0:Z

.field private t0:Z

.field private u0:Z

.field private v0:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lcom/github/mikephil/charting/charts/a;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->s0:Z

    const/4 v0, 0x1

    .line 3
    iput-boolean v0, p0, Lcom/github/mikephil/charting/charts/BarChart;->t0:Z

    .line 4
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->u0:Z

    .line 5
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->v0:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 6
    invoke-direct {p0, p1, p2}, Lcom/github/mikephil/charting/charts/a;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 7
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->s0:Z

    const/4 p2, 0x1

    .line 8
    iput-boolean p2, p0, Lcom/github/mikephil/charting/charts/BarChart;->t0:Z

    .line 9
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->u0:Z

    .line 10
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->v0:Z

    return-void
.end method


# virtual methods
.method public b()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/BarChart;->u0:Z

    return v0
.end method

.method public d()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/BarChart;->t0:Z

    return v0
.end method

.method public e()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/BarChart;->s0:Z

    return v0
.end method

.method public getBarData()Lc/a/a/a/d/a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v0, Lc/a/a/a/d/a;

    return-object v0
.end method

.method public m(FF)Lc/a/a/a/f/c;
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    if-nez v0, :cond_0

    const-string p1, "MPAndroidChart"

    const-string p2, "Can\'t select by touch. No data set."

    .line 2
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getHighlighter()Lc/a/a/a/f/e;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lc/a/a/a/f/e;->a(FF)Lc/a/a/a/f/c;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 4
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/BarChart;->e()Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 5
    :cond_1
    new-instance p2, Lc/a/a/a/f/c;

    invoke-virtual {p1}, Lc/a/a/a/f/c;->g()F

    move-result v1

    invoke-virtual {p1}, Lc/a/a/a/f/c;->i()F

    move-result v2

    .line 6
    invoke-virtual {p1}, Lc/a/a/a/f/c;->h()F

    move-result v3

    invoke-virtual {p1}, Lc/a/a/a/f/c;->j()F

    move-result v4

    .line 7
    invoke-virtual {p1}, Lc/a/a/a/f/c;->c()I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {p1}, Lc/a/a/a/f/c;->b()Lc/a/a/a/c/i$a;

    move-result-object v7

    move-object v0, p2

    invoke-direct/range {v0 .. v7}, Lc/a/a/a/f/c;-><init>(FFFFIILc/a/a/a/c/i$a;)V

    return-object p2

    :cond_2
    :goto_0
    return-object p1
.end method

.method protected p()V
    .locals 3

    .line 1
    invoke-super {p0}, Lcom/github/mikephil/charting/charts/a;->p()V

    .line 2
    new-instance v0, Lc/a/a/a/k/b;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->v:Lc/a/a/a/a/a;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-direct {v0, p0, v1, v2}, Lc/a/a/a/k/b;-><init>(Lc/a/a/a/g/a/a;Lc/a/a/a/a/a;Lc/a/a/a/l/i;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    .line 3
    new-instance v0, Lc/a/a/a/f/a;

    invoke-direct {v0, p0}, Lc/a/a/a/f/a;-><init>(Lc/a/a/a/g/a/a;)V

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/b;->setHighlighter(Lc/a/a/a/f/b;)V

    .line 4
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getXAxis()Lc/a/a/a/c/h;

    move-result-object v0

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Lc/a/a/a/c/a;->G(F)V

    .line 5
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getXAxis()Lc/a/a/a/c/h;

    move-result-object v0

    invoke-virtual {v0, v1}, Lc/a/a/a/c/a;->F(F)V

    return-void
.end method

.method public setDrawBarShadow(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->u0:Z

    return-void
.end method

.method public setDrawValueAboveBar(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->t0:Z

    return-void
.end method

.method public setFitBars(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->v0:Z

    return-void
.end method

.method public setHighlightFullBarEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/BarChart;->s0:Z

    return-void
.end method

.method protected z()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/BarChart;->v0:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/a;

    invoke-virtual {v1}, Lc/a/a/a/d/h;->m()F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v2, Lc/a/a/a/d/a;

    invoke-virtual {v2}, Lc/a/a/a/d/a;->s()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v2, Lc/a/a/a/d/a;

    invoke-virtual {v2}, Lc/a/a/a/d/h;->l()F

    move-result v2

    iget-object v4, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v4, Lc/a/a/a/d/a;

    invoke-virtual {v4}, Lc/a/a/a/d/a;->s()F

    move-result v4

    div-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/a;->i(FF)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/a;

    invoke-virtual {v1}, Lc/a/a/a/d/h;->m()F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v2, Lc/a/a/a/d/a;

    invoke-virtual {v2}, Lc/a/a/a/d/h;->l()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/a;->i(FF)V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/a;

    sget-object v2, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {v1, v2}, Lc/a/a/a/d/h;->q(Lc/a/a/a/c/i$a;)F

    move-result v1

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v3, Lc/a/a/a/d/a;

    invoke-virtual {v3, v2}, Lc/a/a/a/d/h;->o(Lc/a/a/a/c/i$a;)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/i;->i(FF)V

    .line 5
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/a;

    sget-object v2, Lc/a/a/a/c/i$a;->c:Lc/a/a/a/c/i$a;

    invoke-virtual {v1, v2}, Lc/a/a/a/d/h;->q(Lc/a/a/a/c/i$a;)F

    move-result v1

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v3, Lc/a/a/a/d/a;

    invoke-virtual {v3, v2}, Lc/a/a/a/d/h;->o(Lc/a/a/a/c/i$a;)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/i;->i(FF)V

    return-void
.end method

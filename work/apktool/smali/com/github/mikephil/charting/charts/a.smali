.class public abstract Lcom/github/mikephil/charting/charts/a;
.super Lcom/github/mikephil/charting/charts/b;
.source "BarLineChartBase.java"

# interfaces
.implements Lc/a/a/a/g/a/b;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "RtlHardcoded"
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lc/a/a/a/d/d<",
        "+",
        "Lc/a/a/a/g/b/b<",
        "+",
        "Lc/a/a/a/d/j;",
        ">;>;>",
        "Lcom/github/mikephil/charting/charts/b<",
        "TT;>;",
        "Lc/a/a/a/g/a/b;"
    }
.end annotation


# instance fields
.field protected H:I

.field protected I:Z

.field protected J:Z

.field protected K:Z

.field protected L:Z

.field private M:Z

.field private N:Z

.field private O:Z

.field private P:Z

.field protected Q:Landroid/graphics/Paint;

.field protected R:Landroid/graphics/Paint;

.field protected S:Z

.field protected T:Z

.field protected U:Z

.field protected V:F

.field protected W:Z

.field protected a0:Lc/a/a/a/i/e;

.field protected b0:Lc/a/a/a/c/i;

.field protected c0:Lc/a/a/a/c/i;

.field protected d0:Lc/a/a/a/k/j;

.field protected e0:Lc/a/a/a/k/j;

.field protected f0:Lc/a/a/a/l/f;

.field protected g0:Lc/a/a/a/l/f;

.field protected h0:Lc/a/a/a/k/h;

.field private i0:J

.field private j0:J

.field private k0:Landroid/graphics/RectF;

.field protected l0:Landroid/graphics/Matrix;

.field protected m0:Landroid/graphics/Matrix;

.field private n0:Z

.field protected o0:[F

.field protected p0:Lc/a/a/a/l/c;

.field protected q0:Lc/a/a/a/l/c;

.field protected r0:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 26
    invoke-direct {p0, p1}, Lcom/github/mikephil/charting/charts/b;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    .line 27
    iput p1, p0, Lcom/github/mikephil/charting/charts/a;->H:I

    const/4 p1, 0x0

    .line 28
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->I:Z

    .line 29
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->J:Z

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->K:Z

    .line 31
    iput-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->L:Z

    .line 32
    iput-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->M:Z

    .line 33
    iput-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->N:Z

    .line 34
    iput-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->O:Z

    .line 35
    iput-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->P:Z

    .line 36
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->S:Z

    .line 37
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->T:Z

    .line 38
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->U:Z

    const/high16 v0, 0x41700000    # 15.0f

    .line 39
    iput v0, p0, Lcom/github/mikephil/charting/charts/a;->V:F

    .line 40
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->W:Z

    const-wide/16 v0, 0x0

    .line 41
    iput-wide v0, p0, Lcom/github/mikephil/charting/charts/a;->i0:J

    .line 42
    iput-wide v0, p0, Lcom/github/mikephil/charting/charts/a;->j0:J

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->k0:Landroid/graphics/RectF;

    .line 44
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->l0:Landroid/graphics/Matrix;

    .line 45
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->m0:Landroid/graphics/Matrix;

    .line 46
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->n0:Z

    const/4 p1, 0x2

    new-array v0, p1, [F

    .line 47
    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->o0:[F

    const-wide/16 v0, 0x0

    .line 48
    invoke-static {v0, v1, v0, v1}, Lc/a/a/a/l/c;->b(DD)Lc/a/a/a/l/c;

    move-result-object v2

    iput-object v2, p0, Lcom/github/mikephil/charting/charts/a;->p0:Lc/a/a/a/l/c;

    .line 49
    invoke-static {v0, v1, v0, v1}, Lc/a/a/a/l/c;->b(DD)Lc/a/a/a/l/c;

    move-result-object v0

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->q0:Lc/a/a/a/l/c;

    new-array p1, p1, [F

    .line 50
    iput-object p1, p0, Lcom/github/mikephil/charting/charts/a;->r0:[F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/github/mikephil/charting/charts/b;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x64

    .line 2
    iput p1, p0, Lcom/github/mikephil/charting/charts/a;->H:I

    const/4 p1, 0x0

    .line 3
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->I:Z

    .line 4
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->J:Z

    const/4 p2, 0x1

    .line 5
    iput-boolean p2, p0, Lcom/github/mikephil/charting/charts/a;->K:Z

    .line 6
    iput-boolean p2, p0, Lcom/github/mikephil/charting/charts/a;->L:Z

    .line 7
    iput-boolean p2, p0, Lcom/github/mikephil/charting/charts/a;->M:Z

    .line 8
    iput-boolean p2, p0, Lcom/github/mikephil/charting/charts/a;->N:Z

    .line 9
    iput-boolean p2, p0, Lcom/github/mikephil/charting/charts/a;->O:Z

    .line 10
    iput-boolean p2, p0, Lcom/github/mikephil/charting/charts/a;->P:Z

    .line 11
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->S:Z

    .line 12
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->T:Z

    .line 13
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->U:Z

    const/high16 p2, 0x41700000    # 15.0f

    .line 14
    iput p2, p0, Lcom/github/mikephil/charting/charts/a;->V:F

    .line 15
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->W:Z

    const-wide/16 v0, 0x0

    .line 16
    iput-wide v0, p0, Lcom/github/mikephil/charting/charts/a;->i0:J

    .line 17
    iput-wide v0, p0, Lcom/github/mikephil/charting/charts/a;->j0:J

    .line 18
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/github/mikephil/charting/charts/a;->k0:Landroid/graphics/RectF;

    .line 19
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/github/mikephil/charting/charts/a;->l0:Landroid/graphics/Matrix;

    .line 20
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/github/mikephil/charting/charts/a;->m0:Landroid/graphics/Matrix;

    .line 21
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->n0:Z

    const/4 p1, 0x2

    new-array p2, p1, [F

    .line 22
    iput-object p2, p0, Lcom/github/mikephil/charting/charts/a;->o0:[F

    const-wide/16 v0, 0x0

    .line 23
    invoke-static {v0, v1, v0, v1}, Lc/a/a/a/l/c;->b(DD)Lc/a/a/a/l/c;

    move-result-object p2

    iput-object p2, p0, Lcom/github/mikephil/charting/charts/a;->p0:Lc/a/a/a/l/c;

    .line 24
    invoke-static {v0, v1, v0, v1}, Lc/a/a/a/l/c;->b(DD)Lc/a/a/a/l/c;

    move-result-object p2

    iput-object p2, p0, Lcom/github/mikephil/charting/charts/a;->q0:Lc/a/a/a/l/c;

    new-array p1, p1, [F

    .line 25
    iput-object p1, p0, Lcom/github/mikephil/charting/charts/a;->r0:[F

    return-void
.end method


# virtual methods
.method protected A(Landroid/graphics/RectF;)V
    .locals 4

    const/4 v0, 0x0

    .line 1
    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 2
    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 3
    iput v0, p1, Landroid/graphics/RectF;->top:F

    .line 4
    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    .line 5
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lc/a/a/a/c/b;->f()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v0}, Lc/a/a/a/c/e;->D()Z

    move-result v0

    if-nez v0, :cond_9

    .line 6
    sget-object v0, Lcom/github/mikephil/charting/charts/a$a;->c:[I

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v1}, Lc/a/a/a/c/e;->y()Lc/a/a/a/c/e$e;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    .line 7
    :cond_0
    sget-object v0, Lcom/github/mikephil/charting/charts/a$a;->a:[I

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->A()Lc/a/a/a/c/e$f;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    goto/16 :goto_0

    .line 8
    :cond_1
    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    iget v1, v1, Lc/a/a/a/c/e;->y:F

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 9
    invoke-virtual {v2}, Lc/a/a/a/l/i;->l()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->v()F

    move-result v3

    mul-float v2, v2, v3

    .line 10
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    .line 11
    invoke-virtual {v2}, Lc/a/a/a/c/b;->e()F

    move-result v2

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    goto/16 :goto_0

    .line 12
    :cond_2
    iget v0, p1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    iget v1, v1, Lc/a/a/a/c/e;->y:F

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 13
    invoke-virtual {v2}, Lc/a/a/a/l/i;->l()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->v()F

    move-result v3

    mul-float v2, v2, v3

    .line 14
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    .line 15
    invoke-virtual {v2}, Lc/a/a/a/c/b;->e()F

    move-result v2

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->top:F

    goto/16 :goto_0

    .line 16
    :cond_3
    sget-object v0, Lcom/github/mikephil/charting/charts/a$a;->b:[I

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->u()Lc/a/a/a/c/e$d;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v2, :cond_8

    if-eq v0, v1, :cond_7

    const/4 v3, 0x3

    if-eq v0, v3, :cond_4

    goto/16 :goto_0

    .line 17
    :cond_4
    sget-object v0, Lcom/github/mikephil/charting/charts/a$a;->a:[I

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->A()Lc/a/a/a/c/e$f;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v2, :cond_6

    if-eq v0, v1, :cond_5

    goto/16 :goto_0

    .line 18
    :cond_5
    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    iget v1, v1, Lc/a/a/a/c/e;->y:F

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 19
    invoke-virtual {v2}, Lc/a/a/a/l/i;->l()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->v()F

    move-result v3

    mul-float v2, v2, v3

    .line 20
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    .line 21
    invoke-virtual {v2}, Lc/a/a/a/c/b;->e()F

    move-result v2

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    goto :goto_0

    .line 22
    :cond_6
    iget v0, p1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    iget v1, v1, Lc/a/a/a/c/e;->y:F

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 23
    invoke-virtual {v2}, Lc/a/a/a/l/i;->l()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->v()F

    move-result v3

    mul-float v2, v2, v3

    .line 24
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    .line 25
    invoke-virtual {v2}, Lc/a/a/a/c/b;->e()F

    move-result v2

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->top:F

    goto :goto_0

    .line 26
    :cond_7
    iget v0, p1, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    iget v1, v1, Lc/a/a/a/c/e;->x:F

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 27
    invoke-virtual {v2}, Lc/a/a/a/l/i;->m()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->v()F

    move-result v3

    mul-float v2, v2, v3

    .line 28
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    .line 29
    invoke-virtual {v2}, Lc/a/a/a/c/b;->d()F

    move-result v2

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->right:F

    goto :goto_0

    .line 30
    :cond_8
    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    iget v1, v1, Lc/a/a/a/c/e;->x:F

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 31
    invoke-virtual {v2}, Lc/a/a/a/l/i;->m()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    invoke-virtual {v3}, Lc/a/a/a/c/e;->v()F

    move-result v3

    mul-float v2, v2, v3

    .line 32
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    .line 33
    invoke-virtual {v2}, Lc/a/a/a/c/b;->d()F

    move-result v2

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->left:F

    :cond_9
    :goto_0
    return-void
.end method

.method protected B(Landroid/graphics/Canvas;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->S:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v0}, Lc/a/a/a/l/i;->o()Landroid/graphics/RectF;

    move-result-object v0

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->Q:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3
    :cond_0
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->T:Z

    if-eqz v0, :cond_1

    .line 4
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v0}, Lc/a/a/a/l/i;->o()Landroid/graphics/RectF;

    move-result-object v0

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->R:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method public C(Lc/a/a/a/c/i$a;)Lc/a/a/a/c/i;
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    if-ne p1, v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    return-object p1

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    return-object p1
.end method

.method public D(FF)Lc/a/a/a/g/b/b;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/github/mikephil/charting/charts/b;->m(FF)Lc/a/a/a/f/c;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast p2, Lc/a/a/a/d/d;

    invoke-virtual {p1}, Lc/a/a/a/f/c;->c()I

    move-result p1

    invoke-virtual {p2, p1}, Lc/a/a/a/d/h;->e(I)Lc/a/a/a/g/b/d;

    move-result-object p1

    check-cast p1, Lc/a/a/a/g/b/b;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public E()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v0}, Lc/a/a/a/l/i;->t()Z

    move-result v0

    return v0
.end method

.method public F()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v0}, Lc/a/a/a/c/i;->V()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v0}, Lc/a/a/a/c/i;->V()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public G()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->U:Z

    return v0
.end method

.method public H()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->K:Z

    return v0
.end method

.method public I()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->M:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->N:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public J()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->M:Z

    return v0
.end method

.method public K()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->N:Z

    return v0
.end method

.method public L()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v0}, Lc/a/a/a/l/i;->u()Z

    move-result v0

    return v0
.end method

.method public M()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->L:Z

    return v0
.end method

.method public N()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->J:Z

    return v0
.end method

.method public O()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->O:Z

    return v0
.end method

.method public P()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->P:Z

    return v0
.end method

.method public Q(F)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    sget-object v1, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    .line 2
    invoke-virtual {p0, v1}, Lcom/github/mikephil/charting/charts/a;->c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;

    move-result-object v1

    const/4 v2, 0x0

    .line 3
    invoke-static {v0, p1, v2, v1, p0}, Lc/a/a/a/h/a;->b(Lc/a/a/a/l/i;FFLc/a/a/a/l/f;Landroid/view/View;)Lc/a/a/a/h/a;

    move-result-object p1

    .line 4
    invoke-virtual {p0, p1}, Lcom/github/mikephil/charting/charts/b;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected R()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v1}, Lc/a/a/a/c/i;->V()Z

    move-result v1

    invoke-virtual {v0, v1}, Lc/a/a/a/l/f;->f(Z)V

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v1}, Lc/a/a/a/c/i;->V()Z

    move-result v1

    invoke-virtual {v0, v1}, Lc/a/a/a/l/f;->f(Z)V

    return-void
.end method

.method protected S()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/b;->b:Z

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Preparing Value-Px Matrix, xmin: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v1, v1, Lc/a/a/a/c/a;->H:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", xmax: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v1, v1, Lc/a/a/a/c/a;->G:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", xdelta: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v1, v1, Lc/a/a/a/c/a;->I:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MPAndroidChart"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v2, v1, Lc/a/a/a/c/a;->H:F

    iget v1, v1, Lc/a/a/a/c/a;->I:F

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget v4, v3, Lc/a/a/a/c/a;->I:F

    iget v3, v3, Lc/a/a/a/c/a;->H:F

    invoke-virtual {v0, v2, v1, v4, v3}, Lc/a/a/a/l/f;->g(FFFF)V

    .line 4
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v2, v1, Lc/a/a/a/c/a;->H:F

    iget v1, v1, Lc/a/a/a/c/a;->I:F

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget v4, v3, Lc/a/a/a/c/a;->I:F

    iget v3, v3, Lc/a/a/a/c/a;->H:F

    invoke-virtual {v0, v2, v1, v4, v3}, Lc/a/a/a/l/f;->g(FFFF)V

    return-void
.end method

.method public T(FFFF)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    neg-float v4, p4

    iget-object v5, p0, Lcom/github/mikephil/charting/charts/a;->l0:Landroid/graphics/Matrix;

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v5}, Lc/a/a/a/l/i;->S(FFFFLandroid/graphics/Matrix;)V

    .line 2
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object p2, p0, Lcom/github/mikephil/charting/charts/a;->l0:Landroid/graphics/Matrix;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p0, p3}, Lc/a/a/a/l/i;->J(Landroid/graphics/Matrix;Landroid/view/View;Z)Landroid/graphics/Matrix;

    .line 3
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->h()V

    .line 4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->postInvalidate()V

    return-void
.end method

.method public a(Lc/a/a/a/c/i$a;)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/github/mikephil/charting/charts/a;->C(Lc/a/a/a/c/i$a;)Lc/a/a/a/c/i;

    move-result-object p1

    invoke-virtual {p1}, Lc/a/a/a/c/i;->V()Z

    move-result p1

    return p1
.end method

.method public c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    if-ne p1, v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    return-object p1

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    return-object p1
.end method

.method public computeScroll()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->o:Lc/a/a/a/i/b;

    instance-of v1, v0, Lc/a/a/a/i/a;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lc/a/a/a/i/a;

    invoke-virtual {v0}, Lc/a/a/a/i/a;->f()V

    :cond_0
    return-void
.end method

.method public getAxisLeft()Lc/a/a/a/c/i;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    return-object v0
.end method

.method public getAxisRight()Lc/a/a/a/c/i;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    return-object v0
.end method

.method public bridge synthetic getData()Lc/a/a/a/d/d;
    .locals 1

    .line 1
    invoke-super {p0}, Lcom/github/mikephil/charting/charts/b;->getData()Lc/a/a/a/d/h;

    move-result-object v0

    check-cast v0, Lc/a/a/a/d/d;

    return-object v0
.end method

.method public getDrawListener()Lc/a/a/a/i/e;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->a0:Lc/a/a/a/i/e;

    return-object v0
.end method

.method public getHighestVisibleX()F
    .locals 4

    .line 1
    sget-object v0, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/a;->c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;

    move-result-object v0

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v1}, Lc/a/a/a/l/i;->i()F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 2
    invoke-virtual {v2}, Lc/a/a/a/l/i;->f()F

    move-result v2

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->q0:Lc/a/a/a/l/c;

    .line 3
    invoke-virtual {v0, v1, v2, v3}, Lc/a/a/a/l/f;->c(FFLc/a/a/a/l/c;)V

    .line 4
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v0, v0, Lc/a/a/a/c/a;->G:F

    float-to-double v0, v0

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->q0:Lc/a/a/a/l/c;

    iget-wide v2, v2, Lc/a/a/a/l/c;->e:D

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

    iget-wide v2, v2, Lc/a/a/a/l/c;->e:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public getMaxVisibleCount()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/mikephil/charting/charts/a;->H:I

    return v0
.end method

.method public getMinOffset()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/mikephil/charting/charts/a;->V:F

    return v0
.end method

.method public getRendererLeftYAxis()Lc/a/a/a/k/j;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    return-object v0
.end method

.method public getRendererRightYAxis()Lc/a/a/a/k/j;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    return-object v0
.end method

.method public getRendererXAxis()Lc/a/a/a/k/h;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    return-object v0
.end method

.method public getScaleX()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 2
    :cond_0
    invoke-virtual {v0}, Lc/a/a/a/l/i;->q()F

    move-result v0

    return v0
.end method

.method public getScaleY()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 2
    :cond_0
    invoke-virtual {v0}, Lc/a/a/a/l/i;->r()F

    move-result v0

    return v0
.end method

.method public getVisibleXRange()F
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->getHighestVisibleX()F

    move-result v0

    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->getLowestVisibleX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    return v0
.end method

.method public getYChartMax()F
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget v0, v0, Lc/a/a/a/c/a;->G:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget v1, v1, Lc/a/a/a/c/a;->G:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method public getYChartMin()F
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget v0, v0, Lc/a/a/a/c/a;->H:F

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget v1, v1, Lc/a/a/a/c/a;->H:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method public h()V
    .locals 9

    .line 1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/a;->n0:Z

    if-nez v0, :cond_5

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->k0:Landroid/graphics/RectF;

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/a;->A(Landroid/graphics/RectF;)V

    .line 3
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->k0:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x0

    add-float/2addr v1, v2

    .line 4
    iget v3, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v2

    .line 5
    iget v4, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v2

    .line 6
    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v0, v2

    .line 7
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/i;->W()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 8
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget-object v5, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    .line 9
    invoke-virtual {v5}, Lc/a/a/a/k/a;->c()Landroid/graphics/Paint;

    move-result-object v5

    .line 10
    invoke-virtual {v2, v5}, Lc/a/a/a/c/i;->N(Landroid/graphics/Paint;)F

    move-result v2

    add-float/2addr v1, v2

    .line 11
    :cond_0
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/i;->W()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 12
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget-object v5, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    .line 13
    invoke-virtual {v5}, Lc/a/a/a/k/a;->c()Landroid/graphics/Paint;

    move-result-object v5

    .line 14
    invoke-virtual {v2, v5}, Lc/a/a/a/c/i;->N(Landroid/graphics/Paint;)F

    move-result v2

    add-float/2addr v4, v2

    .line 15
    :cond_1
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->A()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 16
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v5, v2, Lc/a/a/a/c/h;->M:I

    int-to-float v5, v5

    invoke-virtual {v2}, Lc/a/a/a/c/b;->e()F

    move-result v2

    add-float/2addr v5, v2

    .line 17
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/h;->J()Lc/a/a/a/c/h$a;

    move-result-object v2

    sget-object v6, Lc/a/a/a/c/h$a;->c:Lc/a/a/a/c/h$a;

    if-ne v2, v6, :cond_2

    add-float/2addr v0, v5

    goto :goto_1

    .line 18
    :cond_2
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/h;->J()Lc/a/a/a/c/h$a;

    move-result-object v2

    sget-object v6, Lc/a/a/a/c/h$a;->b:Lc/a/a/a/c/h$a;

    if-ne v2, v6, :cond_3

    :goto_0
    add-float/2addr v3, v5

    goto :goto_1

    .line 19
    :cond_3
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/h;->J()Lc/a/a/a/c/h$a;

    move-result-object v2

    sget-object v6, Lc/a/a/a/c/h$a;->d:Lc/a/a/a/c/h$a;

    if-ne v2, v6, :cond_4

    add-float/2addr v0, v5

    goto :goto_0

    .line 20
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraTopOffset()F

    move-result v2

    add-float/2addr v3, v2

    .line 21
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraRightOffset()F

    move-result v2

    add-float/2addr v4, v2

    .line 22
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraBottomOffset()F

    move-result v2

    add-float/2addr v0, v2

    .line 23
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->getExtraLeftOffset()F

    move-result v2

    add-float/2addr v1, v2

    .line 24
    iget v2, p0, Lcom/github/mikephil/charting/charts/a;->V:F

    invoke-static {v2}, Lc/a/a/a/l/h;->e(F)F

    move-result v2

    .line 25
    iget-object v5, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    .line 26
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 27
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 28
    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 29
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 30
    invoke-virtual {v5, v6, v7, v8, v2}, Lc/a/a/a/l/i;->K(FFFF)V

    .line 31
    iget-boolean v2, p0, Lcom/github/mikephil/charting/charts/b;->b:Z

    if-eqz v2, :cond_5

    .line 32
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

    .line 33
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

    .line 34
    :cond_5
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->R()V

    .line 35
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->S()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1
    invoke-super {p0, p1}, Lcom/github/mikephil/charting/charts/b;->onDraw(Landroid/graphics/Canvas;)V

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    if-nez v0, :cond_0

    return-void

    .line 3
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 4
    invoke-virtual {p0, p1}, Lcom/github/mikephil/charting/charts/a;->B(Landroid/graphics/Canvas;)V

    .line 5
    iget-boolean v2, p0, Lcom/github/mikephil/charting/charts/a;->I:Z

    if-eqz v2, :cond_1

    .line 6
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->y()V

    .line 7
    :cond_1
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 8
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget v4, v3, Lc/a/a/a/c/a;->H:F

    iget v5, v3, Lc/a/a/a/c/a;->G:F

    invoke-virtual {v3}, Lc/a/a/a/c/i;->V()Z

    move-result v3

    invoke-virtual {v2, v4, v5, v3}, Lc/a/a/a/k/a;->a(FFZ)V

    .line 9
    :cond_2
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 10
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget v4, v3, Lc/a/a/a/c/a;->H:F

    iget v5, v3, Lc/a/a/a/c/a;->G:F

    invoke-virtual {v3}, Lc/a/a/a/c/i;->V()Z

    move-result v3

    invoke-virtual {v2, v4, v5, v3}, Lc/a/a/a/k/a;->a(FFZ)V

    .line 11
    :cond_3
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 12
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v4, v3, Lc/a/a/a/c/a;->H:F

    iget v3, v3, Lc/a/a/a/c/a;->G:F

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v3, v5}, Lc/a/a/a/k/h;->a(FFZ)V

    .line 13
    :cond_4
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/h;->j(Landroid/graphics/Canvas;)V

    .line 14
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->j(Landroid/graphics/Canvas;)V

    .line 15
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->j(Landroid/graphics/Canvas;)V

    .line 16
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->y()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 17
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/h;->k(Landroid/graphics/Canvas;)V

    .line 18
    :cond_5
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->y()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 19
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->k(Landroid/graphics/Canvas;)V

    .line 20
    :cond_6
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->y()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 21
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->k(Landroid/graphics/Canvas;)V

    .line 22
    :cond_7
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->B()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 23
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/h;->n(Landroid/graphics/Canvas;)V

    .line 24
    :cond_8
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->B()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 25
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->l(Landroid/graphics/Canvas;)V

    .line 26
    :cond_9
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->B()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 27
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->l(Landroid/graphics/Canvas;)V

    .line 28
    :cond_a
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 29
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v3}, Lc/a/a/a/l/i;->o()Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 30
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    invoke-virtual {v3, p1}, Lc/a/a/a/k/d;->b(Landroid/graphics/Canvas;)V

    .line 31
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v3}, Lc/a/a/a/c/a;->y()Z

    move-result v3

    if-nez v3, :cond_b

    .line 32
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    invoke-virtual {v3, p1}, Lc/a/a/a/k/h;->k(Landroid/graphics/Canvas;)V

    .line 33
    :cond_b
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v3}, Lc/a/a/a/c/a;->y()Z

    move-result v3

    if-nez v3, :cond_c

    .line 34
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    invoke-virtual {v3, p1}, Lc/a/a/a/k/j;->k(Landroid/graphics/Canvas;)V

    .line 35
    :cond_c
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v3}, Lc/a/a/a/c/a;->y()Z

    move-result v3

    if-nez v3, :cond_d

    .line 36
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    invoke-virtual {v3, p1}, Lc/a/a/a/k/j;->k(Landroid/graphics/Canvas;)V

    .line 37
    :cond_d
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/b;->x()Z

    move-result v3

    if-eqz v3, :cond_e

    .line 38
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    iget-object v4, p0, Lcom/github/mikephil/charting/charts/b;->B:[Lc/a/a/a/f/c;

    invoke-virtual {v3, p1, v4}, Lc/a/a/a/k/d;->d(Landroid/graphics/Canvas;[Lc/a/a/a/f/c;)V

    .line 39
    :cond_e
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 40
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/d;->c(Landroid/graphics/Canvas;)V

    .line 41
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->B()Z

    move-result v2

    if-nez v2, :cond_f

    .line 42
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/h;->n(Landroid/graphics/Canvas;)V

    .line 43
    :cond_f
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_10

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->B()Z

    move-result v2

    if-nez v2, :cond_10

    .line 44
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->l(Landroid/graphics/Canvas;)V

    .line 45
    :cond_10
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/b;->f()Z

    move-result v2

    if-eqz v2, :cond_11

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v2}, Lc/a/a/a/c/a;->B()Z

    move-result v2

    if-nez v2, :cond_11

    .line 46
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->l(Landroid/graphics/Canvas;)V

    .line 47
    :cond_11
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/h;->i(Landroid/graphics/Canvas;)V

    .line 48
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->i(Landroid/graphics/Canvas;)V

    .line 49
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/j;->i(Landroid/graphics/Canvas;)V

    .line 50
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->G()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 51
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 52
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v3}, Lc/a/a/a/l/i;->o()Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 53
    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    invoke-virtual {v3, p1}, Lc/a/a/a/k/d;->e(Landroid/graphics/Canvas;)V

    .line 54
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_0

    .line 55
    :cond_12
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/d;->e(Landroid/graphics/Canvas;)V

    .line 56
    :goto_0
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->r:Lc/a/a/a/k/f;

    invoke-virtual {v2, p1}, Lc/a/a/a/k/f;->d(Landroid/graphics/Canvas;)V

    .line 57
    invoke-virtual {p0, p1}, Lcom/github/mikephil/charting/charts/b;->j(Landroid/graphics/Canvas;)V

    .line 58
    invoke-virtual {p0, p1}, Lcom/github/mikephil/charting/charts/b;->k(Landroid/graphics/Canvas;)V

    .line 59
    iget-boolean p1, p0, Lcom/github/mikephil/charting/charts/b;->b:Z

    if-eqz p1, :cond_13

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 61
    iget-wide v0, p0, Lcom/github/mikephil/charting/charts/a;->i0:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/github/mikephil/charting/charts/a;->i0:J

    .line 62
    iget-wide v4, p0, Lcom/github/mikephil/charting/charts/a;->j0:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/github/mikephil/charting/charts/a;->j0:J

    .line 63
    div-long/2addr v0, v4

    .line 64
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Drawtime: "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms, average: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms, cycles: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/github/mikephil/charting/charts/a;->j0:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MPAndroidChart"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->r0:[F

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v3, 0x0

    aput v2, v0, v3

    .line 2
    iget-boolean v2, p0, Lcom/github/mikephil/charting/charts/a;->W:Z

    if-eqz v2, :cond_0

    .line 3
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v2}, Lc/a/a/a/l/i;->h()F

    move-result v2

    aput v2, v0, v3

    .line 4
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->r0:[F

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v2}, Lc/a/a/a/l/i;->j()F

    move-result v2

    aput v2, v0, v1

    .line 5
    sget-object v0, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/a;->c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;

    move-result-object v0

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->r0:[F

    invoke-virtual {v0, v2}, Lc/a/a/a/l/f;->d([F)V

    .line 6
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/github/mikephil/charting/charts/b;->onSizeChanged(IIII)V

    .line 7
    iget-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->W:Z

    if-eqz p1, :cond_1

    .line 8
    sget-object p1, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {p0, p1}, Lcom/github/mikephil/charting/charts/a;->c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;

    move-result-object p1

    iget-object p2, p0, Lcom/github/mikephil/charting/charts/a;->r0:[F

    invoke-virtual {p1, p2}, Lc/a/a/a/l/f;->e([F)V

    .line 9
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object p2, p0, Lcom/github/mikephil/charting/charts/a;->r0:[F

    invoke-virtual {p1, p2, p0}, Lc/a/a/a/l/i;->e([FLandroid/view/View;)V

    goto :goto_0

    .line 10
    :cond_1
    iget-object p1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {p1}, Lc/a/a/a/l/i;->p()Landroid/graphics/Matrix;

    move-result-object p2

    invoke-virtual {p1, p2, p0, v1}, Lc/a/a/a/l/i;->J(Landroid/graphics/Matrix;Landroid/view/View;Z)Landroid/graphics/Matrix;

    :goto_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->o:Lc/a/a/a/i/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    if-nez v2, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-boolean v2, p0, Lcom/github/mikephil/charting/charts/b;->k:Z

    if-nez v2, :cond_1

    return v1

    .line 4
    :cond_1
    invoke-interface {v0, p0, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    return v1
.end method

.method protected p()V
    .locals 4

    .line 1
    invoke-super {p0}, Lcom/github/mikephil/charting/charts/b;->p()V

    .line 2
    new-instance v0, Lc/a/a/a/c/i;

    sget-object v1, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-direct {v0, v1}, Lc/a/a/a/c/i;-><init>(Lc/a/a/a/c/i$a;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    .line 3
    new-instance v0, Lc/a/a/a/c/i;

    sget-object v1, Lc/a/a/a/c/i$a;->c:Lc/a/a/a/c/i$a;

    invoke-direct {v0, v1}, Lc/a/a/a/c/i;-><init>(Lc/a/a/a/c/i$a;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    .line 4
    new-instance v0, Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-direct {v0, v1}, Lc/a/a/a/l/f;-><init>(Lc/a/a/a/l/i;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    .line 5
    new-instance v0, Lc/a/a/a/l/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-direct {v0, v1}, Lc/a/a/a/l/f;-><init>(Lc/a/a/a/l/i;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    .line 6
    new-instance v0, Lc/a/a/a/k/j;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    invoke-direct {v0, v1, v2, v3}, Lc/a/a/a/k/j;-><init>(Lc/a/a/a/l/i;Lc/a/a/a/c/i;Lc/a/a/a/l/f;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    .line 7
    new-instance v0, Lc/a/a/a/k/j;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->g0:Lc/a/a/a/l/f;

    invoke-direct {v0, v1, v2, v3}, Lc/a/a/a/k/j;-><init>(Lc/a/a/a/l/i;Lc/a/a/a/c/i;Lc/a/a/a/l/f;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    .line 8
    new-instance v0, Lc/a/a/a/k/h;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/a;->f0:Lc/a/a/a/l/f;

    invoke-direct {v0, v1, v2, v3}, Lc/a/a/a/k/h;-><init>(Lc/a/a/a/l/i;Lc/a/a/a/c/h;Lc/a/a/a/l/f;)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    .line 9
    new-instance v0, Lc/a/a/a/f/b;

    invoke-direct {v0, p0}, Lc/a/a/a/f/b;-><init>(Lc/a/a/a/g/a/b;)V

    invoke-virtual {p0, v0}, Lcom/github/mikephil/charting/charts/b;->setHighlighter(Lc/a/a/a/f/b;)V

    .line 10
    new-instance v0, Lc/a/a/a/i/a;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v1}, Lc/a/a/a/l/i;->p()Landroid/graphics/Matrix;

    move-result-object v1

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {v0, p0, v1, v2}, Lc/a/a/a/i/a;-><init>(Lcom/github/mikephil/charting/charts/a;Landroid/graphics/Matrix;F)V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/b;->o:Lc/a/a/a/i/b;

    .line 11
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->Q:Landroid/graphics/Paint;

    .line 12
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 13
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->Q:Landroid/graphics/Paint;

    const/16 v1, 0xf0

    invoke-static {v1, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 14
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/github/mikephil/charting/charts/a;->R:Landroid/graphics/Paint;

    .line 15
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 16
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->R:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 17
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->R:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Lc/a/a/a/l/h;->e(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public setAutoScaleMinMaxEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->I:Z

    return-void
.end method

.method public setBorderColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->R:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setBorderWidth(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->R:Landroid/graphics/Paint;

    invoke-static {p1}, Lc/a/a/a/l/h;->e(F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public setClipValuesToContent(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->U:Z

    return-void
.end method

.method public setDoubleTapToZoomEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->K:Z

    return-void
.end method

.method public setDragEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->M:Z

    .line 2
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->N:Z

    return-void
.end method

.method public setDragOffsetX(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v0, p1}, Lc/a/a/a/l/i;->M(F)V

    return-void
.end method

.method public setDragOffsetY(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->u:Lc/a/a/a/l/i;

    invoke-virtual {v0, p1}, Lc/a/a/a/l/i;->N(F)V

    return-void
.end method

.method public setDragXEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->M:Z

    return-void
.end method

.method public setDragYEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->N:Z

    return-void
.end method

.method public setDrawBorders(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->T:Z

    return-void
.end method

.method public setDrawGridBackground(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->S:Z

    return-void
.end method

.method public setGridBackgroundColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->Q:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setHighlightPerDragEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->L:Z

    return-void
.end method

.method public setKeepPositionOnRotation(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->W:Z

    return-void
.end method

.method public setMaxVisibleValueCount(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/mikephil/charting/charts/a;->H:I

    return-void
.end method

.method public setMinOffset(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/mikephil/charting/charts/a;->V:F

    return-void
.end method

.method public setOnDrawListener(Lc/a/a/a/i/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/github/mikephil/charting/charts/a;->a0:Lc/a/a/a/i/e;

    return-void
.end method

.method public setPinchZoom(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->J:Z

    return-void
.end method

.method public setRendererLeftYAxis(Lc/a/a/a/k/j;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    return-void
.end method

.method public setRendererRightYAxis(Lc/a/a/a/k/j;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    return-void
.end method

.method public setScaleEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->O:Z

    .line 2
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->P:Z

    return-void
.end method

.method public setScaleXEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->O:Z

    return-void
.end method

.method public setScaleYEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/mikephil/charting/charts/a;->P:Z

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

    invoke-virtual {p1, v0}, Lc/a/a/a/l/i;->Q(F)V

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

    invoke-virtual {p1, v0}, Lc/a/a/a/l/i;->O(F)V

    return-void
.end method

.method public setXAxisRenderer(Lc/a/a/a/k/h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    return-void
.end method

.method public u()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    const-string v1, "MPAndroidChart"

    if-nez v0, :cond_1

    .line 2
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/b;->b:Z

    if-eqz v0, :cond_0

    const-string v0, "Preparing... DATA NOT SET."

    .line 3
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    .line 4
    :cond_1
    iget-boolean v0, p0, Lcom/github/mikephil/charting/charts/b;->b:Z

    if-eqz v0, :cond_2

    const-string v0, "Preparing..."

    .line 5
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    :cond_2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->s:Lc/a/a/a/k/d;

    if-eqz v0, :cond_3

    .line 7
    invoke-virtual {v0}, Lc/a/a/a/k/d;->f()V

    .line 8
    :cond_3
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->z()V

    .line 9
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->d0:Lc/a/a/a/k/j;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget v2, v1, Lc/a/a/a/c/a;->H:F

    iget v3, v1, Lc/a/a/a/c/a;->G:F

    invoke-virtual {v1}, Lc/a/a/a/c/i;->V()Z

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lc/a/a/a/k/a;->a(FFZ)V

    .line 10
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->e0:Lc/a/a/a/k/j;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget v2, v1, Lc/a/a/a/c/a;->H:F

    iget v3, v1, Lc/a/a/a/c/a;->G:F

    invoke-virtual {v1}, Lc/a/a/a/c/i;->V()Z

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lc/a/a/a/k/a;->a(FFZ)V

    .line 11
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->h0:Lc/a/a/a/k/h;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget v2, v1, Lc/a/a/a/c/a;->H:F

    iget v1, v1, Lc/a/a/a/c/a;->G:F

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Lc/a/a/a/k/h;->a(FFZ)V

    .line 12
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->m:Lc/a/a/a/c/e;

    if-eqz v0, :cond_4

    .line 13
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->r:Lc/a/a/a/k/f;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    invoke-virtual {v0, v1}, Lc/a/a/a/k/f;->a(Lc/a/a/a/d/h;)V

    .line 14
    :cond_4
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->h()V

    return-void
.end method

.method protected y()V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->getLowestVisibleX()F

    move-result v0

    .line 2
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->getHighestVisibleX()F

    move-result v1

    .line 3
    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v2, Lc/a/a/a/d/d;

    invoke-virtual {v2, v0, v1}, Lc/a/a/a/d/h;->d(FF)V

    .line 4
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/d;

    invoke-virtual {v1}, Lc/a/a/a/d/h;->m()F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v2, Lc/a/a/a/d/d;

    invoke-virtual {v2}, Lc/a/a/a/d/h;->l()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/a;->i(FF)V

    .line 5
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    invoke-virtual {v0}, Lc/a/a/a/c/b;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/d;

    sget-object v2, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {v1, v2}, Lc/a/a/a/d/h;->q(Lc/a/a/a/c/i$a;)F

    move-result v1

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v3, Lc/a/a/a/d/d;

    .line 7
    invoke-virtual {v3, v2}, Lc/a/a/a/d/h;->o(Lc/a/a/a/c/i$a;)F

    move-result v2

    .line 8
    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/i;->i(FF)V

    .line 9
    :cond_0
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    invoke-virtual {v0}, Lc/a/a/a/c/b;->f()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 10
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/d;

    sget-object v2, Lc/a/a/a/c/i$a;->c:Lc/a/a/a/c/i$a;

    invoke-virtual {v1, v2}, Lc/a/a/a/d/h;->q(Lc/a/a/a/c/i$a;)F

    move-result v1

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v3, Lc/a/a/a/d/d;

    .line 11
    invoke-virtual {v3, v2}, Lc/a/a/a/d/h;->o(Lc/a/a/a/c/i$a;)F

    move-result v2

    .line 12
    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/i;->i(FF)V

    .line 13
    :cond_1
    invoke-virtual {p0}, Lcom/github/mikephil/charting/charts/a;->h()V

    return-void
.end method

.method protected z()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/b;->j:Lc/a/a/a/c/h;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/d;

    invoke-virtual {v1}, Lc/a/a/a/d/h;->m()F

    move-result v1

    iget-object v2, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v2, Lc/a/a/a/d/d;

    invoke-virtual {v2}, Lc/a/a/a/d/h;->l()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/a;->i(FF)V

    .line 2
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->b0:Lc/a/a/a/c/i;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/d;

    sget-object v2, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    invoke-virtual {v1, v2}, Lc/a/a/a/d/h;->q(Lc/a/a/a/c/i$a;)F

    move-result v1

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v3, Lc/a/a/a/d/d;

    invoke-virtual {v3, v2}, Lc/a/a/a/d/h;->o(Lc/a/a/a/c/i$a;)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/i;->i(FF)V

    .line 3
    iget-object v0, p0, Lcom/github/mikephil/charting/charts/a;->c0:Lc/a/a/a/c/i;

    iget-object v1, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v1, Lc/a/a/a/d/d;

    sget-object v2, Lc/a/a/a/c/i$a;->c:Lc/a/a/a/c/i$a;

    invoke-virtual {v1, v2}, Lc/a/a/a/d/h;->q(Lc/a/a/a/c/i$a;)F

    move-result v1

    iget-object v3, p0, Lcom/github/mikephil/charting/charts/b;->c:Lc/a/a/a/d/h;

    check-cast v3, Lc/a/a/a/d/d;

    invoke-virtual {v3, v2}, Lc/a/a/a/d/h;->o(Lc/a/a/a/c/i$a;)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/c/i;->i(FF)V

    return-void
.end method

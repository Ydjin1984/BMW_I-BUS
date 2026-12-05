.class public Lc/a/a/a/c/i;
.super Lc/a/a/a/c/a;
.source "YAxis.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/a/a/a/c/i$a;,
        Lc/a/a/a/c/i$b;
    }
.end annotation


# instance fields
.field private J:Z

.field private K:Z

.field protected L:Z

.field protected M:Z

.field private N:Z

.field private O:Z

.field protected P:I

.field protected Q:F

.field protected R:F

.field protected S:F

.field private T:Lc/a/a/a/c/i$b;

.field private U:Lc/a/a/a/c/i$a;

.field protected V:F

.field protected W:F


# direct methods
.method public constructor <init>(Lc/a/a/a/c/i$a;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/a/a/a/c/a;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lc/a/a/a/c/i;->J:Z

    .line 3
    iput-boolean v0, p0, Lc/a/a/a/c/i;->K:Z

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lc/a/a/a/c/i;->L:Z

    .line 5
    iput-boolean v0, p0, Lc/a/a/a/c/i;->M:Z

    .line 6
    iput-boolean v0, p0, Lc/a/a/a/c/i;->N:Z

    .line 7
    iput-boolean v0, p0, Lc/a/a/a/c/i;->O:Z

    const v0, -0x777778

    .line 8
    iput v0, p0, Lc/a/a/a/c/i;->P:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 9
    iput v0, p0, Lc/a/a/a/c/i;->Q:F

    const/high16 v0, 0x41200000    # 10.0f

    .line 10
    iput v0, p0, Lc/a/a/a/c/i;->R:F

    .line 11
    iput v0, p0, Lc/a/a/a/c/i;->S:F

    .line 12
    sget-object v0, Lc/a/a/a/c/i$b;->b:Lc/a/a/a/c/i$b;

    iput-object v0, p0, Lc/a/a/a/c/i;->T:Lc/a/a/a/c/i$b;

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lc/a/a/a/c/i;->V:F

    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    .line 14
    iput v1, p0, Lc/a/a/a/c/i;->W:F

    .line 15
    iput-object p1, p0, Lc/a/a/a/c/i;->U:Lc/a/a/a/c/i$a;

    .line 16
    iput v0, p0, Lc/a/a/a/c/b;->c:F

    return-void
.end method


# virtual methods
.method public I()Lc/a/a/a/c/i$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/c/i;->U:Lc/a/a/a/c/i$a;

    return-object v0
.end method

.method public J()Lc/a/a/a/c/i$b;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/c/i;->T:Lc/a/a/a/c/i$b;

    return-object v0
.end method

.method public K()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/c/i;->W:F

    return v0
.end method

.method public L()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/c/i;->V:F

    return v0
.end method

.method public M(Landroid/graphics/Paint;)F
    .locals 2

    .line 1
    iget v0, p0, Lc/a/a/a/c/b;->e:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2
    invoke-virtual {p0}, Lc/a/a/a/c/a;->u()Ljava/lang/String;

    move-result-object v0

    .line 3
    invoke-static {p1, v0}, Lc/a/a/a/l/h;->a(Landroid/graphics/Paint;Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lc/a/a/a/c/b;->e()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    add-float/2addr p1, v0

    return p1
.end method

.method public N(Landroid/graphics/Paint;)F
    .locals 7

    .line 1
    iget v0, p0, Lc/a/a/a/c/b;->e:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2
    invoke-virtual {p0}, Lc/a/a/a/c/a;->u()Ljava/lang/String;

    move-result-object v0

    .line 3
    invoke-static {p1, v0}, Lc/a/a/a/l/h;->d(Landroid/graphics/Paint;Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lc/a/a/a/c/b;->d()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    add-float/2addr p1, v0

    .line 4
    invoke-virtual {p0}, Lc/a/a/a/c/i;->L()F

    move-result v0

    .line 5
    invoke-virtual {p0}, Lc/a/a/a/c/i;->K()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v3, v0, v2

    if-lez v3, :cond_0

    .line 6
    invoke-static {v0}, Lc/a/a/a/l/h;->e(F)F

    move-result v0

    :cond_0
    cmpl-float v2, v1, v2

    if-lez v2, :cond_1

    const/high16 v2, 0x7f800000    # Float.POSITIVE_INFINITY

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_1

    .line 7
    invoke-static {v1}, Lc/a/a/a/l/h;->e(F)F

    move-result v1

    :cond_1
    float-to-double v2, v1

    const-wide/16 v4, 0x0

    cmpl-double v6, v2, v4

    if-lez v6, :cond_2

    goto :goto_0

    :cond_2
    move v1, p1

    .line 8
    :goto_0
    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method public O()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/c/i;->S:F

    return v0
.end method

.method public P()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/c/i;->R:F

    return v0
.end method

.method public Q()I
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/c/i;->P:I

    return v0
.end method

.method public R()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/c/i;->Q:F

    return v0
.end method

.method public S()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/c/i;->J:Z

    return v0
.end method

.method public T()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/c/i;->K:Z

    return v0
.end method

.method public U()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/c/i;->M:Z

    return v0
.end method

.method public V()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/c/i;->L:Z

    return v0
.end method

.method public W()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Lc/a/a/a/c/b;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc/a/a/a/c/a;->A()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc/a/a/a/c/i;->J()Lc/a/a/a/c/i$b;

    move-result-object v0

    sget-object v1, Lc/a/a/a/c/i$b;->b:Lc/a/a/a/c/i$b;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public i(FF)V
    .locals 4

    sub-float v0, p2, p1

    .line 1
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p2, v0

    sub-float/2addr p1, v0

    :cond_0
    sub-float v0, p2, p1

    .line 2
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 3
    iget-boolean v1, p0, Lc/a/a/a/c/a;->E:Z

    const/high16 v2, 0x42c80000    # 100.0f

    if-eqz v1, :cond_1

    iget p1, p0, Lc/a/a/a/c/a;->H:F

    goto :goto_0

    :cond_1
    div-float v1, v0, v2

    invoke-virtual {p0}, Lc/a/a/a/c/i;->O()F

    move-result v3

    mul-float v1, v1, v3

    sub-float/2addr p1, v1

    :goto_0
    iput p1, p0, Lc/a/a/a/c/a;->H:F

    .line 4
    iget-boolean p1, p0, Lc/a/a/a/c/a;->F:Z

    if-eqz p1, :cond_2

    iget p1, p0, Lc/a/a/a/c/a;->G:F

    goto :goto_1

    :cond_2
    div-float/2addr v0, v2

    invoke-virtual {p0}, Lc/a/a/a/c/i;->P()F

    move-result p1

    mul-float v0, v0, p1

    add-float p1, p2, v0

    :goto_1
    iput p1, p0, Lc/a/a/a/c/a;->G:F

    .line 5
    iget p2, p0, Lc/a/a/a/c/a;->H:F

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iput p1, p0, Lc/a/a/a/c/a;->I:F

    return-void
.end method

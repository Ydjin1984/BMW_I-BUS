.class public Lc/a/a/a/f/a;
.super Lc/a/a/a/f/b;
.source "BarHighlighter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lc/a/a/a/f/b<",
        "Lc/a/a/a/g/a/a;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lc/a/a/a/g/a/a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lc/a/a/a/f/b;-><init>(Lc/a/a/a/g/a/b;)V

    return-void
.end method


# virtual methods
.method public a(FF)Lc/a/a/a/f/c;
    .locals 4

    .line 1
    invoke-super {p0, p1, p2}, Lc/a/a/a/f/b;->a(FF)Lc/a/a/a/f/c;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 2
    :cond_0
    invoke-virtual {p0, p1, p2}, Lc/a/a/a/f/b;->j(FF)Lc/a/a/a/l/c;

    move-result-object p1

    .line 3
    iget-object p2, p0, Lc/a/a/a/f/b;->a:Lc/a/a/a/g/a/b;

    check-cast p2, Lc/a/a/a/g/a/a;

    invoke-interface {p2}, Lc/a/a/a/g/a/a;->getBarData()Lc/a/a/a/d/a;

    move-result-object p2

    .line 4
    invoke-virtual {v0}, Lc/a/a/a/f/c;->c()I

    move-result v1

    invoke-virtual {p2, v1}, Lc/a/a/a/d/h;->e(I)Lc/a/a/a/g/b/d;

    move-result-object p2

    check-cast p2, Lc/a/a/a/g/b/a;

    .line 5
    invoke-interface {p2}, Lc/a/a/a/g/b/a;->l()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 6
    iget-wide v1, p1, Lc/a/a/a/l/c;->e:D

    double-to-float v1, v1

    iget-wide v2, p1, Lc/a/a/a/l/c;->f:D

    double-to-float p1, v2

    invoke-virtual {p0, v0, p2, v1, p1}, Lc/a/a/a/f/a;->l(Lc/a/a/a/f/c;Lc/a/a/a/g/b/a;FF)Lc/a/a/a/f/c;

    move-result-object p1

    return-object p1

    .line 7
    :cond_1
    invoke-static {p1}, Lc/a/a/a/l/c;->c(Lc/a/a/a/l/c;)V

    return-object v0
.end method

.method protected d()Lc/a/a/a/d/d;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/f/b;->a:Lc/a/a/a/g/a/b;

    check-cast v0, Lc/a/a/a/g/a/a;

    invoke-interface {v0}, Lc/a/a/a/g/a/a;->getBarData()Lc/a/a/a/d/a;

    move-result-object v0

    return-object v0
.end method

.method protected e(FFFF)F
    .locals 0

    sub-float/2addr p1, p3

    .line 1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    return p1
.end method

.method protected k([Lc/a/a/a/f/f;F)I
    .locals 2

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    .line 1
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    if-lez v0, :cond_1

    aget-object p1, p1, p2

    .line 3
    throw v1

    .line 4
    :cond_1
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 5
    aget-object p1, p1, p2

    throw v1

    :cond_2
    :goto_0
    return p2
.end method

.method public l(Lc/a/a/a/f/c;Lc/a/a/a/g/b/a;FF)Lc/a/a/a/f/c;
    .locals 2

    .line 1
    invoke-interface {p2, p3, p4}, Lc/a/a/a/g/b/d;->M(FF)Lc/a/a/a/d/j;

    move-result-object p3

    check-cast p3, Lc/a/a/a/d/c;

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return-object v0

    .line 2
    :cond_0
    invoke-virtual {p3}, Lc/a/a/a/d/c;->s()[F

    move-result-object v1

    if-nez v1, :cond_1

    return-object p1

    .line 3
    :cond_1
    invoke-virtual {p3}, Lc/a/a/a/d/c;->r()[Lc/a/a/a/f/f;

    move-result-object p3

    .line 4
    array-length v1, p3

    if-gtz v1, :cond_2

    return-object v0

    .line 5
    :cond_2
    invoke-virtual {p0, p3, p4}, Lc/a/a/a/f/a;->k([Lc/a/a/a/f/f;F)I

    move-result p4

    .line 6
    iget-object v1, p0, Lc/a/a/a/f/b;->a:Lc/a/a/a/g/a/b;

    check-cast v1, Lc/a/a/a/g/a/a;

    invoke-interface {p2}, Lc/a/a/a/g/b/d;->r()Lc/a/a/a/c/i$a;

    move-result-object p2

    invoke-interface {v1, p2}, Lc/a/a/a/g/a/b;->c(Lc/a/a/a/c/i$a;)Lc/a/a/a/l/f;

    invoke-virtual {p1}, Lc/a/a/a/f/c;->g()F

    aget-object p1, p3, p4

    throw v0
.end method

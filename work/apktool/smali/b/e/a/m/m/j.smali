.class Lb/e/a/m/m/j;
.super Lb/e/a/m/m/p;
.source "GuidelineReference.java"


# direct methods
.method public constructor <init>(Lb/e/a/m/e;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lb/e/a/m/m/p;-><init>(Lb/e/a/m/e;)V

    .line 2
    iget-object v0, p1, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    invoke-virtual {v0}, Lb/e/a/m/m/l;->f()V

    .line 3
    iget-object v0, p1, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    invoke-virtual {v0}, Lb/e/a/m/m/n;->f()V

    .line 4
    check-cast p1, Lb/e/a/m/g;

    invoke-virtual {p1}, Lb/e/a/m/g;->j1()I

    move-result p1

    iput p1, p0, Lb/e/a/m/m/p;->f:I

    return-void
.end method

.method private q(Lb/e/a/m/m/f;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->k:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2
    iget-object p1, p1, Lb/e/a/m/m/f;->l:Ljava/util/List;

    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public a(Lb/e/a/m/m/d;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-boolean v0, p1, Lb/e/a/m/m/f;->c:Z

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-boolean v0, p1, Lb/e/a/m/m/f;->j:Z

    if-eqz v0, :cond_1

    return-void

    .line 3
    :cond_1
    iget-object p1, p1, Lb/e/a/m/m/f;->l:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lb/e/a/m/m/f;

    .line 4
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    check-cast v0, Lb/e/a/m/g;

    const/high16 v1, 0x3f000000    # 0.5f

    .line 5
    iget p1, p1, Lb/e/a/m/m/f;->g:I

    int-to-float p1, p1

    invoke-virtual {v0}, Lb/e/a/m/g;->m1()F

    move-result v0

    mul-float p1, p1, v0

    add-float/2addr p1, v1

    float-to-int p1, p1

    .line 6
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-virtual {v0, p1}, Lb/e/a/m/m/f;->d(I)V

    return-void
.end method

.method d()V
    .locals 5

    .line 1
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    check-cast v0, Lb/e/a/m/g;

    .line 2
    invoke-virtual {v0}, Lb/e/a/m/g;->k1()I

    move-result v1

    .line 3
    invoke-virtual {v0}, Lb/e/a/m/g;->l1()I

    move-result v2

    .line 4
    invoke-virtual {v0}, Lb/e/a/m/g;->m1()F

    .line 5
    invoke-virtual {v0}, Lb/e/a/m/g;->j1()I

    move-result v0

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-ne v0, v3, :cond_2

    if-eq v1, v4, :cond_0

    .line 6
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->l:Ljava/util/List;

    iget-object v2, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v2, v2, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v2, v2, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v2, v2, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 7
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v0, v0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->k:Ljava/util/List;

    iget-object v2, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iput v1, v0, Lb/e/a/m/m/f;->f:I

    goto :goto_0

    :cond_0
    if-eq v2, v4, :cond_1

    .line 9
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->l:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v1, v1, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 10
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v0, v0, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->k:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 11
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    neg-int v1, v2

    iput v1, v0, Lb/e/a/m/m/f;->f:I

    goto :goto_0

    .line 12
    :cond_1
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iput-boolean v3, v0, Lb/e/a/m/m/f;->b:Z

    .line 13
    iget-object v0, v0, Lb/e/a/m/m/f;->l:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v1, v1, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 14
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v0, v0, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->k:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15
    :goto_0
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v0, v0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-direct {p0, v0}, Lb/e/a/m/m/j;->q(Lb/e/a/m/m/f;)V

    .line 16
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->f:Lb/e/a/m/m/l;

    iget-object v0, v0, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    invoke-direct {p0, v0}, Lb/e/a/m/m/j;->q(Lb/e/a/m/m/f;)V

    goto/16 :goto_2

    :cond_2
    if-eq v1, v4, :cond_3

    .line 17
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->l:Ljava/util/List;

    iget-object v2, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v2, v2, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v2, v2, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v2, v2, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 18
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v0, v0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->k:Ljava/util/List;

    iget-object v2, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 19
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iput v1, v0, Lb/e/a/m/m/f;->f:I

    goto :goto_1

    :cond_3
    if-eq v2, v4, :cond_4

    .line 20
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->l:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v1, v1, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 21
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v0, v0, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->k:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    neg-int v1, v2

    iput v1, v0, Lb/e/a/m/m/f;->f:I

    goto :goto_1

    .line 23
    :cond_4
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iput-boolean v3, v0, Lb/e/a/m/m/f;->b:Z

    .line 24
    iget-object v0, v0, Lb/e/a/m/m/f;->l:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v1, v1, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v1, v1, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->a0:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v0, v0, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    iget-object v0, v0, Lb/e/a/m/m/f;->k:Ljava/util/List;

    iget-object v1, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    :goto_1
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v0, v0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-direct {p0, v0}, Lb/e/a/m/m/j;->q(Lb/e/a/m/m/f;)V

    .line 27
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v0, v0, Lb/e/a/m/e;->g:Lb/e/a/m/m/n;

    iget-object v0, v0, Lb/e/a/m/m/p;->i:Lb/e/a/m/m/f;

    invoke-direct {p0, v0}, Lb/e/a/m/m/j;->q(Lb/e/a/m/m/f;)V

    :goto_2
    return-void
.end method

.method public e()V
    .locals 2

    .line 1
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    check-cast v0, Lb/e/a/m/g;

    .line 2
    invoke-virtual {v0}, Lb/e/a/m/g;->j1()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 3
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v1, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget v1, v1, Lb/e/a/m/m/f;->g:I

    invoke-virtual {v0, v1}, Lb/e/a/m/e;->d1(I)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lb/e/a/m/m/p;->b:Lb/e/a/m/e;

    iget-object v1, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    iget v1, v1, Lb/e/a/m/m/f;->g:I

    invoke-virtual {v0, v1}, Lb/e/a/m/e;->e1(I)V

    :goto_0
    return-void
.end method

.method f()V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/a/m/m/p;->h:Lb/e/a/m/m/f;

    invoke-virtual {v0}, Lb/e/a/m/m/f;->c()V

    return-void
.end method

.method m()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

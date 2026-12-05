.class public abstract Lc/a/a/a/d/f;
.super Ljava/lang/Object;
.source "BaseDataSet.java"

# interfaces
.implements Lc/a/a/a/g/b/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lc/a/a/a/d/j;",
        ">",
        "Ljava/lang/Object;",
        "Lc/a/a/a/g/b/d<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected b:Lc/a/a/a/j/a;

.field protected c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/a/a/a/j/a;",
            ">;"
        }
    .end annotation
.end field

.field protected d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/lang/String;

.field protected f:Lc/a/a/a/c/i$a;

.field protected g:Z

.field protected transient h:Lc/a/a/a/e/c;

.field protected i:Landroid/graphics/Typeface;

.field private j:Lc/a/a/a/c/e$c;

.field private k:F

.field private l:F

.field private m:Landroid/graphics/DashPathEffect;

.field protected n:Z

.field protected o:Z

.field protected p:Lc/a/a/a/l/d;

.field protected q:F

.field protected r:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    .line 3
    iput-object v0, p0, Lc/a/a/a/d/f;->b:Lc/a/a/a/j/a;

    .line 4
    iput-object v0, p0, Lc/a/a/a/d/f;->c:Ljava/util/List;

    .line 5
    iput-object v0, p0, Lc/a/a/a/d/f;->d:Ljava/util/List;

    const-string v1, "DataSet"

    .line 6
    iput-object v1, p0, Lc/a/a/a/d/f;->e:Ljava/lang/String;

    .line 7
    sget-object v1, Lc/a/a/a/c/i$a;->b:Lc/a/a/a/c/i$a;

    iput-object v1, p0, Lc/a/a/a/d/f;->f:Lc/a/a/a/c/i$a;

    const/4 v1, 0x1

    .line 8
    iput-boolean v1, p0, Lc/a/a/a/d/f;->g:Z

    .line 9
    sget-object v2, Lc/a/a/a/c/e$c;->d:Lc/a/a/a/c/e$c;

    iput-object v2, p0, Lc/a/a/a/d/f;->j:Lc/a/a/a/c/e$c;

    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 10
    iput v2, p0, Lc/a/a/a/d/f;->k:F

    .line 11
    iput v2, p0, Lc/a/a/a/d/f;->l:F

    .line 12
    iput-object v0, p0, Lc/a/a/a/d/f;->m:Landroid/graphics/DashPathEffect;

    .line 13
    iput-boolean v1, p0, Lc/a/a/a/d/f;->n:Z

    .line 14
    iput-boolean v1, p0, Lc/a/a/a/d/f;->o:Z

    .line 15
    new-instance v0, Lc/a/a/a/l/d;

    invoke-direct {v0}, Lc/a/a/a/l/d;-><init>()V

    iput-object v0, p0, Lc/a/a/a/d/f;->p:Lc/a/a/a/l/d;

    const/high16 v0, 0x41880000    # 17.0f

    .line 16
    iput v0, p0, Lc/a/a/a/d/f;->q:F

    .line 17
    iput-boolean v1, p0, Lc/a/a/a/d/f;->r:Z

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/a/a/a/d/f;->d:Ljava/util/List;

    .line 20
    iget-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    const/16 v1, 0x8c

    const/16 v2, 0xea

    const/16 v3, 0xff

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 21
    iget-object v0, p0, Lc/a/a/a/d/f;->d:Ljava/util/List;

    const/high16 v1, -0x1000000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lc/a/a/a/d/f;-><init>()V

    .line 23
    iput-object p1, p0, Lc/a/a/a/d/f;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public A(I)I
    .locals 2

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public B()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/d/f;->g:Z

    return v0
.end method

.method public D()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/d/f;->l:F

    return v0
.end method

.method public G()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    return-object v0
.end method

.method public H(I)Lc/a/a/a/j/a;
    .locals 2

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc/a/a/a/j/a;

    return-object p1
.end method

.method public K()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/d/f;->k:F

    return v0
.end method

.method public L()Landroid/graphics/DashPathEffect;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->m:Landroid/graphics/DashPathEffect;

    return-object v0
.end method

.method public P()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/d/f;->o:Z

    return v0
.end method

.method public Q(I)I
    .locals 2

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public R()V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    .line 3
    :cond_0
    iget-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public S(I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/a/a/a/d/f;->R()V

    .line 2
    iget-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public T(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2
    iget-object v0, p0, Lc/a/a/a/d/f;->d:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a()Lc/a/a/a/c/e$c;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->j:Lc/a/a/a/c/e$c;

    return-object v0
.end method

.method public d()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lc/a/a/a/j/a;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->c:Ljava/util/List;

    return-object v0
.end method

.method public e()Landroid/graphics/Typeface;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->i:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public h()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->h:Lc/a/a/a/e/c;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public i()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->e:Ljava/lang/String;

    return-object v0
.end method

.method public isVisible()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/d/f;->r:Z

    return v0
.end method

.method public m()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/a/a/a/d/f;->n:Z

    return v0
.end method

.method public q()Lc/a/a/a/j/a;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->b:Lc/a/a/a/j/a;

    return-object v0
.end method

.method public r()Lc/a/a/a/c/i$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->f:Lc/a/a/a/c/i$a;

    return-object v0
.end method

.method public s()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/d/f;->q:F

    return v0
.end method

.method public t()Lc/a/a/a/e/c;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/a/a/a/d/f;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Lc/a/a/a/l/h;->j()Lc/a/a/a/e/c;

    move-result-object v0

    return-object v0

    .line 3
    :cond_0
    iget-object v0, p0, Lc/a/a/a/d/f;->h:Lc/a/a/a/e/c;

    return-object v0
.end method

.method public v()Lc/a/a/a/l/d;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->p:Lc/a/a/a/l/d;

    return-object v0
.end method

.method public x(Lc/a/a/a/e/c;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 1
    :cond_0
    iput-object p1, p0, Lc/a/a/a/d/f;->h:Lc/a/a/a/e/c;

    return-void
.end method

.method public y()I
    .locals 2

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/f;->a:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

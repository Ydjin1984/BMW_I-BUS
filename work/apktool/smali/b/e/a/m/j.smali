.class public Lb/e/a/m/j;
.super Ljava/lang/Object;
.source "Optimizer.java"


# static fields
.field static a:[Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    new-array v0, v0, [Z

    .line 1
    sput-object v0, Lb/e/a/m/j;->a:[Z

    return-void
.end method

.method static a(Lb/e/a/m/f;Lb/e/a/d;Lb/e/a/m/e;)V
    .locals 6

    const/4 v0, -0x1

    .line 1
    iput v0, p2, Lb/e/a/m/e;->t:I

    .line 2
    iput v0, p2, Lb/e/a/m/e;->u:I

    .line 3
    iget-object v0, p0, Lb/e/a/m/e;->Z:[Lb/e/a/m/e$b;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    sget-object v2, Lb/e/a/m/e$b;->c:Lb/e/a/m/e$b;

    const/4 v3, 0x2

    if-eq v0, v2, :cond_0

    iget-object v0, p2, Lb/e/a/m/e;->Z:[Lb/e/a/m/e$b;

    aget-object v0, v0, v1

    sget-object v1, Lb/e/a/m/e$b;->e:Lb/e/a/m/e$b;

    if-ne v0, v1, :cond_0

    .line 4
    iget-object v0, p2, Lb/e/a/m/e;->O:Lb/e/a/m/d;

    iget v0, v0, Lb/e/a/m/d;->g:I

    .line 5
    invoke-virtual {p0}, Lb/e/a/m/e;->R()I

    move-result v1

    iget-object v4, p2, Lb/e/a/m/e;->Q:Lb/e/a/m/d;

    iget v4, v4, Lb/e/a/m/d;->g:I

    sub-int/2addr v1, v4

    .line 6
    iget-object v4, p2, Lb/e/a/m/e;->O:Lb/e/a/m/d;

    invoke-virtual {p1, v4}, Lb/e/a/d;->q(Ljava/lang/Object;)Lb/e/a/i;

    move-result-object v5

    iput-object v5, v4, Lb/e/a/m/d;->i:Lb/e/a/i;

    .line 7
    iget-object v4, p2, Lb/e/a/m/e;->Q:Lb/e/a/m/d;

    invoke-virtual {p1, v4}, Lb/e/a/d;->q(Ljava/lang/Object;)Lb/e/a/i;

    move-result-object v5

    iput-object v5, v4, Lb/e/a/m/d;->i:Lb/e/a/i;

    .line 8
    iget-object v4, p2, Lb/e/a/m/e;->O:Lb/e/a/m/d;

    iget-object v4, v4, Lb/e/a/m/d;->i:Lb/e/a/i;

    invoke-virtual {p1, v4, v0}, Lb/e/a/d;->f(Lb/e/a/i;I)V

    .line 9
    iget-object v4, p2, Lb/e/a/m/e;->Q:Lb/e/a/m/d;

    iget-object v4, v4, Lb/e/a/m/d;->i:Lb/e/a/i;

    invoke-virtual {p1, v4, v1}, Lb/e/a/d;->f(Lb/e/a/i;I)V

    .line 10
    iput v3, p2, Lb/e/a/m/e;->t:I

    .line 11
    invoke-virtual {p2, v0, v1}, Lb/e/a/m/e;->F0(II)V

    .line 12
    :cond_0
    iget-object v0, p0, Lb/e/a/m/e;->Z:[Lb/e/a/m/e$b;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    if-eq v0, v2, :cond_3

    iget-object v0, p2, Lb/e/a/m/e;->Z:[Lb/e/a/m/e$b;

    aget-object v0, v0, v1

    sget-object v1, Lb/e/a/m/e$b;->e:Lb/e/a/m/e$b;

    if-ne v0, v1, :cond_3

    .line 13
    iget-object v0, p2, Lb/e/a/m/e;->P:Lb/e/a/m/d;

    iget v0, v0, Lb/e/a/m/d;->g:I

    .line 14
    invoke-virtual {p0}, Lb/e/a/m/e;->v()I

    move-result p0

    iget-object v1, p2, Lb/e/a/m/e;->R:Lb/e/a/m/d;

    iget v1, v1, Lb/e/a/m/d;->g:I

    sub-int/2addr p0, v1

    .line 15
    iget-object v1, p2, Lb/e/a/m/e;->P:Lb/e/a/m/d;

    invoke-virtual {p1, v1}, Lb/e/a/d;->q(Ljava/lang/Object;)Lb/e/a/i;

    move-result-object v2

    iput-object v2, v1, Lb/e/a/m/d;->i:Lb/e/a/i;

    .line 16
    iget-object v1, p2, Lb/e/a/m/e;->R:Lb/e/a/m/d;

    invoke-virtual {p1, v1}, Lb/e/a/d;->q(Ljava/lang/Object;)Lb/e/a/i;

    move-result-object v2

    iput-object v2, v1, Lb/e/a/m/d;->i:Lb/e/a/i;

    .line 17
    iget-object v1, p2, Lb/e/a/m/e;->P:Lb/e/a/m/d;

    iget-object v1, v1, Lb/e/a/m/d;->i:Lb/e/a/i;

    invoke-virtual {p1, v1, v0}, Lb/e/a/d;->f(Lb/e/a/i;I)V

    .line 18
    iget-object v1, p2, Lb/e/a/m/e;->R:Lb/e/a/m/d;

    iget-object v1, v1, Lb/e/a/m/d;->i:Lb/e/a/i;

    invoke-virtual {p1, v1, p0}, Lb/e/a/d;->f(Lb/e/a/i;I)V

    .line 19
    iget v1, p2, Lb/e/a/m/e;->l0:I

    if-gtz v1, :cond_1

    invoke-virtual {p2}, Lb/e/a/m/e;->Q()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_2

    .line 20
    :cond_1
    iget-object v1, p2, Lb/e/a/m/e;->S:Lb/e/a/m/d;

    invoke-virtual {p1, v1}, Lb/e/a/d;->q(Ljava/lang/Object;)Lb/e/a/i;

    move-result-object v2

    iput-object v2, v1, Lb/e/a/m/d;->i:Lb/e/a/i;

    .line 21
    iget-object v1, p2, Lb/e/a/m/e;->S:Lb/e/a/m/d;

    iget-object v1, v1, Lb/e/a/m/d;->i:Lb/e/a/i;

    iget v2, p2, Lb/e/a/m/e;->l0:I

    add-int/2addr v2, v0

    invoke-virtual {p1, v1, v2}, Lb/e/a/d;->f(Lb/e/a/i;I)V

    .line 22
    :cond_2
    iput v3, p2, Lb/e/a/m/e;->u:I

    .line 23
    invoke-virtual {p2, v0, p0}, Lb/e/a/m/e;->W0(II)V

    :cond_3
    return-void
.end method

.method public static final b(II)Z
    .locals 0

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

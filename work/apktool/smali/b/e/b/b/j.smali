.class public Lb/e/b/b/j;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "MotionLayout.java"

# interfaces
.implements Lb/g/l/s;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb/e/b/b/j$e;,
        Lb/e/b/b/j$c;,
        Lb/e/b/b/j$d;,
        Lb/e/b/b/j$f;
    }
.end annotation


# static fields
.field public static z:Z


# instance fields
.field A:Lb/e/b/b/l;

.field private A0:Lb/e/b/b/j$d;

.field B:Landroid/view/animation/Interpolator;

.field private B0:Ljava/lang/Runnable;

.field C:Landroid/view/animation/Interpolator;

.field private C0:[I

.field D:F

.field D0:I

.field private E:I

.field private E0:I

.field F:I

.field private F0:Z

.field private G:I

.field G0:Lb/e/b/b/j$f;

.field private H:I

.field private H0:Z

.field private I:I

.field I0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private J:Z

.field K:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/view/View;",
            "Lb/e/b/b/g;",
            ">;"
        }
    .end annotation
.end field

.field private L:J

.field private M:F

.field N:F

.field O:F

.field private P:J

.field Q:F

.field private R:Z

.field S:Z

.field private T:Lb/e/b/b/j$e;

.field U:I

.field V:Lb/e/b/b/j$c;

.field private W:Z

.field private a0:Lb/e/b/a/a;

.field private b0:Lb/e/b/b/b;

.field c0:I

.field d0:I

.field e0:I

.field f0:I

.field g0:Z

.field h0:F

.field i0:F

.field j0:J

.field k0:F

.field private l0:Z

.field private m0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb/e/b/b/h;",
            ">;"
        }
    .end annotation
.end field

.field private n0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb/e/b/b/h;",
            ">;"
        }
    .end annotation
.end field

.field private o0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb/e/b/b/h;",
            ">;"
        }
    .end annotation
.end field

.field private p0:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lb/e/b/b/j$e;",
            ">;"
        }
    .end annotation
.end field

.field private q0:I

.field private r0:J

.field private s0:F

.field private t0:I

.field private u0:F

.field v0:Z

.field protected w0:Z

.field x0:F

.field private y0:Lb/e/a/k/a/c;

.field private z0:Z


# direct methods
.method static synthetic B(Lb/e/b/b/j;)Lb/e/b/b/j$d;
    .locals 0

    .line 1
    iget-object p0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    return-object p0
.end method

.method static synthetic C(Lb/e/b/b/j;)I
    .locals 0

    .line 1
    iget p0, p0, Lb/e/b/b/j;->G:I

    return p0
.end method

.method static synthetic D(Lb/e/b/b/j;)I
    .locals 0

    .line 1
    iget p0, p0, Lb/e/b/b/j;->E:I

    return p0
.end method

.method private G()V
    .locals 6

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->T:Lb/e/b/b/j$e;

    if-nez v0, :cond_0

    iget-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 2
    :cond_0
    iget v0, p0, Lb/e/b/b/j;->u0:F

    iget v1, p0, Lb/e/b/b/j;->N:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_6

    .line 3
    iget v0, p0, Lb/e/b/b/j;->t0:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_3

    .line 4
    iget-object v0, p0, Lb/e/b/b/j;->T:Lb/e/b/b/j$e;

    if-eqz v0, :cond_1

    .line 5
    iget v3, p0, Lb/e/b/b/j;->E:I

    iget v4, p0, Lb/e/b/b/j;->G:I

    invoke-interface {v0, p0, v3, v4}, Lb/e/b/b/j$e;->a(Lb/e/b/b/j;II)V

    .line 6
    :cond_1
    iget-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_2

    .line 7
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb/e/b/b/j$e;

    .line 8
    iget v4, p0, Lb/e/b/b/j;->E:I

    iget v5, p0, Lb/e/b/b/j;->G:I

    invoke-interface {v3, p0, v4, v5}, Lb/e/b/b/j$e;->a(Lb/e/b/b/j;II)V

    goto :goto_0

    .line 9
    :cond_2
    iput-boolean v1, p0, Lb/e/b/b/j;->v0:Z

    .line 10
    :cond_3
    iput v2, p0, Lb/e/b/b/j;->t0:I

    .line 11
    iget v0, p0, Lb/e/b/b/j;->N:F

    iput v0, p0, Lb/e/b/b/j;->u0:F

    .line 12
    iget-object v2, p0, Lb/e/b/b/j;->T:Lb/e/b/b/j$e;

    if-eqz v2, :cond_4

    .line 13
    iget v3, p0, Lb/e/b/b/j;->E:I

    iget v4, p0, Lb/e/b/b/j;->G:I

    invoke-interface {v2, p0, v3, v4, v0}, Lb/e/b/b/j$e;->b(Lb/e/b/b/j;IIF)V

    .line 14
    :cond_4
    iget-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_5

    .line 15
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb/e/b/b/j$e;

    .line 16
    iget v3, p0, Lb/e/b/b/j;->E:I

    iget v4, p0, Lb/e/b/b/j;->G:I

    iget v5, p0, Lb/e/b/b/j;->N:F

    invoke-interface {v2, p0, v3, v4, v5}, Lb/e/b/b/j$e;->b(Lb/e/b/b/j;IIF)V

    goto :goto_1

    .line 17
    :cond_5
    iput-boolean v1, p0, Lb/e/b/b/j;->v0:Z

    :cond_6
    return-void
.end method

.method private K()V
    .locals 5

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->T:Lb/e/b/b/j$e;

    if-nez v0, :cond_1

    iget-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lb/e/b/b/j;->v0:Z

    .line 3
    iget-object v0, p0, Lb/e/b/b/j;->I0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 4
    iget-object v2, p0, Lb/e/b/b/j;->T:Lb/e/b/b/j$e;

    if-eqz v2, :cond_3

    .line 5
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, p0, v3}, Lb/e/b/b/j$e;->c(Lb/e/b/b/j;I)V

    .line 6
    :cond_3
    iget-object v2, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v2, :cond_2

    .line 7
    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lb/e/b/b/j$e;

    .line 8
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v3, p0, v4}, Lb/e/b/b/j$e;->c(Lb/e/b/b/j;I)V

    goto :goto_0

    .line 9
    :cond_4
    iget-object v0, p0, Lb/e/b/b/j;->I0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method


# virtual methods
.method E(F)V
    .locals 2

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget v0, p0, Lb/e/b/b/j;->O:F

    iget v1, p0, Lb/e/b/b/j;->N:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lb/e/b/b/j;->R:Z

    if-eqz v0, :cond_1

    .line 3
    iput v1, p0, Lb/e/b/b/j;->O:F

    .line 4
    :cond_1
    iget v0, p0, Lb/e/b/b/j;->O:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lb/e/b/b/j;->W:Z

    .line 6
    iput p1, p0, Lb/e/b/b/j;->Q:F

    const/4 p1, 0x0

    .line 7
    throw p1
.end method

.method F(Z)V
    .locals 22

    move-object/from16 v0, p0

    .line 1
    iget-wide v1, v0, Lb/e/b/b/j;->P:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 2
    invoke-virtual/range {p0 .. p0}, Lb/e/b/b/j;->getNanoTime()J

    move-result-wide v1

    iput-wide v1, v0, Lb/e/b/b/j;->P:J

    .line 3
    :cond_0
    iget v1, v0, Lb/e/b/b/j;->O:F

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    cmpl-float v5, v1, v4

    if-lez v5, :cond_1

    cmpg-float v5, v1, v3

    if-gez v5, :cond_1

    .line 4
    iput v2, v0, Lb/e/b/b/j;->F:I

    .line 5
    :cond_1
    iget-boolean v5, v0, Lb/e/b/b/j;->l0:Z

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v5, :cond_2

    iget-boolean v5, v0, Lb/e/b/b/j;->S:Z

    if-eqz v5, :cond_28

    if-nez p1, :cond_2

    iget v5, v0, Lb/e/b/b/j;->Q:F

    cmpl-float v5, v5, v1

    if-eqz v5, :cond_28

    .line 6
    :cond_2
    iget v5, v0, Lb/e/b/b/j;->Q:F

    sub-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->signum(F)F

    move-result v1

    .line 7
    invoke-virtual/range {p0 .. p0}, Lb/e/b/b/j;->getNanoTime()J

    move-result-wide v8

    .line 8
    iget-object v5, v0, Lb/e/b/b/j;->B:Landroid/view/animation/Interpolator;

    instance-of v10, v5, Lb/e/b/b/i;

    const v11, 0x3089705f    # 1.0E-9f

    if-nez v10, :cond_3

    .line 9
    iget-wide v12, v0, Lb/e/b/b/j;->P:J

    sub-long v12, v8, v12

    long-to-float v10, v12

    mul-float v10, v10, v1

    mul-float v10, v10, v11

    iget v12, v0, Lb/e/b/b/j;->M:F

    div-float/2addr v10, v12

    goto :goto_0

    :cond_3
    const/4 v10, 0x0

    .line 10
    :goto_0
    iget v12, v0, Lb/e/b/b/j;->O:F

    add-float/2addr v12, v10

    .line 11
    iget-boolean v13, v0, Lb/e/b/b/j;->R:Z

    if-eqz v13, :cond_4

    .line 12
    iget v12, v0, Lb/e/b/b/j;->Q:F

    :cond_4
    cmpl-float v13, v1, v4

    if-lez v13, :cond_5

    .line 13
    iget v13, v0, Lb/e/b/b/j;->Q:F

    cmpl-float v13, v12, v13

    if-gez v13, :cond_6

    :cond_5
    cmpg-float v13, v1, v4

    if-gtz v13, :cond_7

    iget v13, v0, Lb/e/b/b/j;->Q:F

    cmpg-float v13, v12, v13

    if-gtz v13, :cond_7

    .line 14
    :cond_6
    iget v12, v0, Lb/e/b/b/j;->Q:F

    .line 15
    iput-boolean v7, v0, Lb/e/b/b/j;->S:Z

    const/4 v13, 0x1

    goto :goto_1

    :cond_7
    const/4 v13, 0x0

    .line 16
    :goto_1
    iput v12, v0, Lb/e/b/b/j;->O:F

    .line 17
    iput v12, v0, Lb/e/b/b/j;->N:F

    .line 18
    iput-wide v8, v0, Lb/e/b/b/j;->P:J

    const v14, 0x3727c5ac    # 1.0E-5f

    const/4 v15, 0x0

    if-eqz v5, :cond_d

    if-nez v13, :cond_d

    .line 19
    iget-boolean v13, v0, Lb/e/b/b/j;->W:Z

    if-eqz v13, :cond_a

    .line 20
    iget-wide v12, v0, Lb/e/b/b/j;->L:J

    sub-long v12, v8, v12

    long-to-float v10, v12

    mul-float v10, v10, v11

    .line 21
    invoke-interface {v5, v10}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v5

    .line 22
    iget-object v10, v0, Lb/e/b/b/j;->B:Landroid/view/animation/Interpolator;

    iget-object v11, v0, Lb/e/b/b/j;->a0:Lb/e/b/a/a;

    if-eq v10, v11, :cond_9

    .line 23
    iput v5, v0, Lb/e/b/b/j;->O:F

    .line 24
    iput-wide v8, v0, Lb/e/b/b/j;->P:J

    .line 25
    instance-of v8, v10, Lb/e/b/b/i;

    if-eqz v8, :cond_c

    .line 26
    check-cast v10, Lb/e/b/b/i;

    invoke-virtual {v10}, Lb/e/b/b/i;->a()F

    move-result v8

    .line 27
    iput v8, v0, Lb/e/b/b/j;->D:F

    .line 28
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v9

    iget v10, v0, Lb/e/b/b/j;->M:F

    mul-float v9, v9, v10

    cmpg-float v9, v9, v14

    cmpl-float v9, v8, v4

    if-lez v9, :cond_8

    cmpl-float v9, v5, v3

    if-ltz v9, :cond_8

    .line 29
    iput v3, v0, Lb/e/b/b/j;->O:F

    .line 30
    iput-boolean v7, v0, Lb/e/b/b/j;->S:Z

    const/high16 v5, 0x3f800000    # 1.0f

    :cond_8
    cmpg-float v8, v8, v4

    if-gez v8, :cond_c

    cmpg-float v8, v5, v4

    if-gtz v8, :cond_c

    .line 31
    iput v4, v0, Lb/e/b/b/j;->O:F

    .line 32
    iput-boolean v7, v0, Lb/e/b/b/j;->S:Z

    const/4 v12, 0x0

    goto :goto_3

    .line 33
    :cond_9
    throw v15

    .line 34
    :cond_a
    invoke-interface {v5, v12}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v5

    .line 35
    iget-object v8, v0, Lb/e/b/b/j;->B:Landroid/view/animation/Interpolator;

    instance-of v9, v8, Lb/e/b/b/i;

    if-eqz v9, :cond_b

    .line 36
    check-cast v8, Lb/e/b/b/i;

    invoke-virtual {v8}, Lb/e/b/b/i;->a()F

    move-result v8

    iput v8, v0, Lb/e/b/b/j;->D:F

    goto :goto_2

    :cond_b
    add-float/2addr v12, v10

    .line 37
    invoke-interface {v8, v12}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v8

    sub-float/2addr v8, v5

    mul-float v8, v8, v1

    div-float/2addr v8, v10

    .line 38
    iput v8, v0, Lb/e/b/b/j;->D:F

    :cond_c
    :goto_2
    move v12, v5

    goto :goto_3

    .line 39
    :cond_d
    iput v10, v0, Lb/e/b/b/j;->D:F

    .line 40
    :goto_3
    iget v5, v0, Lb/e/b/b/j;->D:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v14

    if-lez v5, :cond_e

    .line 41
    sget-object v5, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    invoke-virtual {v0, v5}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    :cond_e
    cmpl-float v5, v1, v4

    if-lez v5, :cond_f

    .line 42
    iget v5, v0, Lb/e/b/b/j;->Q:F

    cmpl-float v5, v12, v5

    if-gez v5, :cond_10

    :cond_f
    cmpg-float v5, v1, v4

    if-gtz v5, :cond_11

    iget v5, v0, Lb/e/b/b/j;->Q:F

    cmpg-float v5, v12, v5

    if-gtz v5, :cond_11

    .line 43
    :cond_10
    iget v12, v0, Lb/e/b/b/j;->Q:F

    .line 44
    iput-boolean v7, v0, Lb/e/b/b/j;->S:Z

    :cond_11
    cmpl-float v5, v12, v3

    if-gez v5, :cond_12

    cmpg-float v5, v12, v4

    if-gtz v5, :cond_13

    .line 45
    :cond_12
    iput-boolean v7, v0, Lb/e/b/b/j;->S:Z

    .line 46
    sget-object v5, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    invoke-virtual {v0, v5}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    .line 47
    :cond_13
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    .line 48
    iput-boolean v7, v0, Lb/e/b/b/j;->l0:Z

    .line 49
    invoke-virtual/range {p0 .. p0}, Lb/e/b/b/j;->getNanoTime()J

    move-result-wide v8

    .line 50
    iput v12, v0, Lb/e/b/b/j;->x0:F

    .line 51
    iget-object v10, v0, Lb/e/b/b/j;->C:Landroid/view/animation/Interpolator;

    if-nez v10, :cond_14

    move v10, v12

    goto :goto_4

    :cond_14
    invoke-interface {v10, v12}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v10

    .line 52
    :goto_4
    iget-object v11, v0, Lb/e/b/b/j;->C:Landroid/view/animation/Interpolator;

    if-eqz v11, :cond_15

    .line 53
    iget v13, v0, Lb/e/b/b/j;->M:F

    div-float v13, v1, v13

    add-float/2addr v13, v12

    invoke-interface {v11, v13}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v11

    iput v11, v0, Lb/e/b/b/j;->D:F

    .line 54
    iget-object v13, v0, Lb/e/b/b/j;->C:Landroid/view/animation/Interpolator;

    invoke-interface {v13, v12}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v13

    sub-float/2addr v11, v13

    iput v11, v0, Lb/e/b/b/j;->D:F

    :cond_15
    const/4 v11, 0x0

    :goto_5
    if-ge v11, v5, :cond_17

    .line 55
    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    .line 56
    iget-object v14, v0, Lb/e/b/b/j;->K:Ljava/util/HashMap;

    invoke-virtual {v14, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v16, v14

    check-cast v16, Lb/e/b/b/g;

    if-eqz v16, :cond_16

    .line 57
    iget-boolean v14, v0, Lb/e/b/b/j;->l0:Z

    iget-object v7, v0, Lb/e/b/b/j;->y0:Lb/e/a/k/a/c;

    move-object/from16 v17, v13

    move/from16 v18, v10

    move-wide/from16 v19, v8

    move-object/from16 v21, v7

    invoke-virtual/range {v16 .. v21}, Lb/e/b/b/g;->c(Landroid/view/View;FJLb/e/a/k/a/c;)Z

    move-result v7

    or-int/2addr v7, v14

    iput-boolean v7, v0, Lb/e/b/b/j;->l0:Z

    :cond_16
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x0

    goto :goto_5

    :cond_17
    cmpl-float v5, v1, v4

    if-lez v5, :cond_18

    .line 58
    iget v5, v0, Lb/e/b/b/j;->Q:F

    cmpl-float v5, v12, v5

    if-gez v5, :cond_19

    :cond_18
    cmpg-float v5, v1, v4

    if-gtz v5, :cond_1a

    iget v5, v0, Lb/e/b/b/j;->Q:F

    cmpg-float v5, v12, v5

    if-gtz v5, :cond_1a

    :cond_19
    const/4 v5, 0x1

    goto :goto_6

    :cond_1a
    const/4 v5, 0x0

    .line 59
    :goto_6
    iget-boolean v7, v0, Lb/e/b/b/j;->l0:Z

    if-nez v7, :cond_1b

    iget-boolean v7, v0, Lb/e/b/b/j;->S:Z

    if-nez v7, :cond_1b

    if-eqz v5, :cond_1b

    .line 60
    sget-object v7, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    invoke-virtual {v0, v7}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    .line 61
    :cond_1b
    iget-boolean v7, v0, Lb/e/b/b/j;->w0:Z

    if-eqz v7, :cond_1c

    .line 62
    invoke-virtual/range {p0 .. p0}, Lb/e/b/b/j;->requestLayout()V

    .line 63
    :cond_1c
    iget-boolean v7, v0, Lb/e/b/b/j;->l0:Z

    xor-int/2addr v5, v6

    or-int/2addr v5, v7

    iput-boolean v5, v0, Lb/e/b/b/j;->l0:Z

    cmpg-float v7, v12, v4

    if-gtz v7, :cond_1e

    .line 64
    iget v7, v0, Lb/e/b/b/j;->E:I

    if-eq v7, v2, :cond_1e

    .line 65
    iget v2, v0, Lb/e/b/b/j;->F:I

    if-ne v2, v7, :cond_1d

    goto :goto_7

    .line 66
    :cond_1d
    iput v7, v0, Lb/e/b/b/j;->F:I

    .line 67
    throw v15

    :cond_1e
    :goto_7
    float-to-double v7, v12

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v7, v9

    if-ltz v2, :cond_20

    .line 68
    iget v2, v0, Lb/e/b/b/j;->F:I

    iget v7, v0, Lb/e/b/b/j;->G:I

    if-ne v2, v7, :cond_1f

    goto :goto_8

    .line 69
    :cond_1f
    iput v7, v0, Lb/e/b/b/j;->F:I

    .line 70
    throw v15

    :cond_20
    :goto_8
    if-nez v5, :cond_24

    .line 71
    iget-boolean v2, v0, Lb/e/b/b/j;->S:Z

    if-eqz v2, :cond_21

    goto :goto_9

    :cond_21
    cmpl-float v2, v1, v4

    if-lez v2, :cond_22

    cmpl-float v2, v12, v3

    if-eqz v2, :cond_23

    :cond_22
    cmpg-float v2, v1, v4

    if-gez v2, :cond_25

    cmpl-float v2, v12, v4

    if-nez v2, :cond_25

    .line 72
    :cond_23
    sget-object v2, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    invoke-virtual {v0, v2}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    goto :goto_a

    .line 73
    :cond_24
    :goto_9
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->invalidate()V

    .line 74
    :cond_25
    :goto_a
    iget-boolean v2, v0, Lb/e/b/b/j;->l0:Z

    if-nez v2, :cond_28

    iget-boolean v2, v0, Lb/e/b/b/j;->S:Z

    if-nez v2, :cond_28

    cmpl-float v2, v1, v4

    if-lez v2, :cond_26

    cmpl-float v2, v12, v3

    if-eqz v2, :cond_27

    :cond_26
    cmpg-float v1, v1, v4

    if-gez v1, :cond_28

    cmpl-float v1, v12, v4

    if-nez v1, :cond_28

    .line 75
    :cond_27
    invoke-virtual/range {p0 .. p0}, Lb/e/b/b/j;->J()V

    .line 76
    :cond_28
    iget v1, v0, Lb/e/b/b/j;->O:F

    cmpl-float v2, v1, v3

    if-ltz v2, :cond_2a

    .line 77
    iget v1, v0, Lb/e/b/b/j;->F:I

    iget v2, v0, Lb/e/b/b/j;->G:I

    if-eq v1, v2, :cond_29

    goto :goto_b

    :cond_29
    const/4 v6, 0x0

    .line 78
    :goto_b
    iput v2, v0, Lb/e/b/b/j;->F:I

    :goto_c
    move v7, v6

    goto :goto_e

    :cond_2a
    cmpg-float v1, v1, v4

    if-gtz v1, :cond_2c

    .line 79
    iget v1, v0, Lb/e/b/b/j;->F:I

    iget v2, v0, Lb/e/b/b/j;->E:I

    if-eq v1, v2, :cond_2b

    goto :goto_d

    :cond_2b
    const/4 v6, 0x0

    .line 80
    :goto_d
    iput v2, v0, Lb/e/b/b/j;->F:I

    goto :goto_c

    :cond_2c
    const/4 v7, 0x0

    .line 81
    :goto_e
    iget-boolean v1, v0, Lb/e/b/b/j;->H0:Z

    or-int/2addr v1, v7

    iput-boolean v1, v0, Lb/e/b/b/j;->H0:Z

    if-eqz v7, :cond_2d

    .line 82
    iget-boolean v1, v0, Lb/e/b/b/j;->z0:Z

    if-nez v1, :cond_2d

    .line 83
    invoke-virtual/range {p0 .. p0}, Lb/e/b/b/j;->requestLayout()V

    .line 84
    :cond_2d
    iget v1, v0, Lb/e/b/b/j;->O:F

    iput v1, v0, Lb/e/b/b/j;->N:F

    return-void
.end method

.method protected H()V
    .locals 4

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->T:Lb/e/b/b/j$e;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2
    :cond_0
    iget v0, p0, Lb/e/b/b/j;->t0:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_2

    .line 3
    iget v0, p0, Lb/e/b/b/j;->F:I

    iput v0, p0, Lb/e/b/b/j;->t0:I

    .line 4
    iget-object v0, p0, Lb/e/b/b/j;->I0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 5
    iget-object v0, p0, Lb/e/b/b/j;->I0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 6
    :goto_0
    iget v3, p0, Lb/e/b/b/j;->F:I

    if-eq v0, v3, :cond_2

    if-eq v3, v2, :cond_2

    .line 7
    iget-object v0, p0, Lb/e/b/b/j;->I0:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    :cond_2
    invoke-direct {p0}, Lb/e/b/b/j;->K()V

    .line 9
    iget-object v0, p0, Lb/e/b/b/j;->B0:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 10
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 11
    :cond_3
    iget-object v0, p0, Lb/e/b/b/j;->C0:[I

    if-eqz v0, :cond_4

    iget v2, p0, Lb/e/b/b/j;->D0:I

    if-lez v2, :cond_4

    const/4 v2, 0x0

    .line 12
    aget v0, v0, v2

    invoke-virtual {p0, v0}, Lb/e/b/b/j;->Q(I)V

    .line 13
    iget-object v0, p0, Lb/e/b/b/j;->C0:[I

    array-length v3, v0

    sub-int/2addr v3, v1

    invoke-static {v0, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 14
    iget v0, p0, Lb/e/b/b/j;->D0:I

    sub-int/2addr v0, v1

    iput v0, p0, Lb/e/b/b/j;->D0:I

    :cond_4
    return-void
.end method

.method public I(I)Lb/e/b/b/l$a;
    .locals 0

    const/4 p1, 0x0

    .line 1
    throw p1
.end method

.method J()V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2
    throw v0
.end method

.method public L()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    throw v0
.end method

.method public M(FF)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lb/e/b/b/j;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lb/e/b/b/j$d;

    invoke-direct {v0, p0}, Lb/e/b/b/j$d;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    .line 4
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0, p1}, Lb/e/b/b/j$d;->e(F)V

    .line 5
    iget-object p1, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {p1, p2}, Lb/e/b/b/j$d;->h(F)V

    return-void

    .line 6
    :cond_1
    invoke-virtual {p0, p1}, Lb/e/b/b/j;->setProgress(F)V

    .line 7
    sget-object v0, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    invoke-virtual {p0, v0}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    .line 8
    iput p2, p0, Lb/e/b/b/j;->D:F

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    cmpl-float v2, p2, v1

    if-eqz v2, :cond_3

    cmpl-float p1, p2, v1

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 9
    :goto_0
    invoke-virtual {p0, v0}, Lb/e/b/b/j;->E(F)V

    goto :goto_2

    :cond_3
    cmpl-float p2, p1, v1

    if-eqz p2, :cond_5

    cmpl-float p2, p1, v0

    if-eqz p2, :cond_5

    const/high16 p2, 0x3f000000    # 0.5f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    .line 10
    :goto_1
    invoke-virtual {p0, v0}, Lb/e/b/b/j;->E(F)V

    :cond_5
    :goto_2
    return-void
.end method

.method public N(III)V
    .locals 1

    .line 1
    sget-object v0, Lb/e/b/b/j$f;->c:Lb/e/b/b/j$f;

    invoke-virtual {p0, v0}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    .line 2
    iput p1, p0, Lb/e/b/b/j;->F:I

    const/4 v0, -0x1

    .line 3
    iput v0, p0, Lb/e/b/b/j;->E:I

    .line 4
    iput v0, p0, Lb/e/b/b/j;->G:I

    .line 5
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Landroidx/constraintlayout/widget/c;

    if-eqz v0, :cond_0

    int-to-float p2, p2

    int-to-float p3, p3

    .line 6
    invoke-virtual {v0, p1, p2, p3}, Landroidx/constraintlayout/widget/c;->d(IFF)V

    goto :goto_0

    .line 7
    :cond_0
    iget-object p1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 p1, 0x0

    .line 8
    throw p1
.end method

.method public O(II)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lb/e/b/b/j;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lb/e/b/b/j$d;

    invoke-direct {v0, p0}, Lb/e/b/b/j$d;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    .line 4
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0, p1}, Lb/e/b/b/j$d;->f(I)V

    .line 5
    iget-object p1, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {p1, p2}, Lb/e/b/b/j$d;->d(I)V

    return-void

    .line 6
    :cond_1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_2

    return-void

    .line 7
    :cond_2
    iput p1, p0, Lb/e/b/b/j;->E:I

    .line 8
    iput p2, p0, Lb/e/b/b/j;->G:I

    const/4 p1, 0x0

    .line 9
    throw p1
.end method

.method public P()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1
    invoke-virtual {p0, v0}, Lb/e/b/b/j;->E(F)V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lb/e/b/b/j;->B0:Ljava/lang/Runnable;

    return-void
.end method

.method public Q(I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lb/e/b/b/j;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lb/e/b/b/j$d;

    invoke-direct {v0, p0}, Lb/e/b/b/j$d;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    .line 4
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0, p1}, Lb/e/b/b/j$d;->d(I)V

    return-void

    :cond_1
    const/4 v0, -0x1

    .line 5
    invoke-virtual {p0, p1, v0, v0}, Lb/e/b/b/j;->R(III)V

    return-void
.end method

.method public R(III)V
    .locals 1

    const/4 v0, -0x1

    .line 1
    invoke-virtual {p0, p1, p2, p3, v0}, Lb/e/b/b/j;->S(IIII)V

    return-void
.end method

.method public S(IIII)V
    .locals 4

    .line 1
    iget-object p2, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    const/4 p3, 0x0

    if-nez p2, :cond_8

    .line 2
    iget p2, p0, Lb/e/b/b/j;->F:I

    if-ne p2, p1, :cond_0

    return-void

    .line 3
    :cond_0
    iget v0, p0, Lb/e/b/b/j;->E:I

    const/high16 v1, 0x447a0000    # 1000.0f

    const/4 v2, 0x0

    if-ne v0, p1, :cond_2

    .line 4
    invoke-virtual {p0, v2}, Lb/e/b/b/j;->E(F)V

    if-lez p4, :cond_1

    int-to-float p1, p4

    div-float/2addr p1, v1

    .line 5
    iput p1, p0, Lb/e/b/b/j;->M:F

    :cond_1
    return-void

    .line 6
    :cond_2
    iget v0, p0, Lb/e/b/b/j;->G:I

    const/high16 v3, 0x3f800000    # 1.0f

    if-ne v0, p1, :cond_4

    .line 7
    invoke-virtual {p0, v3}, Lb/e/b/b/j;->E(F)V

    if-lez p4, :cond_3

    int-to-float p1, p4

    div-float/2addr p1, v1

    .line 8
    iput p1, p0, Lb/e/b/b/j;->M:F

    :cond_3
    return-void

    .line 9
    :cond_4
    iput p1, p0, Lb/e/b/b/j;->G:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_6

    .line 10
    invoke-virtual {p0, p2, p1}, Lb/e/b/b/j;->O(II)V

    .line 11
    invoke-virtual {p0, v3}, Lb/e/b/b/j;->E(F)V

    .line 12
    iput v2, p0, Lb/e/b/b/j;->O:F

    .line 13
    invoke-virtual {p0}, Lb/e/b/b/j;->P()V

    if-lez p4, :cond_5

    int-to-float p1, p4

    div-float/2addr p1, v1

    .line 14
    iput p1, p0, Lb/e/b/b/j;->M:F

    :cond_5
    return-void

    :cond_6
    const/4 p1, 0x0

    .line 15
    iput-boolean p1, p0, Lb/e/b/b/j;->W:Z

    .line 16
    iput v3, p0, Lb/e/b/b/j;->Q:F

    .line 17
    iput v2, p0, Lb/e/b/b/j;->N:F

    .line 18
    iput v2, p0, Lb/e/b/b/j;->O:F

    .line 19
    invoke-virtual {p0}, Lb/e/b/b/j;->getNanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lb/e/b/b/j;->P:J

    .line 20
    invoke-virtual {p0}, Lb/e/b/b/j;->getNanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lb/e/b/b/j;->L:J

    .line 21
    iput-boolean p1, p0, Lb/e/b/b/j;->R:Z

    .line 22
    iput-object p3, p0, Lb/e/b/b/j;->B:Landroid/view/animation/Interpolator;

    if-ne p4, v0, :cond_7

    .line 23
    throw p3

    .line 24
    :cond_7
    iput v0, p0, Lb/e/b/b/j;->E:I

    .line 25
    throw p3

    .line 26
    :cond_8
    throw p3
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->o0:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb/e/b/b/h;

    .line 3
    invoke-virtual {v1, p1}, Lb/e/b/b/h;->x(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, v0}, Lb/e/b/b/j;->F(Z)V

    .line 5
    iget-object v1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    const/4 v2, 0x0

    if-nez v1, :cond_9

    .line 6
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 7
    iget-object v1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v1, :cond_1

    return-void

    .line 8
    :cond_1
    iget v1, p0, Lb/e/b/b/j;->U:I

    const/4 v3, 0x1

    and-int/2addr v1, v3

    if-ne v1, v3, :cond_5

    .line 9
    invoke-virtual {p0}, Landroid/view/ViewGroup;->isInEditMode()Z

    move-result v1

    if-nez v1, :cond_5

    .line 10
    iget v1, p0, Lb/e/b/b/j;->q0:I

    add-int/2addr v1, v3

    iput v1, p0, Lb/e/b/b/j;->q0:I

    .line 11
    invoke-virtual {p0}, Lb/e/b/b/j;->getNanoTime()J

    move-result-wide v4

    .line 12
    iget-wide v6, p0, Lb/e/b/b/j;->r0:J

    const-wide/16 v8, -0x1

    cmp-long v1, v6, v8

    if-eqz v1, :cond_2

    sub-long v6, v4, v6

    const-wide/32 v8, 0xbebc200

    cmp-long v1, v6, v8

    if-lez v1, :cond_3

    .line 13
    iget v1, p0, Lb/e/b/b/j;->q0:I

    int-to-float v1, v1

    long-to-float v6, v6

    const v7, 0x3089705f    # 1.0E-9f

    mul-float v6, v6, v7

    div-float/2addr v1, v6

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float v1, v1, v6

    float-to-int v1, v1

    int-to-float v1, v1

    div-float/2addr v1, v6

    .line 14
    iput v1, p0, Lb/e/b/b/j;->s0:F

    .line 15
    iput v0, p0, Lb/e/b/b/j;->q0:I

    .line 16
    iput-wide v4, p0, Lb/e/b/b/j;->r0:J

    goto :goto_1

    .line 17
    :cond_2
    iput-wide v4, p0, Lb/e/b/b/j;->r0:J

    .line 18
    :cond_3
    :goto_1
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/high16 v1, 0x42280000    # 42.0f

    .line 19
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 20
    invoke-virtual {p0}, Lb/e/b/b/j;->getProgress()F

    move-result v1

    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float v1, v1, v4

    float-to-int v1, v1

    int-to-float v1, v1

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v1, v4

    .line 21
    iget v5, p0, Lb/e/b/b/j;->s0:F

    iget v6, p0, Lb/e/b/b/j;->E:I

    invoke-static {p0, v6}, Lb/e/b/b/a;->c(Lb/e/b/b/j;I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, 0x18

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " fps "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " -> "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 22
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lb/e/b/b/j;->G:I

    invoke-static {p0, v6}, Lb/e/b/b/a;->c(Lb/e/b/b/j;I)Ljava/lang/String;

    move-result-object v6

    .line 23
    iget v7, p0, Lb/e/b/b/j;->F:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_4

    const-string v7, "undefined"

    goto :goto_2

    :cond_4
    invoke-static {p0, v7}, Lb/e/b/b/a;->c(Lb/e/b/b/j;I)Ljava/lang/String;

    move-result-object v7

    :goto_2
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, 0x24

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v8, v9

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v8, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " (progress: "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " ) state="

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v5, -0x1000000

    .line 24
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 25
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v6

    add-int/lit8 v6, v6, -0x1d

    int-to-float v6, v6

    invoke-virtual {p1, v1, v5, v6, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v5, -0x77ff78

    .line 26
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 27
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    add-int/lit8 v5, v5, -0x1e

    int-to-float v5, v5

    invoke-virtual {p1, v1, v4, v5, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 28
    :cond_5
    iget v0, p0, Lb/e/b/b/j;->U:I

    if-le v0, v3, :cond_7

    .line 29
    iget-object p1, p0, Lb/e/b/b/j;->V:Lb/e/b/b/j$c;

    if-nez p1, :cond_6

    .line 30
    new-instance p1, Lb/e/b/b/j$c;

    invoke-direct {p1, p0}, Lb/e/b/b/j$c;-><init>(Lb/e/b/b/j;)V

    iput-object p1, p0, Lb/e/b/b/j;->V:Lb/e/b/b/j$c;

    .line 31
    :cond_6
    throw v2

    .line 32
    :cond_7
    iget-object v0, p0, Lb/e/b/b/j;->o0:Ljava/util/ArrayList;

    if-eqz v0, :cond_8

    .line 33
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb/e/b/b/h;

    .line 34
    invoke-virtual {v1, p1}, Lb/e/b/b/h;->w(Landroid/graphics/Canvas;)V

    goto :goto_3

    :cond_8
    return-void

    .line 35
    :cond_9
    goto :goto_5

    :goto_4
    throw v2

    :goto_5
    goto :goto_4
.end method

.method public getConstraintSetIds()[I
    .locals 2

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2
    :cond_0
    throw v1
.end method

.method public getCurrentState()I
    .locals 1

    .line 1
    iget v0, p0, Lb/e/b/b/j;->F:I

    return v0
.end method

.method public getDefinedTransitions()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lb/e/b/b/l$a;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 2
    :cond_0
    throw v1
.end method

.method public getDesignTool()Lb/e/b/b/b;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->b0:Lb/e/b/b/b;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lb/e/b/b/b;

    invoke-direct {v0, p0}, Lb/e/b/b/b;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->b0:Lb/e/b/b/b;

    .line 3
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->b0:Lb/e/b/b/b;

    return-object v0
.end method

.method public getEndState()I
    .locals 1

    .line 1
    iget v0, p0, Lb/e/b/b/j;->G:I

    return v0
.end method

.method protected getNanoTime()J
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getProgress()F
    .locals 1

    .line 1
    iget v0, p0, Lb/e/b/b/j;->O:F

    return v0
.end method

.method public getScene()Lb/e/b/b/l;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    return-object v0
.end method

.method public getStartState()I
    .locals 1

    .line 1
    iget v0, p0, Lb/e/b/b/j;->E:I

    return v0
.end method

.method public getTargetPosition()F
    .locals 1

    .line 1
    iget v0, p0, Lb/e/b/b/j;->Q:F

    return v0
.end method

.method public getTransitionState()Landroid/os/Bundle;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lb/e/b/b/j$d;

    invoke-direct {v0, p0}, Lb/e/b/b/j$d;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    .line 3
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0}, Lb/e/b/b/j$d;->c()V

    .line 4
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0}, Lb/e/b/b/j$d;->b()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public getTransitionTimeMs()J
    .locals 2

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_0

    .line 2
    iget v0, p0, Lb/e/b/b/j;->M:F

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float v0, v0, v1

    float-to-long v0, v0

    return-wide v0

    :cond_0
    const/4 v0, 0x0

    .line 3
    throw v0
.end method

.method public getVelocity()F
    .locals 1

    .line 1
    iget v0, p0, Lb/e/b/b/j;->D:F

    return v0
.end method

.method public h(Landroid/view/View;Landroid/view/View;II)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lb/e/b/b/j;->getNanoTime()J

    move-result-wide p1

    iput-wide p1, p0, Lb/e/b/b/j;->j0:J

    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lb/e/b/b/j;->k0:F

    .line 3
    iput p1, p0, Lb/e/b/b/j;->h0:F

    .line 4
    iput p1, p0, Lb/e/b/b/j;->i0:F

    return-void
.end method

.method public i(Landroid/view/View;I)V
    .locals 0

    .line 1
    iget-object p1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-eqz p1, :cond_1

    iget p1, p0, Lb/e/b/b/j;->k0:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2
    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public isAttachedToWindow()Z
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 2
    invoke-super {p0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    return v0

    .line 3
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public j(Landroid/view/View;II[II)V
    .locals 0

    .line 1
    iget-object p1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 2
    throw p1
.end method

.method public m(Landroid/view/View;IIIII[I)V
    .locals 0

    .line 1
    iget-boolean p1, p0, Lb/e/b/b/j;->g0:Z

    const/4 p6, 0x0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    if-eqz p3, :cond_1

    .line 2
    :cond_0
    aget p1, p7, p6

    add-int/2addr p1, p4

    aput p1, p7, p6

    const/4 p1, 0x1

    .line 3
    aget p2, p7, p1

    add-int/2addr p2, p5

    aput p2, p7, p1

    .line 4
    :cond_1
    iput-boolean p6, p0, Lb/e/b/b/j;->g0:Z

    return-void
.end method

.method public n(Landroid/view/View;IIIII)V
    .locals 0

    return-void
.end method

.method public o(Landroid/view/View;Landroid/view/View;II)Z
    .locals 0

    .line 1
    iget-object p1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x0

    throw p1
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    .line 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    iput v0, p0, Lb/e/b/b/j;->E0:I

    .line 5
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget v0, p0, Lb/e/b/b/j;->F:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 6
    :cond_1
    throw v1

    .line 7
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lb/e/b/b/j;->J()V

    .line 8
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-eqz v0, :cond_4

    .line 9
    iget-boolean v1, p0, Lb/e/b/b/j;->F0:Z

    if-eqz v1, :cond_3

    .line 10
    new-instance v0, Lb/e/b/b/j$a;

    invoke-direct {v0, p0}, Lb/e/b/b/j$a;-><init>(Lb/e/b/b/j;)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 11
    :cond_3
    invoke-virtual {v0}, Lb/e/b/b/j$d;->a()V

    goto :goto_1

    .line 12
    :cond_4
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_5

    :goto_1
    return-void

    :cond_5
    throw v1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1
    iget-object p1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lb/e/b/b/j;->J:Z

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2
    throw p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lb/e/b/b/j;->z0:Z

    const/4 v1, 0x0

    .line 2
    :try_start_0
    iget-object v2, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v2, :cond_0

    .line 3
    invoke-super/range {p0 .. p5}, Landroidx/constraintlayout/widget/ConstraintLayout;->onLayout(ZIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4
    iput-boolean v1, p0, Lb/e/b/b/j;->z0:Z

    return-void

    :cond_0
    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 5
    :try_start_1
    iget p1, p0, Lb/e/b/b/j;->e0:I

    if-ne p1, p4, :cond_1

    iget p1, p0, Lb/e/b/b/j;->f0:I

    if-eq p1, p5, :cond_2

    .line 6
    :cond_1
    invoke-virtual {p0}, Lb/e/b/b/j;->L()V

    .line 7
    invoke-virtual {p0, v0}, Lb/e/b/b/j;->F(Z)V

    .line 8
    :cond_2
    iput p4, p0, Lb/e/b/b/j;->e0:I

    .line 9
    iput p5, p0, Lb/e/b/b/j;->f0:I

    .line 10
    iput p4, p0, Lb/e/b/b/j;->c0:I

    .line 11
    iput p5, p0, Lb/e/b/b/j;->d0:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 12
    iput-boolean v1, p0, Lb/e/b/b/j;->z0:Z

    return-void

    :catchall_0
    move-exception p1

    iput-boolean v1, p0, Lb/e/b/b/j;->z0:Z

    .line 13
    throw p1
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_0

    .line 2
    invoke-super {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintLayout;->onMeasure(II)V

    return-void

    .line 3
    :cond_0
    iget v0, p0, Lb/e/b/b/j;->H:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lb/e/b/b/j;->I:I

    .line 4
    :cond_1
    iget-boolean v0, p0, Lb/e/b/b/j;->H0:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lb/e/b/b/j;->H0:Z

    .line 6
    invoke-virtual {p0}, Lb/e/b/b/j;->J()V

    .line 7
    invoke-direct {p0}, Lb/e/b/b/j;->K()V

    .line 8
    :cond_2
    iget-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Z

    .line 9
    iput p1, p0, Lb/e/b/b/j;->H:I

    .line 10
    iput p2, p0, Lb/e/b/b/j;->I:I

    const/4 p1, 0x0

    .line 11
    throw p1
.end method

.method public onNestedFling(Landroid/view/View;FFZ)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onNestedPreFling(Landroid/view/View;FF)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onRtlPropertiesChanged(I)V
    .locals 0

    .line 1
    iget-object p1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez p1, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->r()Z

    const/4 p1, 0x0

    throw p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lb/e/b/b/j;->J:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    throw p1

    .line 2
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onViewAdded(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onViewAdded(Landroid/view/View;)V

    .line 2
    instance-of v0, p1, Lb/e/b/b/h;

    if-eqz v0, :cond_6

    .line 3
    check-cast p1, Lb/e/b/b/h;

    .line 4
    iget-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v0, :cond_0

    .line 5
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 6
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->p0:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 7
    invoke-virtual {p1}, Lb/e/b/b/h;->v()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 8
    iget-object v0, p0, Lb/e/b/b/j;->m0:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb/e/b/b/j;->m0:Ljava/util/ArrayList;

    .line 10
    :cond_1
    iget-object v0, p0, Lb/e/b/b/j;->m0:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    :cond_2
    invoke-virtual {p1}, Lb/e/b/b/h;->u()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 12
    iget-object v0, p0, Lb/e/b/b/j;->n0:Ljava/util/ArrayList;

    if-nez v0, :cond_3

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb/e/b/b/j;->n0:Ljava/util/ArrayList;

    .line 14
    :cond_3
    iget-object v0, p0, Lb/e/b/b/j;->n0:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 15
    :cond_4
    invoke-virtual {p1}, Lb/e/b/b/h;->t()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 16
    iget-object v0, p0, Lb/e/b/b/j;->o0:Ljava/util/ArrayList;

    if-nez v0, :cond_5

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb/e/b/b/j;->o0:Ljava/util/ArrayList;

    .line 18
    :cond_5
    iget-object v0, p0, Lb/e/b/b/j;->o0:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    return-void
.end method

.method public onViewRemoved(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onViewRemoved(Landroid/view/View;)V

    .line 2
    iget-object v0, p0, Lb/e/b/b/j;->m0:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 4
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->n0:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public requestLayout()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lb/e/b/b/j;->w0:Z

    if-nez v0, :cond_1

    .line 2
    iget v0, p0, Lb/e/b/b/j;->F:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    throw v0

    .line 3
    :cond_1
    :goto_0
    invoke-super {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setDebugMode(I)V
    .locals 0

    .line 1
    iput p1, p0, Lb/e/b/b/j;->U:I

    .line 2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method public setDelayedApplicationOfInitialState(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lb/e/b/b/j;->F0:Z

    return-void
.end method

.method public setInteractionEnabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lb/e/b/b/j;->J:Z

    return-void
.end method

.method public setInterpolatedProgress(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lb/e/b/b/j;->setProgress(F)V

    return-void

    .line 3
    :cond_0
    sget-object p1, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    invoke-virtual {p0, p1}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    const/4 p1, 0x0

    .line 4
    throw p1
.end method

.method public setOnHide(F)V
    .locals 3

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->n0:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 3
    iget-object v2, p0, Lb/e/b/b/j;->n0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb/e/b/b/h;

    .line 4
    invoke-virtual {v2, p1}, Lb/e/b/b/h;->setProgress(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setOnShow(F)V
    .locals 3

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->m0:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 3
    iget-object v2, p0, Lb/e/b/b/j;->m0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb/e/b/b/h;

    .line 4
    invoke-virtual {v2, p1}, Lb/e/b/b/h;->setProgress(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setProgress(F)V
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-ltz v2, :cond_0

    cmpl-float v2, p1, v0

    if-lez v2, :cond_1

    :cond_0
    const-string v2, "MotionLayout"

    const-string v3, "Warning! Progress is defined for values between 0.0 and 1.0 inclusive"

    .line 1
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    :cond_1
    invoke-virtual {p0}, Lb/e/b/b/j;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_3

    .line 3
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-nez v0, :cond_2

    .line 4
    new-instance v0, Lb/e/b/b/j$d;

    invoke-direct {v0, p0}, Lb/e/b/b/j$d;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    .line 5
    :cond_2
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0, p1}, Lb/e/b/b/j$d;->e(F)V

    return-void

    :cond_3
    cmpg-float v2, p1, v1

    if-gtz v2, :cond_5

    .line 6
    iget v2, p0, Lb/e/b/b/j;->O:F

    cmpl-float v0, v2, v0

    if-nez v0, :cond_4

    iget v0, p0, Lb/e/b/b/j;->F:I

    iget v2, p0, Lb/e/b/b/j;->G:I

    if-ne v0, v2, :cond_4

    .line 7
    sget-object v0, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    invoke-virtual {p0, v0}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    .line 8
    :cond_4
    iget v0, p0, Lb/e/b/b/j;->E:I

    iput v0, p0, Lb/e/b/b/j;->F:I

    .line 9
    iget v0, p0, Lb/e/b/b/j;->O:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    .line 10
    sget-object v0, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    invoke-virtual {p0, v0}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    goto :goto_0

    :cond_5
    cmpl-float v2, p1, v0

    if-ltz v2, :cond_7

    .line 11
    iget v2, p0, Lb/e/b/b/j;->O:F

    cmpl-float v1, v2, v1

    if-nez v1, :cond_6

    iget v1, p0, Lb/e/b/b/j;->F:I

    iget v2, p0, Lb/e/b/b/j;->E:I

    if-ne v1, v2, :cond_6

    .line 12
    sget-object v1, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    invoke-virtual {p0, v1}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    .line 13
    :cond_6
    iget v1, p0, Lb/e/b/b/j;->G:I

    iput v1, p0, Lb/e/b/b/j;->F:I

    .line 14
    iget v1, p0, Lb/e/b/b/j;->O:F

    cmpl-float v0, v1, v0

    if-nez v0, :cond_8

    .line 15
    sget-object v0, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    invoke-virtual {p0, v0}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    goto :goto_0

    :cond_7
    const/4 v0, -0x1

    .line 16
    iput v0, p0, Lb/e/b/b/j;->F:I

    .line 17
    sget-object v0, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    invoke-virtual {p0, v0}, Lb/e/b/b/j;->setState(Lb/e/b/b/j$f;)V

    .line 18
    :cond_8
    :goto_0
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lb/e/b/b/j;->R:Z

    .line 20
    iput p1, p0, Lb/e/b/b/j;->Q:F

    .line 21
    iput p1, p0, Lb/e/b/b/j;->N:F

    const-wide/16 v1, -0x1

    .line 22
    iput-wide v1, p0, Lb/e/b/b/j;->P:J

    .line 23
    iput-wide v1, p0, Lb/e/b/b/j;->L:J

    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lb/e/b/b/j;->B:Landroid/view/animation/Interpolator;

    .line 25
    iput-boolean v0, p0, Lb/e/b/b/j;->S:Z

    .line 26
    invoke-virtual {p0}, Landroid/view/ViewGroup;->invalidate()V

    return-void
.end method

.method public setScene(Lb/e/b/b/l;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->r()Z

    const/4 p1, 0x0

    throw p1
.end method

.method setStartState(I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lb/e/b/b/j;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lb/e/b/b/j$d;

    invoke-direct {v0, p0}, Lb/e/b/b/j$d;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    .line 4
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0, p1}, Lb/e/b/b/j$d;->f(I)V

    .line 5
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0, p1}, Lb/e/b/b/j$d;->d(I)V

    return-void

    .line 6
    :cond_1
    iput p1, p0, Lb/e/b/b/j;->F:I

    return-void
.end method

.method setState(Lb/e/b/b/j$f;)V
    .locals 4

    .line 1
    sget-object v0, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    if-ne p1, v0, :cond_0

    iget v1, p0, Lb/e/b/b/j;->F:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v1, p0, Lb/e/b/b/j;->G0:Lb/e/b/b/j$f;

    .line 3
    iput-object p1, p0, Lb/e/b/b/j;->G0:Lb/e/b/b/j$f;

    .line 4
    sget-object v2, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    if-ne v1, v2, :cond_1

    if-ne p1, v2, :cond_1

    .line 5
    invoke-direct {p0}, Lb/e/b/b/j;->G()V

    .line 6
    :cond_1
    sget-object v3, Lb/e/b/b/j$b;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v3, v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_3

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    goto :goto_0

    :cond_2
    if-ne p1, v0, :cond_5

    .line 7
    invoke-virtual {p0}, Lb/e/b/b/j;->H()V

    goto :goto_0

    :cond_3
    if-ne p1, v2, :cond_4

    .line 8
    invoke-direct {p0}, Lb/e/b/b/j;->G()V

    :cond_4
    if-ne p1, v0, :cond_5

    .line 9
    invoke-virtual {p0}, Lb/e/b/b/j;->H()V

    :cond_5
    :goto_0
    return-void
.end method

.method public setTransition(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {p0, p1}, Lb/e/b/b/j;->I(I)Lb/e/b/b/l$a;

    const/4 p1, 0x0

    .line 3
    throw p1
.end method

.method protected setTransition(Lb/e/b/b/l$a;)V
    .locals 0

    const/4 p1, 0x0

    .line 4
    throw p1
.end method

.method public setTransitionDuration(I)V
    .locals 1

    .line 1
    iget-object p1, p0, Lb/e/b/b/j;->A:Lb/e/b/b/l;

    if-nez p1, :cond_0

    const-string p1, "MotionLayout"

    const-string v0, "MotionScene not defined"

    .line 2
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 3
    throw p1
.end method

.method public setTransitionListener(Lb/e/b/b/j$e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/e/b/b/j;->T:Lb/e/b/b/j$e;

    return-void
.end method

.method public setTransitionState(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lb/e/b/b/j$d;

    invoke-direct {v0, p0}, Lb/e/b/b/j$d;-><init>(Lb/e/b/b/j;)V

    iput-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    .line 3
    :cond_0
    iget-object v0, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {v0, p1}, Lb/e/b/b/j$d;->g(Landroid/os/Bundle;)V

    .line 4
    invoke-virtual {p0}, Lb/e/b/b/j;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 5
    iget-object p1, p0, Lb/e/b/b/j;->A0:Lb/e/b/b/j$d;

    invoke-virtual {p1}, Lb/e/b/b/j$d;->a()V

    :cond_1
    return-void
.end method

.method protected t(I)V
    .locals 0

    const/4 p1, 0x0

    .line 1
    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Landroidx/constraintlayout/widget/c;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 2
    iget v1, p0, Lb/e/b/b/j;->E:I

    invoke-static {v0, v1}, Lb/e/b/b/a;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lb/e/b/b/j;->G:I

    .line 3
    invoke-static {v0, v2}, Lb/e/b/b/a;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lb/e/b/b/j;->O:F

    iget v3, p0, Lb/e/b/b/j;->D:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x2f

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "->"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (pos:"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " Dpos/Dt:"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

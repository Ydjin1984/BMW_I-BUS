.class public abstract Lcom/github/anastr/speedviewlib/c;
.super Lcom/github/anastr/speedviewlib/a;
.source "Speedometer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/anastr/speedviewlib/c$a;
    }
.end annotation


# instance fields
.field private S:Lcom/github/anastr/speedviewlib/e/c/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/github/anastr/speedviewlib/e/c/c<",
            "*>;"
        }
    .end annotation
.end field

.field private T:Z

.field private U:I

.field private final V:Landroid/graphics/Paint;

.field private final W:Landroid/graphics/Paint;

.field private final a0:Landroid/graphics/Paint;

.field private final b0:Landroid/graphics/Path;

.field private c0:I

.field private d0:F

.field private e0:F

.field private f0:I

.field private g0:I

.field private h0:I

.field private i0:F

.field private final j0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/github/anastr/speedviewlib/e/d/a<",
            "*>;>;"
        }
    .end annotation
.end field

.field private k0:Lcom/github/anastr/speedviewlib/c$a;

.field private l0:I

.field private m0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private n0:Z

.field private o0:F

.field private p0:I

.field private q0:Le/t/c/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/t/c/p<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Float;",
            "+",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private r0:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILe/t/d/g;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/a;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 2
    new-instance p3, Lcom/github/anastr/speedviewlib/e/c/g;

    invoke-direct {p3, p1}, Lcom/github/anastr/speedviewlib/e/c/g;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    const-wide v0, 0xbbff5722L

    long-to-int p3, v0

    .line 3
    iput p3, p0, Lcom/github/anastr/speedviewlib/c;->U:I

    .line 4
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->V:Landroid/graphics/Paint;

    .line 5
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->W:Landroid/graphics/Paint;

    .line 6
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    .line 7
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->b0:Landroid/graphics/Path;

    const/high16 p3, 0x41100000    # 9.0f

    .line 8
    invoke-virtual {p0, p3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/c;->e0:F

    const-wide v1, 0xffffffffL

    long-to-int p3, v1

    .line 9
    iput p3, p0, Lcom/github/anastr/speedviewlib/c;->f0:I

    const/16 p3, 0x87

    .line 10
    iput p3, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    const/16 v1, 0x195

    .line 11
    iput v1, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    int-to-float p3, p3

    .line 12
    iput p3, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    .line 13
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->j0:Ljava/util/ArrayList;

    .line 14
    sget-object p3, Lcom/github/anastr/speedviewlib/c$a;->b:Lcom/github/anastr/speedviewlib/c$a;

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    .line 15
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    .line 16
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/c;->n0:Z

    .line 17
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSpeedometerWidth()F

    move-result p3

    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    add-float/2addr p3, v0

    float-to-int p3, p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/c;->p0:I

    .line 18
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/c;->t()V

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/github/anastr/speedviewlib/c;->u(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/c;->S()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILe/t/d/g;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 21
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private final G()V
    .locals 6

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_b

    .line 2
    iget v3, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    if-ltz v3, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_a

    if-ge v0, v3, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_9

    sub-int/2addr v3, v0

    const/16 v4, 0x168

    if-gt v3, v4, :cond_3

    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    if-eqz v3, :cond_8

    .line 3
    iget-object v3, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v3}, Lcom/github/anastr/speedviewlib/c$a;->f()I

    move-result v3

    if-lt v0, v3, :cond_4

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    const-string v3, " Mode !"

    const-string v4, " in "

    if-eqz v0, :cond_7

    .line 4
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    iget-object v5, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v5}, Lcom/github/anastr/speedviewlib/c$a;->d()I

    move-result v5

    if-gt v0, v5, :cond_5

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    :goto_5
    if-eqz v1, :cond_6

    return-void

    .line 5
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EndDegree must be smaller than "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/c$a;->d()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 7
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "StartDegree must be bigger than "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/c$a;->f()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 9
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "(EndDegree - StartDegree) must be smaller than 360 !"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 10
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "EndDegree must be bigger than StartDegree !"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "EndDegree can\'t be Negative"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 12
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "StartDegree can\'t be Negative"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final H()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 2
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ticks must be between [0f, 1f] !!"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    return-void
.end method

.method private final S()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->V:Landroid/graphics/Paint;

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->f0:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private final U()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c$a;->i()Z

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    iget v3, p0, Lcom/github/anastr/speedviewlib/c;->l0:I

    int-to-float v3, v3

    add-float/2addr v0, v3

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setTranslatedDx(F)V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c$a;->g()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->l0:I

    int-to-float v1, v1

    add-float v2, v0, v1

    :cond_1
    invoke-virtual {p0, v2}, Lcom/github/anastr/speedviewlib/a;->setTranslatedDy(F)V

    return-void
.end method

.method private final t()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->W:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const-wide v0, 0xffffffffL

    long-to-int v1, v0

    .line 3
    invoke-virtual {p0, v1}, Lcom/github/anastr/speedviewlib/c;->setMarkColor(I)V

    const/high16 v0, 0x40400000    # 3.0f

    .line 4
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setMarkWidth(F)V

    .line 5
    sget-object v0, Lcom/github/anastr/speedviewlib/e/b;->c:Lcom/github/anastr/speedviewlib/e/b;

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/c;->setMarkStyle(Lcom/github/anastr/speedviewlib/e/b;)V

    .line 6
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->J()V

    return-void
.end method

.method private final u(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 1
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v0, Lcom/github/anastr/speedviewlib/b;->L:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 2
    sget p2, Lcom/github/anastr/speedviewlib/b;->Z:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    if-eq p2, v0, :cond_1

    if-eqz p2, :cond_1

    .line 3
    invoke-static {}, Lcom/github/anastr/speedviewlib/c$a;->values()[Lcom/github/anastr/speedviewlib/c$a;

    move-result-object v1

    aget-object p2, v1, p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerMode(Lcom/github/anastr/speedviewlib/c$a;)V

    .line 4
    :cond_1
    sget p2, Lcom/github/anastr/speedviewlib/b;->P:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    if-eq p2, v0, :cond_2

    .line 5
    invoke-static {}, Lcom/github/anastr/speedviewlib/e/c/c$b;->values()[Lcom/github/anastr/speedviewlib/e/c/c$b;

    move-result-object v1

    aget-object p2, v1, p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 6
    :cond_2
    sget p2, Lcom/github/anastr/speedviewlib/b;->X:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->c0:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setMarksNumber(I)V

    .line 7
    sget p2, Lcom/github/anastr/speedviewlib/b;->Y:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->d0:F

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setMarksPadding(F)V

    .line 8
    sget p2, Lcom/github/anastr/speedviewlib/b;->U:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->e0:F

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setMarkHeight(F)V

    .line 9
    sget p2, Lcom/github/anastr/speedviewlib/b;->W:I

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getMarkWidth()F

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setMarkWidth(F)V

    .line 10
    sget p2, Lcom/github/anastr/speedviewlib/b;->T:I

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getMarkColor()I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setMarkColor(I)V

    .line 11
    sget p2, Lcom/github/anastr/speedviewlib/b;->V:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    if-eq p2, v0, :cond_3

    .line 12
    invoke-static {}, Lcom/github/anastr/speedviewlib/e/b;->values()[Lcom/github/anastr/speedviewlib/e/b;

    move-result-object v1

    aget-object p2, v1, p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setMarkStyle(Lcom/github/anastr/speedviewlib/e/b;)V

    .line 13
    :cond_3
    sget p2, Lcom/github/anastr/speedviewlib/b;->M:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->f0:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setBackgroundCircleColor(I)V

    .line 14
    sget p2, Lcom/github/anastr/speedviewlib/b;->a0:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    .line 15
    sget p2, Lcom/github/anastr/speedviewlib/b;->O:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    .line 16
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    sget v1, Lcom/github/anastr/speedviewlib/b;->S:I

    invoke-virtual {p2}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    invoke-virtual {p2, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 17
    sget p2, Lcom/github/anastr/speedviewlib/b;->N:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->l0:I

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/github/anastr/speedviewlib/c;->l0:I

    .line 18
    sget p2, Lcom/github/anastr/speedviewlib/b;->b0:I

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    .line 19
    sget p2, Lcom/github/anastr/speedviewlib/b;->d0:I

    iget-boolean v1, p0, Lcom/github/anastr/speedviewlib/c;->n0:Z

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/github/anastr/speedviewlib/c;->n0:Z

    .line 20
    sget p2, Lcom/github/anastr/speedviewlib/b;->c0:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->p0:I

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 21
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    sget v1, Lcom/github/anastr/speedviewlib/b;->Q:I

    invoke-virtual {p2}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->m(I)V

    .line 22
    sget p2, Lcom/github/anastr/speedviewlib/b;->f0:I

    iget-boolean v1, p0, Lcom/github/anastr/speedviewlib/c;->T:Z

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/github/anastr/speedviewlib/c;->T:Z

    .line 23
    sget p2, Lcom/github/anastr/speedviewlib/b;->R:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->U:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/github/anastr/speedviewlib/c;->U:I

    .line 24
    sget p2, Lcom/github/anastr/speedviewlib/b;->e0:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    if-nez p2, :cond_4

    .line 25
    new-instance p2, Lcom/github/anastr/speedviewlib/c$b;

    invoke-direct {p2, p0}, Lcom/github/anastr/speedviewlib/c$b;-><init>(Lcom/github/anastr/speedviewlib/c;)V

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setOnPrintTickLabel(Le/t/c/p;)V

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    if-ne p2, v0, :cond_5

    .line 26
    new-instance p2, Lcom/github/anastr/speedviewlib/c$c;

    invoke-direct {p2, p0}, Lcom/github/anastr/speedviewlib/c$c;-><init>(Lcom/github/anastr/speedviewlib/c;)V

    invoke-virtual {p0, p2}, Lcom/github/anastr/speedviewlib/c;->setOnPrintTickLabel(Le/t/c/p;)V

    .line 27
    :cond_5
    :goto_0
    iget p2, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    int-to-float p2, p2

    iput p2, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    .line 28
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 29
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/c;->G()V

    return-void
.end method


# virtual methods
.method protected I()Landroid/graphics/Canvas;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    return-object v0

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "Bitmap.createBitmap(size\u2026 Bitmap.Config.ARGB_8888)"

    invoke-static {v0, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setBackgroundBitmap(Landroid/graphics/Bitmap;)V

    .line 4
    new-instance v0, Landroid/graphics/Canvas;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getBackgroundBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v4, v2

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/c;->V:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 6
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    return-object v0
.end method

.method protected abstract J()V
.end method

.method protected final K(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "c"

    invoke-static {v1, v2}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v2

    .line 2
    iget v3, v0, Lcom/github/anastr/speedviewlib/c;->g0:I

    rem-int/lit16 v4, v3, 0x168

    const/16 v5, 0x10e

    const/16 v6, 0xb4

    const/16 v7, 0x5a

    if-gt v4, v7, :cond_0

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_0

    .line 3
    :cond_0
    rem-int/lit16 v4, v3, 0x168

    if-gt v4, v6, :cond_1

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_0

    .line 4
    :cond_1
    rem-int/lit16 v3, v3, 0x168

    if-gt v3, v5, :cond_2

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_0

    .line 5
    :cond_2
    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    .line 6
    :goto_0
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 7
    iget-object v2, v0, Lcom/github/anastr/speedviewlib/c;->q0:Le/t/c/p;

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    if-nez v2, :cond_3

    .line 8
    invoke-static {}, Le/t/d/i;->n()V

    :cond_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-interface {v2, v8, v9}, Le/t/c/p;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    const-string v8, "java.lang.String.format(locale, this, *args)"

    const-string v9, "%.0f"

    const/4 v10, 0x1

    if-nez v2, :cond_5

    .line 9
    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getLocale()Ljava/util/Locale;

    move-result-object v2

    new-array v11, v10, [Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    aput-object v12, v11, v4

    invoke-static {v11, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    invoke-static {v2, v9, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v8}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 11
    iget v11, v0, Lcom/github/anastr/speedviewlib/c;->g0:I

    int-to-float v11, v11

    const/high16 v12, 0x42b40000    # 90.0f

    add-float/2addr v11, v12

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v13

    int-to-float v13, v13

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float v13, v13, v14

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v15

    int-to-float v15, v15

    mul-float v15, v15, v14

    invoke-virtual {v1, v11, v13, v15}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 12
    iget v11, v0, Lcom/github/anastr/speedviewlib/c;->g0:I

    int-to-float v11, v11

    add-float/2addr v11, v12

    neg-float v11, v11

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSizePa()I

    move-result v13

    int-to-float v13, v13

    mul-float v13, v13, v14

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v15

    invoke-virtual {v15}, Landroid/text/TextPaint;->getTextSize()F

    move-result v15

    sub-float/2addr v13, v15

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v13, v15

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v15

    invoke-virtual {v15}, Landroid/text/TextPaint;->getTextSize()F

    move-result v15

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v15, v3

    invoke-virtual {v1, v11, v13, v15}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 13
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSizePa()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v14

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v11

    invoke-virtual {v11}, Landroid/text/TextPaint;->getTextSize()F

    move-result v11

    sub-float/2addr v3, v11

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v3, v11

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v11

    invoke-virtual {v11}, Landroid/text/TextPaint;->getTextSize()F

    move-result v11

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v13

    int-to-float v13, v13

    add-float/2addr v11, v13

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v13

    invoke-virtual {v1, v2, v3, v11, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 14
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 15
    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v2

    .line 16
    iget v3, v0, Lcom/github/anastr/speedviewlib/c;->h0:I

    rem-int/lit16 v11, v3, 0x168

    if-gt v11, v7, :cond_6

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_2

    .line 17
    :cond_6
    rem-int/lit16 v7, v3, 0x168

    if-gt v7, v6, :cond_7

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_2

    .line 18
    :cond_7
    rem-int/lit16 v3, v3, 0x168

    if-gt v3, v5, :cond_8

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_2

    .line 19
    :cond_8
    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    .line 20
    :goto_2
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 21
    iget-object v2, v0, Lcom/github/anastr/speedviewlib/c;->q0:Le/t/c/p;

    if-eqz v2, :cond_a

    if-nez v2, :cond_9

    .line 22
    invoke-static {}, Le/t/d/i;->n()V

    :cond_9
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {v2, v3, v5}, Le/t/c/p;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_3

    :cond_a
    const/4 v3, 0x0

    :goto_3
    if-nez v3, :cond_b

    .line 23
    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getLocale()Ljava/util/Locale;

    move-result-object v2

    new-array v3, v10, [Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v3, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v9, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 25
    iget v2, v0, Lcom/github/anastr/speedviewlib/c;->h0:I

    int-to-float v2, v2

    add-float/2addr v2, v12

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v14

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v14

    invoke-virtual {v1, v2, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 26
    iget v2, v0, Lcom/github/anastr/speedviewlib/c;->h0:I

    int-to-float v2, v2

    add-float/2addr v2, v12

    neg-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSizePa()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v14

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-virtual {v1, v2, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 27
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/c;->getSizePa()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v14

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v4

    add-float/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-virtual {v4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 28
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected final L(Landroid/graphics/Canvas;)V
    .locals 2

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/c;->T:Z

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/c;->M(Landroid/graphics/Canvas;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    invoke-virtual {v0, p1, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->b(Landroid/graphics/Canvas;F)V

    return-void
.end method

.method protected final M(Landroid/graphics/Canvas;)V
    .locals 10

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPercentSpeed()F

    move-result v0

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->r0:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float v0, v0, v1

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPercentSpeed()F

    move-result v2

    iput v2, p0, Lcom/github/anastr/speedviewlib/c;->r0:F

    cmpl-float v2, v0, v1

    if-lez v2, :cond_0

    const/high16 v6, 0x41f00000    # 30.0f

    goto :goto_0

    :cond_0
    move v6, v0

    :goto_0
    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 3
    iget v2, p0, Lcom/github/anastr/speedviewlib/c;->U:I

    const/4 v3, 0x0

    aput v2, v1, v3

    const v2, 0xffffff

    const/4 v4, 0x1

    aput v2, v1, v4

    .line 4
    new-instance v2, Landroid/graphics/SweepGradient;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v5

    int-to-float v5, v5

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v5, v5, v7

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v7

    new-array v0, v0, [F

    const/4 v9, 0x0

    aput v9, v0, v3

    const/high16 v3, 0x43b40000    # 360.0f

    div-float v3, v6, v3

    aput v3, v0, v4

    invoke-direct {v2, v5, v8, v1, v0}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 5
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->W:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 6
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->W:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/c/c;->h()F

    move-result v1

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/e/c/c;->j()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 7
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/e/c/c;->j()F

    move-result v0

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->W:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    mul-float v1, v1, v7

    add-float/2addr v0, v1

    .line 8
    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v0

    invoke-direct {v4, v0, v0, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 9
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 10
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v7

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v7

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 11
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->w()Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, -0x40800000    # -1.0f

    .line 12
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v7

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v7

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    :cond_1
    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 13
    iget-object v8, p0, Lcom/github/anastr/speedviewlib/c;->W:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 14
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected final N(Landroid/graphics/Canvas;)V
    .locals 6

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->b0:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->b0:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    iget v3, p0, Lcom/github/anastr/speedviewlib/c;->d0:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->b0:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v2

    iget v3, p0, Lcom/github/anastr/speedviewlib/c;->d0:F

    iget v4, p0, Lcom/github/anastr/speedviewlib/c;->e0:F

    add-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getStartDegree()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42b40000    # 90.0f

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v2

    invoke-virtual {p1, v0, v1, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 6
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getEndDegree()I

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getStartDegree()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->c0:I

    int-to-float v3, v1

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    div-float/2addr v0, v3

    const/4 v3, 0x1

    if-gt v3, v1, :cond_0

    .line 7
    :goto_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v2

    invoke-virtual {p1, v0, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 8
    iget-object v4, p0, Lcom/github/anastr/speedviewlib/c;->b0:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    if-eq v3, v1, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected final O(Landroid/graphics/Canvas;)V
    .locals 8

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->j0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/github/anastr/speedviewlib/e/d/a;

    .line 2
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/d/a;->c()Lcom/github/anastr/speedviewlib/e/d/a$c;

    move-result-object v2

    sget-object v3, Lcom/github/anastr/speedviewlib/e/d/a$c;->f:Lcom/github/anastr/speedviewlib/e/d/a$c;

    const/high16 v4, 0x3f000000    # 0.5f

    if-ne v2, v3, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v4

    invoke-virtual {v1, p1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a;->a(Landroid/graphics/Canvas;FF)V

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/d/a;->c()Lcom/github/anastr/speedviewlib/e/d/a$c;

    move-result-object v2

    sget-object v3, Lcom/github/anastr/speedviewlib/d;->c:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v3, v2

    packed-switch v2, :pswitch_data_0

    .line 5
    new-instance p1, Le/h;

    invoke-direct {p1}, Le/h;-><init>()V

    throw p1

    :pswitch_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getViewCenterY()F

    move-result v2

    goto :goto_1

    .line 6
    :pswitch_1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getHeightPa()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float v2, v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    goto :goto_1

    .line 7
    :pswitch_2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v2

    int-to-float v2, v2

    goto :goto_1

    .line 8
    :pswitch_3
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/e/c/c;->c()F

    move-result v2

    goto :goto_1

    .line 9
    :pswitch_4
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/e/c/c;->j()F

    move-result v2

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v3}, Lcom/github/anastr/speedviewlib/e/c/c;->c()F

    move-result v3

    add-float/2addr v2, v3

    mul-float v2, v2, v4

    goto :goto_1

    .line 10
    :pswitch_5
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/e/c/c;->j()F

    move-result v2

    .line 11
    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 12
    iget v3, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    const/high16 v5, 0x42b40000    # 90.0f

    add-float/2addr v3, v5

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v4

    invoke-virtual {p1, v3, v6, v7}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 13
    iget v3, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    add-float/2addr v3, v5

    neg-float v3, v3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v4

    invoke-virtual {p1, v3, v5, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 14
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v4

    invoke-virtual {v1, p1, v3, v2}, Lcom/github/anastr/speedviewlib/e/d/a;->a(Landroid/graphics/Canvas;FF)V

    .line 15
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_0

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected final P(Landroid/graphics/Canvas;)V
    .locals 14

    const-string v0, "c"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    sub-int/2addr v0, v1

    .line 4
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    .line 5
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    if-gez v3, :cond_1

    invoke-static {}, Le/p/h;->h()V

    :cond_1
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 6
    iget v6, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    int-to-float v6, v6

    int-to-float v7, v0

    mul-float v7, v7, v4

    add-float/2addr v6, v7

    .line 7
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v4, 0x42b40000    # 90.0f

    add-float/2addr v4, v6

    .line 8
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v7, v7, v8

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v9

    int-to-float v9, v9

    mul-float v9, v9, v8

    invoke-virtual {p1, v4, v7, v9}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 9
    iget-boolean v7, p0, Lcom/github/anastr/speedviewlib/c;->n0:Z

    if-nez v7, :cond_2

    neg-float v4, v4

    .line 10
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v8

    iget v8, p0, Lcom/github/anastr/speedviewlib/c;->o0:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v9

    invoke-virtual {v9}, Landroid/text/TextPaint;->getTextSize()F

    move-result v9

    add-float/2addr v8, v9

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v8, v9

    iget v9, p0, Lcom/github/anastr/speedviewlib/c;->p0:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    invoke-virtual {p1, v4, v7, v8}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_2
    const/4 v4, 0x0

    .line 11
    iget-object v7, p0, Lcom/github/anastr/speedviewlib/c;->q0:Le/t/c/p;

    if-eqz v7, :cond_4

    if-nez v7, :cond_3

    .line 12
    invoke-static {}, Le/t/d/i;->n()V

    :cond_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v6}, Lcom/github/anastr/speedviewlib/c;->R(F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-interface {v7, v3, v4}, Le/t/c/p;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    :cond_4
    if-nez v4, :cond_5

    .line 13
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getLocale()Ljava/util/Locale;

    move-result-object v3

    const/4 v4, 0x1

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {p0, v6}, Lcom/github/anastr/speedviewlib/c;->R(F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v7, v2

    invoke-static {v7, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    const-string v6, "%.0f"

    invoke-static {v3, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v3, "java.lang.String.format(locale, this, *args)"

    invoke-static {v4, v3}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_5
    move-object v7, v4

    const/4 v3, 0x0

    .line 14
    iget v4, p0, Lcom/github/anastr/speedviewlib/c;->o0:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v4, v6

    iget v6, p0, Lcom/github/anastr/speedviewlib/c;->p0:I

    int-to-float v6, v6

    add-float/2addr v4, v6

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 15
    new-instance v3, Landroid/text/StaticLayout;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getTextPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v9

    sget-object v10, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v6, v3

    invoke-direct/range {v6 .. v13}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 16
    invoke-virtual {v3, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 17
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    move v3, v5

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method protected final Q(F)F
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float p1, p1, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v1

    sub-float/2addr v0, v1

    div-float/2addr p1, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    int-to-float v0, v0

    add-float/2addr p1, v0

    return p1
.end method

.method protected final R(F)F
    .locals 2

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v1

    sub-float/2addr v0, v1

    mul-float p1, p1, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    add-float/2addr p1, v0

    return p1
.end method

.method public final T(II)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    .line 2
    iput p2, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    .line 3
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/c;->G()V

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->g()V

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/c;->Q(F)F

    move-result p1

    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    .line 6
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 7
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    .line 8
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->C()V

    :cond_0
    return-void
.end method

.method public final getBackgroundCircleColor()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->f0:I

    return v0
.end method

.method protected final getDegree()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    return v0
.end method

.method protected final getEndDegree()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    return v0
.end method

.method public final getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/github/anastr/speedviewlib/e/c/c<",
            "*>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    return-object v0
.end method

.method public final getIndicatorLightColor()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->U:I

    return v0
.end method

.method protected final getInitTickPadding()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->o0:F

    return v0
.end method

.method public final getMarkColor()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public final getMarkHeight()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->e0:F

    return v0
.end method

.method protected final getMarkPaint()Landroid/graphics/Paint;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    return-object v0
.end method

.method public final getMarkStyle()Lcom/github/anastr/speedviewlib/e/b;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeCap()Landroid/graphics/Paint$Cap;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/github/anastr/speedviewlib/e/b;->b:Lcom/github/anastr/speedviewlib/e/b;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/github/anastr/speedviewlib/e/b;->c:Lcom/github/anastr/speedviewlib/e/b;

    :goto_0
    return-object v0
.end method

.method public final getMarkWidth()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    return v0
.end method

.method public final getMarksNumber()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->c0:I

    return v0
.end method

.method public final getMarksPadding()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->d0:F

    return v0
.end method

.method public final getOnPrintTickLabel()Le/t/c/p;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Le/t/c/p<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Float;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->q0:Le/t/c/p;

    return-object v0
.end method

.method public final getSize()I
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    sget-object v1, Lcom/github/anastr/speedviewlib/c$a;->b:Lcom/github/anastr/speedviewlib/c$a;

    if-ne v0, v1, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    return v0

    .line 3
    :cond_0
    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c$a;->h()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    iget v1, p0, Lcom/github/anastr/speedviewlib/c;->l0:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    :goto_0
    return v0
.end method

.method public final getSizePa()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    return v0
.end method

.method public final getSpeedometerMode()Lcom/github/anastr/speedviewlib/c$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    return-object v0
.end method

.method public getSpeedometerWidth()F
    .locals 1

    .line 1
    invoke-super {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedometerWidth()F

    move-result v0

    return v0
.end method

.method protected final getStartDegree()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    return v0
.end method

.method public final getTickNumber()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final getTickPadding()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->p0:I

    return v0
.end method

.method public final getTicks()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    return-object v0
.end method

.method protected final getViewBottom()F
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getViewCenterY()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method protected final getViewCenterX()F
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    sget-object v1, Lcom/github/anastr/speedviewlib/d;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/high16 v1, 0x3f000000    # 0.5f

    packed-switch v0, :pswitch_data_0

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    goto :goto_0

    .line 3
    :pswitch_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    add-float/2addr v0, v2

    goto :goto_0

    .line 4
    :pswitch_1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    sub-float/2addr v0, v2

    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected final getViewCenterY()F
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    sget-object v1, Lcom/github/anastr/speedviewlib/d;->b:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/high16 v1, 0x3f000000    # 0.5f

    packed-switch v0, :pswitch_data_0

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    goto :goto_0

    .line 3
    :pswitch_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    add-float/2addr v0, v2

    goto :goto_0

    .line 4
    :pswitch_1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    sub-float/2addr v0, v2

    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected final getViewLeft()F
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getViewCenterX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    return v0
.end method

.method protected final getViewRight()F
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getViewCenterX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method protected final getViewTop()F
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/c;->getViewCenterY()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1}, Lcom/github/anastr/speedviewlib/a;->onDraw(Landroid/graphics/Canvas;)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getCurrentSpeed()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/c;->Q(F)F

    move-result p1

    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    const/high16 v0, 0x437a0000    # 250.0f

    .line 1
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v0

    float-to-int v0, v0

    .line 2
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 3
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 4
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 5
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v3, 0x40000000    # 2.0f

    if-ne v1, v3, :cond_0

    if-ne v2, v3, :cond_0

    .line 6
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_0
    if-ne v1, v3, :cond_1

    goto :goto_0

    :cond_1
    if-ne v2, v3, :cond_2

    move p1, p2

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    if-eqz v2, :cond_4

    :cond_3
    const/high16 v3, -0x80000000

    if-ne v1, v3, :cond_5

    if-ne v2, v3, :cond_5

    .line 7
    :cond_4
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_5
    if-ne v1, v3, :cond_6

    .line 8
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    .line 9
    :cond_6
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 10
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 11
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {p2}, Lcom/github/anastr/speedviewlib/c$a;->c()I

    move-result p2

    div-int p2, p1, p2

    .line 12
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c$a;->a()I

    move-result v0

    div-int/2addr p1, v0

    .line 13
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c$a;->h()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 14
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c$a;->c()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    .line 15
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->l0:I

    add-int/2addr p2, v0

    goto :goto_1

    .line 16
    :cond_7
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->l0:I

    add-int/2addr p1, v0

    .line 17
    :cond_8
    :goto_1
    invoke-virtual {p0, p2, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Lcom/github/anastr/speedviewlib/a;->onSizeChanged(IIII)V

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/c/c;->p()V

    .line 3
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/c;->U()V

    return-void
.end method

.method public final setBackgroundCircleColor(I)V
    .locals 1

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->f0:I

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->V:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setEndDegree(I)V
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    invoke-virtual {p0, v0, p1}, Lcom/github/anastr/speedviewlib/c;->T(II)V

    return-void
.end method

.method public setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V
    .locals 3

    const-string v0, "indicator"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    sget-object v0, Lcom/github/anastr/speedviewlib/e/c/c;->a:Lcom/github/anastr/speedviewlib/e/c/c$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, p0, p1}, Lcom/github/anastr/speedviewlib/e/c/c$a;->a(Landroid/content/Context;Lcom/github/anastr/speedviewlib/c;Lcom/github/anastr/speedviewlib/e/c/c$b;)Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    return-void
.end method

.method public final setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/github/anastr/speedviewlib/e/c/c<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "indicator"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {v0}, Ljava/util/Observable;->deleteObservers()V

    .line 2
    invoke-virtual {p1, p0}, Lcom/github/anastr/speedviewlib/e/c/c;->n(Lcom/github/anastr/speedviewlib/c;)Lcom/github/anastr/speedviewlib/e/c/c;

    .line 3
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {p1, p0}, Lcom/github/anastr/speedviewlib/e/c/c;->n(Lcom/github/anastr/speedviewlib/c;)Lcom/github/anastr/speedviewlib/e/c/c;

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setIndicatorLightColor(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->U:I

    return-void
.end method

.method protected final setInitTickPadding(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->o0:F

    return-void
.end method

.method public final setMarkColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public final setMarkHeight(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->e0:F

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setMarkStyle(Lcom/github/anastr/speedviewlib/e/b;)V
    .locals 1

    const-string v0, "markStyle"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/github/anastr/speedviewlib/e/b;->b:Lcom/github/anastr/speedviewlib/e/b;

    if-ne p1, v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 4
    :goto_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setMarkWidth(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->a0:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setMarksNumber(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->c0:I

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setMarksPadding(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->d0:F

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setOnPrintTickLabel(Le/t/c/p;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/t/c/p<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Float;",
            "+",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/c;->q0:Le/t/c/p;

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setSpeedometerMode(Lcom/github/anastr/speedviewlib/c$a;)V
    .locals 1

    const-string v0, "speedometerMode"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/c;->k0:Lcom/github/anastr/speedviewlib/c$a;

    .line 2
    sget-object v0, Lcom/github/anastr/speedviewlib/c$a;->b:Lcom/github/anastr/speedviewlib/c$a;

    if-eq p1, v0, :cond_0

    .line 3
    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/c$a;->f()I

    move-result v0

    iput v0, p0, Lcom/github/anastr/speedviewlib/c;->g0:I

    .line 4
    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/c$a;->d()I

    move-result p1

    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    .line 5
    :cond_0
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/c;->U()V

    .line 6
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->g()V

    .line 7
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/c;->Q(F)F

    move-result p1

    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->i0:F

    .line 8
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/c/c;->p()V

    .line 9
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 10
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 11
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    .line 12
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->C()V

    :cond_1
    return-void
.end method

.method public setSpeedometerWidth(F)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lcom/github/anastr/speedviewlib/a;->setSpeedometerWidth(F)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/c;->S:Lcom/github/anastr/speedviewlib/e/c/c;

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/c/c;->p()V

    :cond_0
    return-void
.end method

.method public final setStartDegree(I)V
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/c;->h0:I

    invoke-virtual {p0, p1, v0}, Lcom/github/anastr/speedviewlib/c;->T(II)V

    return-void
.end method

.method public final setTickNumber(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_3

    .line 1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-ne p1, v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    add-int/lit8 v3, p1, -0x1

    int-to-float v3, v3

    div-float/2addr v1, v3

    :goto_1
    if-ge v0, p1, :cond_2

    int-to-float v3, v0

    mul-float v3, v3, v1

    .line 2
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 3
    :cond_2
    invoke-virtual {p0, v2}, Lcom/github/anastr/speedviewlib/c;->setTicks(Ljava/util/ArrayList;)V

    return-void

    .line 4
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "tickNumber mustn\'t be negative"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public final setTickPadding(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/c;->p0:I

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setTickRotation(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/anastr/speedviewlib/c;->n0:Z

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setTicks(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ticks"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/c;->m0:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 3
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/c;->H()V

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setWithIndicatorLight(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/anastr/speedviewlib/c;->T:Z

    return-void
.end method

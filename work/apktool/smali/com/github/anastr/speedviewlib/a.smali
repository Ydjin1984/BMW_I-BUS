.class public abstract Lcom/github/anastr/speedviewlib/a;
.super Landroid/view/View;
.source "Gauge.kt"

# interfaces
.implements Ljava/util/Observer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/anastr/speedviewlib/a$a;
    }
.end annotation


# instance fields
.field private A:I

.field private final B:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/github/anastr/speedviewlib/e/a;",
            ">;"
        }
    .end annotation
.end field

.field private C:Lcom/github/anastr/speedviewlib/e/a;

.field private D:F

.field private E:Z

.field private F:Z

.field private G:F

.field private H:F

.field private I:Ljava/util/Locale;

.field private J:F

.field private K:F

.field private L:Lcom/github/anastr/speedviewlib/a$a;

.field private M:F

.field private N:F

.field private O:Z

.field private P:Landroid/graphics/Bitmap;

.field private Q:Landroid/graphics/Canvas;

.field private R:Le/t/c/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/t/c/l<",
            "-",
            "Ljava/lang/Float;",
            "+",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Landroid/graphics/Paint;

.field private c:Landroid/text/TextPaint;

.field private final d:Landroid/text/TextPaint;

.field private final e:Landroid/text/TextPaint;

.field private f:Ljava/lang/String;

.field private g:Z

.field private h:F

.field private i:F

.field private j:F

.field private k:I

.field private l:F

.field private m:Z

.field private n:F

.field private o:I

.field private p:Landroid/animation/ValueAnimator;

.field private q:Landroid/animation/ValueAnimator;

.field private r:Landroid/animation/ValueAnimator;

.field private s:Z

.field private t:Le/t/c/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/t/c/q<",
            "-",
            "Lcom/github/anastr/speedviewlib/a;",
            "-",
            "Ljava/lang/Boolean;",
            "-",
            "Ljava/lang/Boolean;",
            "Le/o;",
            ">;"
        }
    .end annotation
.end field

.field private u:Le/t/c/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/t/c/p<",
            "-",
            "Lcom/github/anastr/speedviewlib/e/a;",
            "-",
            "Lcom/github/anastr/speedviewlib/e/a;",
            "Le/o;",
            ">;"
        }
    .end annotation
.end field

.field private v:Landroid/animation/Animator$AnimatorListener;

.field private w:Landroid/graphics/Bitmap;

.field private final x:Landroid/graphics/Paint;

.field private y:I

.field private z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 2
    new-instance p3, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->b:Landroid/graphics/Paint;

    .line 3
    new-instance p3, Landroid/text/TextPaint;

    invoke-direct {p3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    .line 4
    new-instance p3, Landroid/text/TextPaint;

    invoke-direct {p3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    .line 5
    new-instance p3, Landroid/text/TextPaint;

    invoke-direct {p3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    const-string p3, "Km/h"

    .line 6
    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    .line 7
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->g:Z

    const/high16 p3, 0x42c80000    # 100.0f

    .line 8
    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->i:F

    .line 9
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    .line 10
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    const/high16 p3, 0x40800000    # 4.0f

    .line 11
    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->n:F

    const/16 p3, 0x3e8

    .line 12
    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->o:I

    .line 13
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    const-string v1, "Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888)"

    invoke-static {p3, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->w:Landroid/graphics/Bitmap;

    .line 14
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->x:Landroid/graphics/Paint;

    .line 15
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    const/high16 p3, 0x41f00000    # 30.0f

    .line 16
    invoke-virtual {p0, p3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->D:F

    .line 17
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p3

    const-string v2, "Locale.getDefault()"

    invoke-static {p3, v2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->I:Ljava/util/Locale;

    const p3, 0x3dcccccd    # 0.1f

    .line 18
    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->J:F

    .line 19
    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->K:F

    .line 20
    sget-object p3, Lcom/github/anastr/speedviewlib/a$a;->i:Lcom/github/anastr/speedviewlib/a$a;

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    const/high16 p3, 0x3f800000    # 1.0f

    .line 21
    invoke-virtual {p0, p3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    const/high16 p3, 0x41a00000    # 20.0f

    .line 22
    invoke-virtual {p0, p3}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result p3

    iput p3, p0, Lcom/github/anastr/speedviewlib/a;->N:F

    .line 23
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    invoke-static {p3, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    .line 24
    new-instance p3, Lcom/github/anastr/speedviewlib/a$e;

    invoke-direct {p3, p0}, Lcom/github/anastr/speedviewlib/a$e;-><init>(Lcom/github/anastr/speedviewlib/a;)V

    iput-object p3, p0, Lcom/github/anastr/speedviewlib/a;->R:Le/t/c/l;

    .line 25
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->t()V

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/github/anastr/speedviewlib/a;->u(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static synthetic A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V
    .locals 0

    if-nez p5, :cond_1

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const-wide/16 p2, 0x7d0

    .line 1
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/a;->z(IJ)V

    return-void

    .line 2
    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: speedPercentTo"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final E(IIII)V
    .locals 0

    .line 1
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    iget p2, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    mul-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->z:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    iget p2, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    mul-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->A:I

    return-void
.end method

.method private final F(Ljava/lang/String;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 2
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->O:Z

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->Q:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    iget v4, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    mul-float v4, v4, v1

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0, p1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->Q:Landroid/graphics/Canvas;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    iget-object v4, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->getTextSize()F

    move-result v4

    add-float/2addr v3, v4

    iget v4, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    mul-float v4, v4, v1

    add-float/2addr v3, v4

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 5
    :cond_1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->E:Z

    if-eqz v0, :cond_2

    .line 6
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextWidth()F

    move-result v2

    mul-float v2, v2, v1

    sub-float/2addr v0, v2

    .line 7
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    add-float/2addr v2, v0

    iget v3, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    add-float/2addr v2, v3

    goto :goto_0

    .line 8
    :cond_2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextWidth()F

    move-result v2

    mul-float v2, v2, v1

    sub-float v2, v0, v2

    .line 9
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, v2

    iget v3, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    add-float/2addr v0, v3

    .line 10
    :goto_0
    iget-object v3, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextHeight()F

    move-result v4

    mul-float v4, v4, v1

    add-float/2addr v3, v4

    .line 11
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->Q:Landroid/graphics/Canvas;

    if-eqz v1, :cond_3

    iget-object v4, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v1, p1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 12
    :cond_3
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->Q:Landroid/graphics/Canvas;

    if-eqz p1, :cond_4

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public static final synthetic a(Lcom/github/anastr/speedviewlib/a;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/github/anastr/speedviewlib/a;->s:Z

    return p0
.end method

.method public static final synthetic b(Lcom/github/anastr/speedviewlib/a;)Landroid/animation/ValueAnimator;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    if-nez p0, :cond_0

    const-string v0, "speedAnimator"

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic c(Lcom/github/anastr/speedviewlib/a;)Landroid/animation/ValueAnimator;
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    if-nez p0, :cond_0

    const-string v0, "trembleAnimator"

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic d(Lcom/github/anastr/speedviewlib/a;F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    return-void
.end method

.method public static final synthetic e(Lcom/github/anastr/speedviewlib/a;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->m:Z

    return-void
.end method

.method private final getSpeedUnitTextHeight()F
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->O:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    add-float/2addr v0, v1

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_0
    return v0
.end method

.method private final getSpeedUnitTextWidth()F
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->O:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    add-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method private final h()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->s:Z

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    const-string v1, "speedAnimator"

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->r:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_1

    const-string v1, "realSpeedAnimator"

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->s:Z

    return-void
.end method

.method private final i()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->s:Z

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    const-string v1, "trembleAnimator"

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->s:Z

    return-void
.end method

.method private final j()V
    .locals 3

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->J:F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v2

    if-gtz v2, :cond_0

    int-to-float v2, v1

    cmpg-float v0, v0, v2

    if-lez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v1, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "accelerate must be between (0, 1]"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final k()V
    .locals 3

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->K:F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v2

    if-gtz v2, :cond_0

    int-to-float v2, v1

    cmpg-float v0, v0, v2

    if-lez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v1, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "decelerate must be between (0, 1]"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final m()V
    .locals 4

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->n:F

    const/4 v1, 0x0

    int-to-float v2, v1

    const/4 v3, 0x1

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 2
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->o:I

    if-ltz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    if-eqz v1, :cond_2

    return-void

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "trembleDuration  can\'t be Negative"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "trembleDegree  can\'t be Negative"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final r()Lcom/github/anastr/speedviewlib/e/a;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    .line 2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/github/anastr/speedviewlib/e/a;

    .line 3
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/a;->l()F

    move-result v3

    mul-float v2, v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v3

    add-float/2addr v2, v3

    iget v3, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/a;->k()F

    move-result v3

    mul-float v2, v2, v3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v3

    add-float/2addr v2, v3

    iget v3, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_0

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private final s(F)F
    .locals 2

    const/16 v0, 0x64

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/high16 p1, 0x42c80000    # 100.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1

    const/4 p1, 0x0

    .line 1
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v1

    sub-float/2addr v0, v1

    mul-float p1, p1, v0

    const v0, 0x3c23d70a    # 0.01f

    mul-float p1, p1, v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    add-float/2addr p1, v0

    return p1
.end method

.method private final setSpeedTextPadding(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->N:F

    .line 2
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method private final setUnitSpeedInterval(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method private final t()V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    const-wide v1, 0xff000000L

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 4
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 5
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {p0, v1}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 6
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 7
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {p0, v1}, Lcom/github/anastr/speedviewlib/a;->p(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 8
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    new-instance v9, Lcom/github/anastr/speedviewlib/e/a;

    const-wide v1, 0xff00ff00L

    long-to-int v4, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedometerWidth()F

    move-result v5

    const/4 v2, 0x0

    const v3, 0x3f19999a    # 0.6f

    const/4 v6, 0x0

    const/16 v7, 0x10

    const/4 v8, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/github/anastr/speedviewlib/e/a;-><init>(FFIFLcom/github/anastr/speedviewlib/e/b;ILe/t/d/g;)V

    invoke-virtual {v9, p0}, Lcom/github/anastr/speedviewlib/e/a;->m(Lcom/github/anastr/speedviewlib/a;)Lcom/github/anastr/speedviewlib/e/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    new-instance v9, Lcom/github/anastr/speedviewlib/e/a;

    const-wide v1, 0xffffff00L

    long-to-int v4, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedometerWidth()F

    move-result v5

    const v2, 0x3f19999a    # 0.6f

    const v3, 0x3f5eb852    # 0.87f

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/github/anastr/speedviewlib/e/a;-><init>(FFIFLcom/github/anastr/speedviewlib/e/b;ILe/t/d/g;)V

    invoke-virtual {v9, p0}, Lcom/github/anastr/speedviewlib/e/a;->m(Lcom/github/anastr/speedviewlib/a;)Lcom/github/anastr/speedviewlib/e/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 10
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    new-instance v9, Lcom/github/anastr/speedviewlib/e/a;

    const-wide v1, 0xffff0000L

    long-to-int v4, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedometerWidth()F

    move-result v5

    const v2, 0x3f5eb852    # 0.87f

    const/high16 v3, 0x3f800000    # 1.0f

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/github/anastr/speedviewlib/e/a;-><init>(FFIFLcom/github/anastr/speedviewlib/e/b;ILe/t/d/g;)V

    invoke-virtual {v9, p0}, Lcom/github/anastr/speedviewlib/e/a;->m(Lcom/github/anastr/speedviewlib/a;)Lcom/github/anastr/speedviewlib/e/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    const/4 v0, 0x2

    new-array v1, v0, [F

    .line 12
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-string v2, "ValueAnimator.ofFloat(0f, 1f)"

    invoke-static {v1, v2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    new-array v1, v0, [F

    .line 13
    fill-array-data v1, :array_1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-static {v1, v2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    new-array v0, v0, [F

    .line 14
    fill-array-data v0, :array_2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-static {v0, v2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/github/anastr/speedviewlib/a;->r:Landroid/animation/ValueAnimator;

    .line 15
    new-instance v0, Lcom/github/anastr/speedviewlib/a$b;

    invoke-direct {v0, p0}, Lcom/github/anastr/speedviewlib/a$b;-><init>(Lcom/github/anastr/speedviewlib/a;)V

    iput-object v0, p0, Lcom/github/anastr/speedviewlib/a;->v:Landroid/animation/Animator$AnimatorListener;

    .line 16
    :cond_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->o()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final u(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 1
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/github/anastr/speedviewlib/b;->c:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 2
    sget v0, Lcom/github/anastr/speedviewlib/b;->f:I

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 3
    sget v0, Lcom/github/anastr/speedviewlib/b;->g:I

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setMinSpeed(F)V

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    iput v0, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    iput v0, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    .line 6
    sget v0, Lcom/github/anastr/speedviewlib/b;->n:I

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedometerWidth()F

    move-result v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedometerWidth(F)V

    .line 7
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    .line 8
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/github/anastr/speedviewlib/e/a;

    .line 9
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedometerWidth()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/github/anastr/speedviewlib/e/a;->o(F)V

    goto :goto_0

    .line 10
    :cond_1
    sget v0, Lcom/github/anastr/speedviewlib/b;->z:I

    iget-boolean v1, p0, Lcom/github/anastr/speedviewlib/a;->g:Z

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 11
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    sget v1, Lcom/github/anastr/speedviewlib/b;->o:I

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 12
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    sget v1, Lcom/github/anastr/speedviewlib/b;->q:I

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 13
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    sget v1, Lcom/github/anastr/speedviewlib/b;->h:I

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 14
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    sget v1, Lcom/github/anastr/speedviewlib/b;->l:I

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 15
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    sget v1, Lcom/github/anastr/speedviewlib/b;->w:I

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 16
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    sget v1, Lcom/github/anastr/speedviewlib/b;->x:I

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 17
    sget v0, Lcom/github/anastr/speedviewlib/b;->u:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 18
    :cond_2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    :goto_1
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    .line 19
    sget v0, Lcom/github/anastr/speedviewlib/b;->s:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->n:F

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setTrembleDegree(F)V

    .line 20
    sget v0, Lcom/github/anastr/speedviewlib/b;->t:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->o:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setTrembleDuration(I)V

    .line 21
    sget v0, Lcom/github/anastr/speedviewlib/b;->p:I

    iget-boolean v1, p0, Lcom/github/anastr/speedviewlib/a;->E:Z

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedometerTextRightToLeft(Z)V

    .line 22
    sget v0, Lcom/github/anastr/speedviewlib/b;->d:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->J:F

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setAccelerate(F)V

    .line 23
    sget v0, Lcom/github/anastr/speedviewlib/b;->e:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->K:F

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setDecelerate(F)V

    .line 24
    sget v0, Lcom/github/anastr/speedviewlib/b;->y:I

    iget-boolean v1, p0, Lcom/github/anastr/speedviewlib/a;->O:Z

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setUnitUnderSpeedText(Z)V

    .line 25
    sget v0, Lcom/github/anastr/speedviewlib/b;->v:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->M:F

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setUnitSpeedInterval(F)V

    .line 26
    sget v0, Lcom/github/anastr/speedviewlib/b;->j:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->N:F

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextPadding(F)V

    .line 27
    sget v0, Lcom/github/anastr/speedviewlib/b;->m:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 28
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-nez v1, :cond_3

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextTypeface(Landroid/graphics/Typeface;)V

    .line 30
    :cond_3
    sget v0, Lcom/github/anastr/speedviewlib/b;->r:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 31
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-nez v1, :cond_4

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a;->setTextTypeface(Landroid/graphics/Typeface;)V

    .line 33
    :cond_4
    sget p1, Lcom/github/anastr/speedviewlib/b;->k:I

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    if-eq p1, v0, :cond_5

    .line 34
    invoke-static {}, Lcom/github/anastr/speedviewlib/a$a;->values()[Lcom/github/anastr/speedviewlib/a$a;

    move-result-object v1

    aget-object p1, v1, p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextPosition(Lcom/github/anastr/speedviewlib/a$a;)V

    .line 35
    :cond_5
    sget p1, Lcom/github/anastr/speedviewlib/b;->i:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    if-nez p1, :cond_6

    .line 36
    new-instance p1, Lcom/github/anastr/speedviewlib/a$c;

    invoke-direct {p1, p0}, Lcom/github/anastr/speedviewlib/a$c;-><init>(Lcom/github/anastr/speedviewlib/a;)V

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextListener(Le/t/c/l;)V

    goto :goto_2

    :cond_6
    const/4 v0, 0x1

    if-ne p1, v0, :cond_7

    .line 37
    new-instance p1, Lcom/github/anastr/speedviewlib/a$d;

    invoke-direct {p1, p0}, Lcom/github/anastr/speedviewlib/a$d;-><init>(Lcom/github/anastr/speedviewlib/a;)V

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextListener(Le/t/c/l;)V

    .line 38
    :cond_7
    :goto_2
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 39
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->j()V

    .line 40
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->k()V

    .line 41
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->m()V

    return-void
.end method


# virtual methods
.method public final B(FJ)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result p1

    .line 2
    :cond_1
    :goto_0
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    cmpg-float v0, p1, v0

    if-nez v0, :cond_2

    return-void

    .line 3
    :cond_2
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    .line 4
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->m:Z

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->g()V

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 6
    iget v3, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    aput v3, v0, v2

    aput p1, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-string v0, "ValueAnimator.ofFloat(currentSpeed, newSpeed)"

    invoke-static {p1, v0}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    const-string v0, "speedAnimator"

    if-nez p1, :cond_4

    .line 7
    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_4
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 8
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_5

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 9
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_6

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_6
    new-instance p2, Lcom/github/anastr/speedviewlib/a$f;

    invoke-direct {p2, p0}, Lcom/github/anastr/speedviewlib/a$f;-><init>(Lcom/github/anastr/speedviewlib/a;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 10
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_7

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_7
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/a;->v:Landroid/animation/Animator$AnimatorListener;

    if-nez p2, :cond_8

    const-string p3, "animatorListener"

    invoke-static {p3}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_8
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 11
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->p:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_9

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_9
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method protected final C()V
    .locals 5

    .line 1
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->i()V

    .line 2
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->g:Z

    if-nez v0, :cond_0

    return-void

    .line 3
    :cond_0
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 4
    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->n:F

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v2

    mul-float v1, v1, v2

    invoke-virtual {v0}, Ljava/util/Random;->nextBoolean()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    int-to-float v0, v0

    mul-float v1, v1, v0

    .line 5
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v0

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    :goto_1
    sub-float v1, v0, v1

    goto :goto_2

    .line 6
    :cond_2
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v3

    cmpg-float v0, v0, v3

    if-gez v0, :cond_3

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    goto :goto_1

    :cond_3
    :goto_2
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v3, 0x0

    .line 7
    iget v4, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    aput v4, v0, v3

    iget v3, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    add-float/2addr v3, v1

    aput v3, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-string v1, "ValueAnimator.ofFloat(currentSpeed, speed + mad)"

    invoke-static {v0, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    const-string v1, "trembleAnimator"

    if-nez v0, :cond_4

    .line 8
    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_4
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 9
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_5

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_5
    iget v2, p0, Lcom/github/anastr/speedviewlib/a;->o:I

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 10
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_6

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_6
    new-instance v2, Lcom/github/anastr/speedviewlib/a$h;

    invoke-direct {v2, p0}, Lcom/github/anastr/speedviewlib/a$h;-><init>(Lcom/github/anastr/speedviewlib/a;)V

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 11
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_7

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_7
    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->v:Landroid/animation/Animator$AnimatorListener;

    if-nez v2, :cond_8

    const-string v3, "animatorListener"

    invoke-static {v3}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_8
    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 12
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_9

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_9
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method protected abstract D()V
.end method

.method public final f(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/github/anastr/speedviewlib/e/a;",
            ">;)V"
        }
    .end annotation

    const-string v0, "sections"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/github/anastr/speedviewlib/e/a;

    .line 2
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Lcom/github/anastr/speedviewlib/e/a;->m(Lcom/github/anastr/speedviewlib/a;)Lcom/github/anastr/speedviewlib/e/a;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->l(Lcom/github/anastr/speedviewlib/e/a;)V

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method protected final g()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->h()V

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->i()V

    return-void
.end method

.method public final getAccelerate()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->J:F

    return v0
.end method

.method protected final getBackgroundBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->w:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getCurrentIntSpeed()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->k:I

    return v0
.end method

.method public final getCurrentSection()Lcom/github/anastr/speedviewlib/e/a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->C:Lcom/github/anastr/speedviewlib/e/a;

    return-object v0
.end method

.method public final getCurrentSpeed()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    return v0
.end method

.method public final getDecelerate()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->K:F

    return v0
.end method

.method public final getHeightPa()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->A:I

    return v0
.end method

.method public final getLocale()Ljava/util/Locale;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->I:Ljava/util/Locale;

    return-object v0
.end method

.method public final getMaxSpeed()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->i:F

    return v0
.end method

.method public final getMinSpeed()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->h:F

    return v0
.end method

.method public final getOffsetSpeed()F
    .locals 3

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v2

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    return v0
.end method

.method public final getOnSectionChangeListener()Le/t/c/p;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Le/t/c/p<",
            "Lcom/github/anastr/speedviewlib/e/a;",
            "Lcom/github/anastr/speedviewlib/e/a;",
            "Le/o;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->u:Le/t/c/p;

    return-object v0
.end method

.method public final getOnSpeedChangeListener()Le/t/c/q;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Le/t/c/q<",
            "Lcom/github/anastr/speedviewlib/a;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            "Le/o;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->t:Le/t/c/q;

    return-object v0
.end method

.method public final getPadding()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    return v0
.end method

.method public final getPercentSpeed()F
    .locals 3

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v2

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    return v0
.end method

.method public final getSections()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/github/anastr/speedviewlib/e/a;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final getSpeed()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    return v0
.end method

.method protected final getSpeedText()Ljava/lang/CharSequence;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->R:Le/t/c/l;

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v0, v1}, Le/t/c/l;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final getSpeedTextColor()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    return v0
.end method

.method public final getSpeedTextListener()Le/t/c/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Le/t/c/l<",
            "Ljava/lang/Float;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->R:Le/t/c/l;

    return-object v0
.end method

.method public final getSpeedTextPosition()Lcom/github/anastr/speedviewlib/a$a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    return-object v0
.end method

.method public final getSpeedTextSize()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    return v0
.end method

.method public final getSpeedTextTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method protected final getSpeedUnitTextBounds()Landroid/graphics/RectF;
    .locals 5

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->z:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/a$a;->g()F

    move-result v1

    mul-float v0, v0, v1

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->G:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextWidth()F

    move-result v1

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/a$a;->f()F

    move-result v2

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->N:F

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/a$a;->c()I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    .line 3
    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->A:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/a$a;->h()F

    move-result v2

    mul-float v1, v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/a;->H:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 4
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextHeight()F

    move-result v2

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    invoke-virtual {v3}, Lcom/github/anastr/speedviewlib/a$a;->a()F

    move-result v3

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/github/anastr/speedviewlib/a;->N:F

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    invoke-virtual {v3}, Lcom/github/anastr/speedviewlib/a$a;->d()I

    move-result v3

    int-to-float v3, v3

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    .line 5
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextWidth()F

    move-result v3

    add-float/2addr v3, v0

    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextHeight()F

    move-result v4

    add-float/2addr v4, v1

    invoke-direct {v2, v0, v1, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v2
.end method

.method public final getSpeedometerTextRightToLeft()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->E:Z

    return v0
.end method

.method public getSpeedometerWidth()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->D:F

    return v0
.end method

.method public final getTextColor()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    return v0
.end method

.method protected final getTextPaint()Landroid/text/TextPaint;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    return-object v0
.end method

.method public final getTextSize()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    return v0
.end method

.method public final getTextTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method protected final getTranslatedDx()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->G:F

    return v0
.end method

.method protected final getTranslatedDy()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->H:F

    return v0
.end method

.method public final getTrembleDegree()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->n:F

    return v0
.end method

.method public final getTrembleDuration()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->o:I

    return v0
.end method

.method public final getUnit()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final getUnitTextColor()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    return v0
.end method

.method public final getUnitTextSize()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    return v0
.end method

.method public final getUnitUnderSpeedText()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->O:Z

    return v0
.end method

.method public final getViewSize()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public final getViewSizePa()I
    .locals 2

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->z:I

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->A:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public final getWidthPa()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->z:I

    return v0
.end method

.method public final getWithTremble()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->g:Z

    return v0
.end method

.method public isAttachedToWindow()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    return v0
.end method

.method public final l(Lcom/github/anastr/speedviewlib/e/a;)V
    .locals 7

    const-string v0, "section"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 2
    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/a;->l()F

    move-result v1

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/a;->k()F

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_7

    .line 3
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, -0x1

    invoke-static {v1, v2}, Le/p/h;->m(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/github/anastr/speedviewlib/e/a;

    const-string v2, "Section at index ("

    if-eqz v1, :cond_3

    .line 4
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/a;->k()F

    move-result v5

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/a;->l()F

    move-result v6

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_1

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/a;->k()F

    move-result v1

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/a;->k()F

    move-result v5

    cmpg-float v1, v1, v5

    if-gez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") is conflicted with previous section"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6
    :cond_3
    :goto_2
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    add-int/lit8 v5, v0, 0x1

    invoke-static {v1, v5}, Le/p/h;->m(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/github/anastr/speedviewlib/e/a;

    if-eqz v1, :cond_6

    .line 7
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/a;->l()F

    move-result v5

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/a;->k()F

    move-result v6

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_4

    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/a;->l()F

    move-result v1

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/e/a;->l()F

    move-result p1

    cmpl-float p1, v1, p1

    if-lez p1, :cond_4

    const/4 v3, 0x1

    :cond_4
    if-eqz v3, :cond_5

    goto :goto_3

    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") is conflicted with next section"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_3
    return-void

    .line 9
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "endOffset must be bigger than startOffset"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final n()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    .line 2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/github/anastr/speedviewlib/e/a;

    .line 3
    invoke-virtual {v1}, Lcom/github/anastr/speedviewlib/e/a;->j()V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->B:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method protected abstract o()V
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->D()V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->g()V

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->G:F

    iget v1, p0, Lcom/github/anastr/speedviewlib/a;->H:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->w:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->x:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 3
    iget p1, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    float-to-int p1, p1

    .line 4
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->k:I

    const/4 v1, 0x1

    if-eq p1, v0, :cond_5

    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->t:Le/t/c/q;

    if-eqz v0, :cond_5

    .line 5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    const/4 v3, 0x0

    if-lt v0, v2, :cond_1

    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->q:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    const-string v2, "trembleAnimator"

    invoke-static {v2}, Le/t/d/i;->r(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 6
    :goto_0
    iget v2, p0, Lcom/github/anastr/speedviewlib/a;->k:I

    if-le p1, v2, :cond_2

    const/4 v3, 0x1

    :cond_2
    if-eqz v3, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, -0x1

    .line 7
    :goto_1
    iget v4, p0, Lcom/github/anastr/speedviewlib/a;->k:I

    if-eq v4, p1, :cond_5

    add-int/2addr v4, v2

    .line 8
    iput v4, p0, Lcom/github/anastr/speedviewlib/a;->k:I

    .line 9
    iget-object v4, p0, Lcom/github/anastr/speedviewlib/a;->t:Le/t/c/q;

    if-nez v4, :cond_4

    invoke-static {}, Le/t/d/i;->n()V

    :cond_4
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v4, p0, v5, v6}, Le/t/c/q;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 10
    :cond_5
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->k:I

    .line 11
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->r()Lcom/github/anastr/speedviewlib/e/a;

    move-result-object p1

    .line 12
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->C:Lcom/github/anastr/speedviewlib/e/a;

    invoke-static {v0, p1}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v1

    if-eqz v0, :cond_6

    .line 13
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->C:Lcom/github/anastr/speedviewlib/e/a;

    invoke-virtual {p0, v0, p1}, Lcom/github/anastr/speedviewlib/a;->x(Lcom/github/anastr/speedviewlib/e/a;Lcom/github/anastr/speedviewlib/e/a;)V

    .line 14
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->C:Lcom/github/anastr/speedviewlib/e/a;

    :cond_6
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/github/anastr/speedviewlib/a;->setPadding(IIII)V

    .line 3
    iget p1, p0, Lcom/github/anastr/speedviewlib/a;->z:I

    if-lez p1, :cond_0

    iget p2, p0, Lcom/github/anastr/speedviewlib/a;->A:I

    if-lez p2, :cond_0

    .line 4
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string p2, "Bitmap.createBitmap(widt\u2026 Bitmap.Config.ARGB_8888)"

    invoke-static {p1, p2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    .line 5
    :cond_0
    new-instance p1, Landroid/graphics/Canvas;

    iget-object p2, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->Q:Landroid/graphics/Canvas;

    return-void
.end method

.method public final p(F)F
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "context.resources"

    invoke-static {v0, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    return p1
.end method

.method protected final q(Landroid/graphics/Canvas;)V
    .locals 6

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedUnitTextBounds()Landroid/graphics/RectF;

    move-result-object v0

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSpeedText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/github/anastr/speedviewlib/a;->F(Ljava/lang/String;)V

    .line 3
    iget-object v1, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v3, v3, v4

    sub-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float v3, v3, v4

    add-float/2addr v2, v3

    .line 4
    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/github/anastr/speedviewlib/a;->P:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v4

    sub-float/2addr v3, v5

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    mul-float v0, v0, v4

    add-float/2addr v3, v0

    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->b:Landroid/graphics/Paint;

    .line 5
    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final setAccelerate(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->J:F

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->j()V

    return-void
.end method

.method protected final setBackgroundBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->w:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final setDecelerate(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->K:F

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->k()V

    return-void
.end method

.method public final setLocale(Ljava/util/Locale;)V
    .locals 1

    const-string v0, "locale"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->I:Ljava/util/Locale;

    .line 2
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setMaxSpeed(F)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/github/anastr/speedviewlib/a;->y(FF)V

    return-void
.end method

.method public final setMinSpeed(F)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/github/anastr/speedviewlib/a;->y(FF)V

    return-void
.end method

.method public final setOnSectionChangeListener(Le/t/c/p;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/t/c/p<",
            "-",
            "Lcom/github/anastr/speedviewlib/e/a;",
            "-",
            "Lcom/github/anastr/speedviewlib/e/a;",
            "Le/o;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->u:Le/t/c/p;

    return-void
.end method

.method public final setOnSpeedChangeListener(Le/t/c/q;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/t/c/q<",
            "-",
            "Lcom/github/anastr/speedviewlib/a;",
            "-",
            "Ljava/lang/Boolean;",
            "-",
            "Ljava/lang/Boolean;",
            "Le/o;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->t:Le/t/c/q;

    return-void
.end method

.method public setPadding(IIII)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/github/anastr/speedviewlib/a;->E(IIII)V

    .line 2
    iget p1, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    invoke-super {p0, p1, p1, p1, p1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public setPaddingRelative(IIII)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/github/anastr/speedviewlib/a;->E(IIII)V

    .line 2
    iget p1, p0, Lcom/github/anastr/speedviewlib/a;->y:I

    invoke-super {p0, p1, p1, p1, p1}, Landroid/view/View;->setPaddingRelative(IIII)V

    return-void
.end method

.method public final setSpeedAt(F)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getMinSpeed()F

    move-result p1

    .line 2
    :cond_1
    :goto_0
    iget v0, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->m:Z

    .line 3
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    .line 4
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->l:F

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->g()V

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 7
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->C()V

    return-void
.end method

.method public final setSpeedTextColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 2
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setSpeedTextListener(Le/t/c/l;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/t/c/l<",
            "-",
            "Ljava/lang/Float;",
            "+",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    const-string v0, "speedTextFormat"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->R:Le/t/c/l;

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setSpeedTextPosition(Lcom/github/anastr/speedviewlib/a$a;)V
    .locals 1

    const-string v0, "speedTextPosition"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->L:Lcom/github/anastr/speedviewlib/a$a;

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setSpeedTextSize(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setSpeedTextTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 3
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setSpeedometerTextRightToLeft(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->E:Z

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public setSpeedometerWidth(F)V
    .locals 1

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->D:F

    .line 2
    new-instance v0, Lcom/github/anastr/speedviewlib/a$g;

    invoke-direct {v0, p1}, Lcom/github/anastr/speedviewlib/a$g;-><init>(F)V

    invoke-static {p0, v0}, Lcom/github/anastr/speedviewlib/f/a;->a(Lcom/github/anastr/speedviewlib/a;Le/t/c/l;)V

    .line 3
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    :cond_0
    return-void
.end method

.method public final setTextColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method protected final setTextPaint(Landroid/text/TextPaint;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    return-void
.end method

.method public final setTextSize(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setTextTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->c:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method protected final setTranslatedDx(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->G:F

    return-void
.end method

.method protected final setTranslatedDy(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->H:F

    return-void
.end method

.method public final setTrembleDegree(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->n:F

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->m()V

    return-void
.end method

.method public final setTrembleDuration(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->o:I

    .line 2
    invoke-direct {p0}, Lcom/github/anastr/speedviewlib/a;->m()V

    return-void
.end method

.method public final setUnit(Ljava/lang/String;)V
    .locals 1

    const-string v0, "unit"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a;->f:Ljava/lang/String;

    .line 2
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setUnitTextColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 2
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setUnitTextSize(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setUnitUnderSpeedText(Z)V
    .locals 1

    .line 1
    iput-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->O:Z

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 3
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->d:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 5
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a;->e:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 6
    :goto_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final setWithTremble(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->g:Z

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->C()V

    return-void
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    return-void
.end method

.method public final v()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->D()V

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void
.end method

.method public final w()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/github/anastr/speedviewlib/a;->m:Z

    return v0
.end method

.method protected final x(Lcom/github/anastr/speedviewlib/e/a;Lcom/github/anastr/speedviewlib/e/a;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a;->u:Le/t/c/p;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Le/t/c/p;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le/o;

    :cond_0
    return-void
.end method

.method public final y(FF)V
    .locals 1

    cmpg-float v0, p1, p2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->g()V

    .line 2
    iput p1, p0, Lcom/github/anastr/speedviewlib/a;->h:F

    .line 3
    iput p2, p0, Lcom/github/anastr/speedviewlib/a;->i:F

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->v()V

    .line 5
    iget-boolean p1, p0, Lcom/github/anastr/speedviewlib/a;->F:Z

    if-eqz p1, :cond_1

    .line 6
    iget p1, p0, Lcom/github/anastr/speedviewlib/a;->j:F

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a;->setSpeedAt(F)V

    :cond_1
    return-void

    .line 7
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "minSpeed must be smaller than maxSpeed !!"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final z(IJ)V
    .locals 0

    int-to-float p1, p1

    .line 1
    invoke-direct {p0, p1}, Lcom/github/anastr/speedviewlib/a;->s(F)F

    move-result p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/a;->B(FJ)V

    return-void
.end method

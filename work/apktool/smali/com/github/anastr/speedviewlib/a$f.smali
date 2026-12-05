.class final Lcom/github/anastr/speedviewlib/a$f;
.super Ljava/lang/Object;
.source "Gauge.kt"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/anastr/speedviewlib/a;->B(FJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/github/anastr/speedviewlib/a;


# direct methods
.method constructor <init>(Lcom/github/anastr/speedviewlib/a;)V
    .locals 0

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a$f;->a:Lcom/github/anastr/speedviewlib/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a$f;->a:Lcom/github/anastr/speedviewlib/a;

    invoke-static {p1}, Lcom/github/anastr/speedviewlib/a;->b(Lcom/github/anastr/speedviewlib/a;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {p1, v0}, Lcom/github/anastr/speedviewlib/a;->d(Lcom/github/anastr/speedviewlib/a;F)V

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a$f;->a:Lcom/github/anastr/speedviewlib/a;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    return-void

    .line 3
    :cond_0
    new-instance p1, Le/l;

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-direct {p1, v0}, Le/l;-><init>(Ljava/lang/String;)V

    throw p1
.end method

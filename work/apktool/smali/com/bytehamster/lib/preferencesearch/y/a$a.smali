.class final Lcom/bytehamster/lib/preferencesearch/y/a$a;
.super Ljava/lang/Object;
.source "AnimationUtils.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytehamster/lib/preferencesearch/y/a;->c(Landroid/content/Context;Landroid/view/View;Lcom/bytehamster/lib/preferencesearch/y/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lcom/bytehamster/lib/preferencesearch/y/b;

.field final synthetic c:Landroid/content/Context;

.field final synthetic d:I

.field final synthetic e:I


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/bytehamster/lib/preferencesearch/y/b;Landroid/content/Context;II)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->a:Landroid/view/View;

    iput-object p2, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->b:Lcom/bytehamster/lib/preferencesearch/y/b;

    iput-object p3, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->c:Landroid/content/Context;

    iput p4, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->d:I

    iput p5, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 1
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->a:Landroid/view/View;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 3
    iget-object p2, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->b:Lcom/bytehamster/lib/preferencesearch/y/b;

    invoke-virtual {p2}, Lcom/bytehamster/lib/preferencesearch/y/b;->j()I

    move-result p2

    .line 4
    iget-object p3, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->b:Lcom/bytehamster/lib/preferencesearch/y/b;

    invoke-virtual {p3}, Lcom/bytehamster/lib/preferencesearch/y/b;->k()I

    move-result p3

    .line 5
    iget-object p4, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->b:Lcom/bytehamster/lib/preferencesearch/y/b;

    invoke-virtual {p4}, Lcom/bytehamster/lib/preferencesearch/y/b;->n()I

    move-result p4

    .line 6
    iget-object p5, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->b:Lcom/bytehamster/lib/preferencesearch/y/b;

    invoke-virtual {p5}, Lcom/bytehamster/lib/preferencesearch/y/b;->m()I

    move-result p5

    .line 7
    iget-object p6, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->c:Landroid/content/Context;

    invoke-virtual {p6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p6

    const p7, 0x10e0002

    invoke-virtual {p6, p7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p6

    mul-int p4, p4, p4

    mul-int p5, p5, p5

    add-int/2addr p4, p5

    int-to-double p4, p4

    .line 8
    invoke-static {p4, p5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p4

    double-to-float p4, p4

    const/4 p5, 0x0

    .line 9
    invoke-static {p1, p2, p3, p5, p4}, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;

    move-result-object p1

    int-to-long p2, p6

    invoke-virtual {p1, p2, p3}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move-result-object p1

    .line 10
    new-instance p2, Lb/m/a/a/b;

    invoke-direct {p2}, Lb/m/a/a/b;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 11
    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    .line 12
    iget-object p1, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->a:Landroid/view/View;

    iget p2, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->d:I

    iget p3, p0, Lcom/bytehamster/lib/preferencesearch/y/a$a;->e:I

    invoke-static {p1, p2, p3, p6}, Lcom/bytehamster/lib/preferencesearch/y/a;->a(Landroid/view/View;III)V

    return-void
.end method

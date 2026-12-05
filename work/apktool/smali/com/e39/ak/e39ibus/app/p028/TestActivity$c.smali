.class Lcom/e39/ak/e39ibus/app/p028/TestActivity$c;
.super Ljava/lang/Object;
.source "TestActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/TestActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/TestActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/TestActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$c;->b:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$c;->b:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->j:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$c;->b:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->j:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x45e10000    # 7200.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->rotationBy(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x4e20

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$c;->b:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/c;->p()V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$c;->b:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->d:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$c;->b:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120452

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e3ba638230125L    # 3.7104161887946776E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->d(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

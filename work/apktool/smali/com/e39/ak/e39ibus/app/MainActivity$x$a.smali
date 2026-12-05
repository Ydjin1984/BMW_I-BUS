.class Lcom/e39/ak/e39ibus/app/MainActivity$x$a;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$x;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$x;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$x;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$x$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$x$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$x;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/MainActivity$x;->d:Lcom/e39/ak/e39ibus/app/v0;

    iget p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity$x;->c:I

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/v0;->c(I)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$x$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$x;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity$x;->e:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$x$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$x;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity$x;->e:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/MainActivity$x$a$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$x$a$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$x$a;)V

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    :cond_0
    return-void
.end method

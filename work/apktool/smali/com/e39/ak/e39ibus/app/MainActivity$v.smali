.class Lcom/e39/ak/e39ibus/app/MainActivity$v;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;->x0(Ljava/lang/String;Landroid/widget/ImageView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v0;

.field final synthetic c:I

.field final synthetic d:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/v0;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$v;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$v;->b:Lcom/e39/ak/e39ibus/app/v0;

    iput p3, p0, Lcom/e39/ak/e39ibus/app/MainActivity$v;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$v;->b:Lcom/e39/ak/e39ibus/app/v0;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$v;->c:I

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/v0;->c(I)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$v;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$v;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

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

    new-instance v0, Lcom/e39/ak/e39ibus/app/MainActivity$v$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$v$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$v;)V

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    :cond_0
    return-void
.end method

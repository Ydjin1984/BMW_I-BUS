.class Lcom/e39/ak/e39ibus/app/MainActivity$w$a;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$w;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/MainActivity$w;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$w;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$w$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity$w;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$w$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity$w;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity$w;->d:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.class Landroidx/appcompat/app/h$k$a;
.super Lb/g/l/h0;
.source "AppCompatDelegateImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/appcompat/app/h$k;->d(Lb/a/o/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/appcompat/app/h$k;


# direct methods
.method constructor <init>(Landroidx/appcompat/app/h$k;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/appcompat/app/h$k$a;->a:Landroidx/appcompat/app/h$k;

    invoke-direct {p0}, Lb/g/l/h0;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Landroidx/appcompat/app/h$k$a;->a:Landroidx/appcompat/app/h$k;

    iget-object p1, p1, Landroidx/appcompat/app/h$k;->b:Landroidx/appcompat/app/h;

    iget-object p1, p1, Landroidx/appcompat/app/h;->w:Landroidx/appcompat/widget/ActionBarContextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 2
    iget-object p1, p0, Landroidx/appcompat/app/h$k$a;->a:Landroidx/appcompat/app/h$k;

    iget-object p1, p1, Landroidx/appcompat/app/h$k;->b:Landroidx/appcompat/app/h;

    iget-object v0, p1, Landroidx/appcompat/app/h;->x:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p1, Landroidx/appcompat/app/h;->w:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_1

    .line 5
    iget-object p1, p0, Landroidx/appcompat/app/h$k$a;->a:Landroidx/appcompat/app/h$k;

    iget-object p1, p1, Landroidx/appcompat/app/h$k;->b:Landroidx/appcompat/app/h;

    iget-object p1, p1, Landroidx/appcompat/app/h;->w:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lb/g/l/b0;->n0(Landroid/view/View;)V

    .line 6
    :cond_1
    :goto_0
    iget-object p1, p0, Landroidx/appcompat/app/h$k$a;->a:Landroidx/appcompat/app/h$k;

    iget-object p1, p1, Landroidx/appcompat/app/h$k;->b:Landroidx/appcompat/app/h;

    iget-object p1, p1, Landroidx/appcompat/app/h;->w:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarContextView;->k()V

    .line 7
    iget-object p1, p0, Landroidx/appcompat/app/h$k$a;->a:Landroidx/appcompat/app/h$k;

    iget-object p1, p1, Landroidx/appcompat/app/h$k;->b:Landroidx/appcompat/app/h;

    iget-object p1, p1, Landroidx/appcompat/app/h;->z:Lb/g/l/f0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lb/g/l/f0;->g(Lb/g/l/g0;)Lb/g/l/f0;

    .line 8
    iget-object p1, p0, Landroidx/appcompat/app/h$k$a;->a:Landroidx/appcompat/app/h$k;

    iget-object p1, p1, Landroidx/appcompat/app/h$k;->b:Landroidx/appcompat/app/h;

    iput-object v0, p1, Landroidx/appcompat/app/h;->z:Lb/g/l/f0;

    .line 9
    iget-object p1, p1, Landroidx/appcompat/app/h;->C:Landroid/view/ViewGroup;

    invoke-static {p1}, Lb/g/l/b0;->n0(Landroid/view/View;)V

    return-void
.end method

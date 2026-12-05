.class Lcom/e39/ak/e39ibus/app/j2/a$q$b$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$q$b;->onAnimationEnd(Landroid/view/animation/Animation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/a$q$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$q$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$q$b$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$q$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 3

    const/4 p1, 0x0

    .line 1
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/k2;->m:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$q$b$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$q$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$q$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$q;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$q;->b:Landroid/view/View;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/k2;->a(Landroid/view/View;)V

    .line 3
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1$n;->d(I)V

    .line 4
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1$n;->a(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$q$b$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$q$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$q$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$q;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$q;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->f2:Lcom/e39/ak/e39ibus/app/s0;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$q$b$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$q$b;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$q$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$q;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$q;->b:Landroid/view/View;

    invoke-virtual {v1, v0, v2, p1}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$q$b$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$q$b;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a$q$b;->b:Landroid/view/ViewGroup;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a$q$b;->c:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

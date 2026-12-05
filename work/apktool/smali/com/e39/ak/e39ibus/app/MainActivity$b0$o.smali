.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$o;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$b0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$o;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/k2;->a(Landroid/view/View;)V

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090491

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    .line 3
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->Q0:Z

    if-nez v1, :cond_1

    .line 4
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->O0:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->N0:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 5
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 6
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

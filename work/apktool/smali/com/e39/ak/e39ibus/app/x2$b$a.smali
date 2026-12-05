.class Lcom/e39/ak/e39ibus/app/x2$b$a;
.super Ljava/lang/Object;
.source "TabFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/x2$b;->c(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/x2$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/x2$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b$a;->b:Lcom/e39/ak/e39ibus/app/x2$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/k2;->a(Landroid/view/View;)V

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/s0;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/s0;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/x2$b$a;->b:Lcom/e39/ak/e39ibus/app/x2$b;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/x2$b;->a:Lcom/e39/ak/e39ibus/app/x2;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    sget-object v2, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V

    return-void
.end method

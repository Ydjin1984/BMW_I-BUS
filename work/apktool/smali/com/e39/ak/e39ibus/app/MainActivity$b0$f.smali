.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$f;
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
.field final synthetic b:Landroidx/fragment/app/Fragment;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$f;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$f;->b:Landroidx/fragment/app/Fragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/ActivityA;->s:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/ActivityE;->b:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->b:Z

    if-nez v0, :cond_0

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    if-nez v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$f;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->n0()V

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$f;->b:Landroidx/fragment/app/Fragment;

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-nez v0, :cond_1

    .line 5
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    const v1, 0x7f090178

    .line 6
    new-instance v2, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    .line 7
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    sget v1, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    goto :goto_0

    .line 8
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    sget v1, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :goto_0
    const/4 v0, 0x1

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    return-void
.end method

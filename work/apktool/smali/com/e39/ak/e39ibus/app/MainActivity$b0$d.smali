.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$d;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$d;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$d;->b:Landroidx/fragment/app/Fragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$d;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->n0()V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$d;->b:Landroidx/fragment/app/Fragment;

    if-nez v0, :cond_1

    .line 4
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    const v1, 0x7f090178

    .line 5
    new-instance v2, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    sget v1, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    goto :goto_0

    .line 7
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    sget v1, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

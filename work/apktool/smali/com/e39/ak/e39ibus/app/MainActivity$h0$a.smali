.class Lcom/e39/ak/e39ibus/app/MainActivity$h0$a;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$h0;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$h0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$h0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$h0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5ee99238230125L    # 3.793794972001204E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 2
    :goto_0
    :try_start_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    const/4 v2, 0x1

    const v3, 0x7f0904b1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/e39/ak/e39ibus/app/j2/a;

    .line 4
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 5
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a;->f2:Lcom/e39/ak/e39ibus/app/s0;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$h0;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/MainActivity$h0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v4, v5, v1, v2}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V

    .line 6
    :cond_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    sget v4, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v1, v4, :cond_1

    if-eqz v0, :cond_1

    .line 7
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    sget v1, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-static {v3, v1}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/j2/e;

    .line 8
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 9
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->m0:Lcom/e39/ak/e39ibus/app/s0;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h0$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$h0;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/MainActivity$h0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v3, v0, v2}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 10
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method

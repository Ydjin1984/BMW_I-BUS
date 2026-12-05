.class Lcom/e39/ak/e39ibus/app/j2/a$h0;
.super Landroid/content/BroadcastReceiver;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 1
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e0a9a38230125L    # 3.6869029374708715E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    if-nez p1, :cond_0

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/j2/a$h0$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$h0;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 6
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e097138230125L    # 3.686346754319934E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-wide v0, 0x2d5e094f38230125L    # 3.6862830835215103E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 8
    sget-object p1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    if-nez p1, :cond_1

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$h0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/a$h0$b;

    invoke-direct {v0, p0, p2}, Lcom/e39/ak/e39ibus/app/j2/a$h0$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$h0;Landroid/content/Intent;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 10
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

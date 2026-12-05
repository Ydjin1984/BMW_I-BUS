.class Lcom/e39/ak/e39ibus/app/j2/e$d;
.super Landroid/os/CountDownTimer;
.source "PDC.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e;JJ)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$d;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 5

    const-string v0, "PDCTIMER"

    const-string v1, "finish"

    .line 1
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 2
    :try_start_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "android:switcher:2131297457:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v1

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e$d;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    if-eqz v3, :cond_0

    .line 4
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f120361

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 5
    :cond_0
    sget-object v2, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    sget v3, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v2, v3, :cond_4

    if-eqz v1, :cond_4

    .line 6
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    if-eqz v1, :cond_4

    .line 7
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->r:Z

    if-eqz v1, :cond_3

    .line 8
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 9
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/4 v3, 0x1

    if-lt v1, v2, :cond_1

    .line 10
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$d;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-nez v1, :cond_2

    .line 11
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$d;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    goto :goto_0

    .line 12
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$d;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    .line 13
    :cond_2
    :goto_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->r:Z

    goto :goto_1

    .line 14
    :cond_3
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 15
    :cond_4
    :goto_1
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    if-eqz v1, :cond_5

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    if-eqz v1, :cond_5

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->y:Z

    if-eqz v1, :cond_5

    .line 16
    new-instance v1, Landroid/content/Intent;

    const-string v2, "VOLUMEUP"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 17
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e$d;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v2

    invoke-virtual {v2, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    .line 18
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 19
    :cond_5
    :goto_2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 20
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

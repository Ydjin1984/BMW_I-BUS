.class Lcom/e39/ak/e39ibus/app/j2/e$e;
.super Landroid/content/BroadcastReceiver;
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
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 1
    sget-object p1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    sget v0, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne p1, v0, :cond_2

    .line 2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.e39.ak.e39ibus.app.NEW_PDC_DATA"

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "VolumeLevel"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/e;->U1([II)V

    .line 4
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.e39.ak.e39ibus.app.NEW_DOOR_DATA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e$e$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/j2/e$e$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/e$e;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.e39.ak.e39ibus.app.NEW_LIGHT_DATA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;

    invoke-direct {v0, p0, p2}, Lcom/e39/ak/e39ibus/app/j2/e$e$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/e$e;Landroid/content/Intent;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

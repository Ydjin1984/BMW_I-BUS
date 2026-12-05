.class Lcom/e39/ak/e39ibus/app/z2$b;
.super Ljava/lang/Object;
.source "TabFragmentVehicleInfo.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$j;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/z2;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/e39/ak/e39ibus/app/z2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/z2;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z2$b;->b:Lcom/e39/ak/e39ibus/app/z2;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/z2$b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(IFI)V
    .locals 0

    return-void
.end method

.method public b(I)V
    .locals 0

    return-void
.end method

.method public c(I)V
    .locals 3

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/z2$b;->a:I

    if-ne p1, v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "android:switcher:2131297457:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 3
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    iget v2, p0, Lcom/e39/ak/e39ibus/app/z2$b;->a:I

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_0

    .line 4
    sget-object v0, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    const v1, 0x7f0904b1

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/z2;->T1(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/r1/d;

    .line 5
    :try_start_0
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 6
    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/r1/d;->c0:Z

    .line 7
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/d;->d0:Lcom/e39/ak/e39ibus/app/r1/d$c;

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    .line 8
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->d0:Lcom/e39/ak/e39ibus/app/r1/d$c;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 9
    iget p1, p0, Lcom/e39/ak/e39ibus/app/z2$b;->a:I

    if-eq p1, v0, :cond_1

    const/4 p1, 0x6

    new-array p1, p1, [I

    .line 10
    fill-array-data p1, :array_0

    .line 11
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_1
    return-void

    :array_0
    .array-data 4
        0x80
        0x4
        0xff
        0x57
        0x1
        0x2d
    .end array-data
.end method

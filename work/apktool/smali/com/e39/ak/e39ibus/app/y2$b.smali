.class Lcom/e39/ak/e39ibus/app/y2$b;
.super Ljava/lang/Object;
.source "TabFragmentDSP.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$j;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/y2;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/y2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/y2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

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
    .locals 5

    .line 1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(I)V

    .line 2
    sput p1, Lcom/e39/ak/e39ibus/app/y2;->g0:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    .line 3
    :cond_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    const v1, 0x7f0904b1

    invoke-static {v1, v0}, Lcom/e39/ak/e39ibus/app/y2;->T1(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/e39/ak/e39ibus/app/f1/b/b;

    const/4 v1, 0x0

    .line 4
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/f1/b/b;->c0:Z

    .line 5
    iget-object v2, p1, Lcom/e39/ak/e39ibus/app/f1/b/b;->d0:Landroid/widget/SeekBar;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/y2;->h0:Landroid/content/SharedPreferences;

    const-string v4, "room"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 6
    iget-object v2, p1, Lcom/e39/ak/e39ibus/app/f1/b/b;->e0:Landroid/widget/SeekBar;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/y2;->h0:Landroid/content/SharedPreferences;

    const-string v4, "echo"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y2;->h0:Landroid/content/SharedPreferences;

    const-string v2, "DSP-Memo"

    const-string v3, "Speicher 1"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120094

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 9
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/f1/b/b;->U1()V

    .line 10
    :cond_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12016a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 11
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/f1/b/b;->U1()V

    .line 12
    :cond_2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12006a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 13
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/f1/b/b;->U1()V

    .line 14
    :cond_3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12052f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 15
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/f1/b/b;->V1()V

    .line 16
    :cond_4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120530

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 17
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/f1/b/b;->V1()V

    .line 18
    :cond_5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/y2$b;->a:Lcom/e39/ak/e39ibus/app/y2;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120531

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 19
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/f1/b/b;->V1()V

    .line 20
    :cond_6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/f1/b/b;->c0:Z

    :goto_0
    return-void
.end method

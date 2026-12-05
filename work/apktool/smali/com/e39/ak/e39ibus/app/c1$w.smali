.class Lcom/e39/ak/e39ibus/app/c1$w;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/view/View;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->b:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->b:Landroid/view/View;

    const p4, 0x7f09015a

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    .line 2
    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p4, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p3

    const/4 p4, 0x0

    const/4 p5, -0x1

    sparse-switch p3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p3, "LCM/LSZ"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p5, 0x3

    goto :goto_0

    :sswitch_1
    const-string p3, "PDC"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p5, 0x2

    goto :goto_0

    :sswitch_2
    const-string p3, "DSP"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p5, 0x1

    goto :goto_0

    :sswitch_3
    const-string p3, "GM"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p5, 0x0

    :goto_0
    const/4 p1, 0x0

    const/4 p3, 0x4

    packed-switch p5, :pswitch_data_0

    .line 4
    invoke-virtual {p2}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    goto/16 :goto_1

    .line 8
    :pswitch_0
    invoke-virtual {p2}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 9
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/b1/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p5, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    .line 10
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p5}, Landroidx/fragment/app/Fragment;->G()Landroid/view/LayoutInflater;

    move-result-object p5

    const v0, 0x7f0c004a

    invoke-virtual {p5, v0, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 11
    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 12
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/c1;->h2(Landroid/view/View;)V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/c1;->e2()V

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 18
    new-instance p1, Lcom/e39/ak/e39ibus/app/i1;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p3, p2, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p3, p2}, Lcom/e39/ak/e39ibus/app/i1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_1

    .line 19
    :pswitch_1
    invoke-virtual {p2}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 20
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    new-instance v0, Lcom/e39/ak/e39ibus/app/m2;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/m2;-><init>(Landroid/content/Context;)V

    iput-object v0, p5, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    .line 21
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p5}, Landroidx/fragment/app/Fragment;->G()Landroid/view/LayoutInflater;

    move-result-object p5

    const v0, 0x7f0c004c

    invoke-virtual {p5, v0, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 22
    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 23
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/c1;->j2(Landroid/view/View;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 28
    new-instance p1, Lcom/e39/ak/e39ibus/app/i1;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p3, p2, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p3, p2}, Lcom/e39/ak/e39ibus/app/i1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_1

    .line 29
    :pswitch_2
    invoke-virtual {p2}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 30
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/b1/f;-><init>(Landroid/content/Context;)V

    iput-object v0, p5, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    .line 31
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p5}, Landroidx/fragment/app/Fragment;->G()Landroid/view/LayoutInflater;

    move-result-object p5

    const v0, 0x7f0c0049

    invoke-virtual {p5, v0, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 32
    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 33
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/c1;->a2(Landroid/view/View;)V

    .line 34
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iput-object p1, p2, Lcom/e39/ak/e39ibus/app/c1;->t0:Landroid/view/View;

    .line 35
    iget-object p1, p2, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 36
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 37
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 38
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 39
    new-instance p1, Lcom/e39/ak/e39ibus/app/i1;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p3, p2, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p3, p2}, Lcom/e39/ak/e39ibus/app/i1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_1

    .line 40
    :pswitch_3
    invoke-virtual {p2}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 41
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/b;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/b1/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p5, Lcom/e39/ak/e39ibus/app/c1;->x0:Lcom/e39/ak/e39ibus/app/b1/b;

    .line 42
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p5}, Landroidx/fragment/app/Fragment;->G()Landroid/view/LayoutInflater;

    move-result-object p5

    const v0, 0x7f0c0048

    invoke-virtual {p5, v0, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 43
    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iput-object p1, p5, Lcom/e39/ak/e39ibus/app/c1;->t0:Landroid/view/View;

    .line 44
    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 45
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/c1$w;->b:Landroid/view/View;

    const v0, 0x7f0903b2

    invoke-virtual {p5, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/ScrollView;

    iput-object p5, p2, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    .line 46
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    const p5, 0x7f09001e

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    iput-object p5, p2, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    .line 47
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    const p5, 0x7f090438

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p2, Lcom/e39/ak/e39ibus/app/c1;->t1:Landroid/widget/TextView;

    .line 48
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 49
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 50
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    new-instance p2, Lcom/e39/ak/e39ibus/app/c1$w$a;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/c1$w$a;-><init>(Lcom/e39/ak/e39ibus/app/c1$w;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 51
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 52
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 53
    new-instance p1, Lcom/e39/ak/e39ibus/app/i1;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p3, p2, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p3, p2}, Lcom/e39/ak/e39ibus/app/i1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 54
    :goto_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/c1;->X1()V

    .line 55
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$w;->c:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/c1;->T1()V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x8e6 -> :sswitch_3
        0x109a1 -> :sswitch_2
        0x134cf -> :sswitch_1
        0x2b01dfda -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

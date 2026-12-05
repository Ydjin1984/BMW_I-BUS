.class Lcom/e39/ak/e39ibus/app/v1$g;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->t2([Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[Z

.field final synthetic c:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;[Z)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060069

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->s1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->t1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->X0:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->Y0:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 9
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->a1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 11
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->Z0:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 13
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_4

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->b1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 15
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x5

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_5

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->c1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 17
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_6

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->e1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 19
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/4 v1, 0x7

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_7

    .line 20
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->d1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 21
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x8

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_8

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->h1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 23
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x9

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_9

    .line 24
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->i1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 25
    :cond_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0xa

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_a

    .line 26
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->f1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 27
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0xb

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_b

    .line 28
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->g1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 29
    :cond_b
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0xc

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_c

    .line 30
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->j1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 31
    :cond_c
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0xd

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_d

    .line 32
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->k1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 33
    :cond_d
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0xe

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_e

    .line 34
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->m1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 35
    :cond_e
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0xf

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_f

    .line 36
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->l1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 37
    :cond_f
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x10

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_10

    .line 38
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->o1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 39
    :cond_10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x11

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_11

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->n1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 41
    :cond_11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x12

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_12

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->p1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 43
    :cond_12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x13

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_13

    .line 44
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->r1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 45
    :cond_13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x14

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_14

    .line 46
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->q1:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 47
    :cond_14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$g;->b:[Z

    const/16 v1, 0x15

    aget-boolean v1, v0, v1

    const/16 v1, 0x16

    .line 48
    aget-boolean v0, v0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 49
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

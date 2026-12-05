.class public Lcom/e39/ak/e39ibus/app/r1/d;
.super Landroidx/fragment/app/Fragment;
.source "LightsInfoFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/r1/d$c;
    }
.end annotation


# instance fields
.field public c0:Z

.field public d0:Lcom/e39/ak/e39ibus/app/r1/d$c;

.field e0:Lcom/e39/ak/e39ibus/app/r1/e;

.field f0:Lcom/e39/ak/e39ibus/app/r1/e;

.field g0:Landroid/widget/TextView;

.field h0:Landroid/widget/TextView;

.field i0:Landroid/widget/TextView;

.field j0:Landroid/widget/TextView;

.field k0:Landroid/widget/TextView;

.field l0:Landroid/widget/TextView;

.field m0:Landroid/widget/ImageView;

.field n0:Landroid/content/SharedPreferences;

.field o0:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/d;->c0:Z

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/d$c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/r1/d$c;-><init>(Lcom/e39/ak/e39ibus/app/r1/d;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d;->d0:Lcom/e39/ak/e39ibus/app/r1/d$c;

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/d$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/r1/d$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/d;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d;->o0:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method public L0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-wide v0, 0x2d5ed15738230125L    # 3.7821787966299415E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ed14838230125L    # 3.7821507065718134E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/d;->o0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/d;->c0:Z

    return-void
.end method

.method public Q0()V
    .locals 5

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-wide v0, 0x2d5ed28c38230125L    # 3.7827574518273815E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ed28138230125L    # 3.782736852451421E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/d;->o0:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-wide v3, 0x2d5ed17938230125L    # 3.7822424674283653E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method T1()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v0

    add-int/lit8 v1, v0, -0x2

    .line 2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->g0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/r1/d;->Y1(Landroid/widget/TextView;I)V

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->h0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/r1/d;->Y1(Landroid/widget/TextView;I)V

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->i0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/r1/d;->Y1(Landroid/widget/TextView;I)V

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->l0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/r1/d;->Y1(Landroid/widget/TextView;I)V

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->j0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v1}, Lcom/e39/ak/e39ibus/app/r1/d;->Y1(Landroid/widget/TextView;I)V

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->k0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v1}, Lcom/e39/ak/e39ibus/app/r1/d;->Y1(Landroid/widget/TextView;I)V

    .line 8
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/d;->m0:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    add-int/lit8 v0, v0, 0x5

    int-to-float v0, v0

    .line 9
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/r1/d;->W1(F)F

    move-result v0

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d;->m0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method U1(Ljava/lang/String;I)Z
    .locals 6

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x601

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v0, v1, :cond_7

    const/16 v1, 0x602

    if-eq v0, v1, :cond_6

    const/16 v1, 0x604

    if-eq v0, v1, :cond_5

    const/16 v1, 0x608

    if-eq v0, v1, :cond_4

    const/16 v1, 0x61f

    if-eq v0, v1, :cond_3

    const/16 v1, 0x63e

    if-eq v0, v1, :cond_2

    const/16 v1, 0x67c

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6f8

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const-wide v0, 0x2d5ed12c38230125L    # 3.782098271796641E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x7

    goto/16 :goto_1

    :cond_1
    const-wide v0, 0x2d5ed13338230125L    # 3.782111380490434E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x6

    goto :goto_1

    :cond_2
    const-wide v0, 0x2d5ed13638230125L    # 3.7821169985020596E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x5

    goto :goto_1

    :cond_3
    const-wide v0, 0x2d5ed13538230125L    # 3.7821151258315177E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x4

    goto :goto_1

    :cond_4
    const-wide v0, 0x2d5ed13838230125L    # 3.7821207438431433E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x3

    goto :goto_1

    :cond_5
    const-wide v0, 0x2d5ed13f38230125L    # 3.7821338525369365E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x2

    goto :goto_1

    :cond_6
    const-wide v0, 0x2d5ed14238230125L    # 3.782139470548562E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_1

    :cond_7
    const-wide v0, 0x2d5ed14138230125L    # 3.7821375978780202E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    goto :goto_1

    :cond_8
    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    return v4

    :pswitch_0
    const/16 p1, 0x80

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_9

    const/4 v4, 0x1

    :cond_9
    return v4

    :pswitch_1
    const/16 p1, 0x40

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_a

    const/4 v4, 0x1

    :cond_a
    return v4

    :pswitch_2
    const/16 p1, 0x20

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_b

    const/4 v4, 0x1

    :cond_b
    return v4

    :pswitch_3
    const/16 p1, 0x10

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_c

    const/4 v4, 0x1

    :cond_c
    return v4

    :pswitch_4
    const/16 p1, 0x8

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_d

    const/4 v4, 0x1

    :cond_d
    return v4

    :pswitch_5
    and-int/lit8 p1, p2, 0x4

    if-ne p1, v2, :cond_e

    const/4 v4, 0x1

    :cond_e
    return v4

    :pswitch_6
    and-int/lit8 p1, p2, 0x2

    if-ne p1, v3, :cond_f

    const/4 v4, 0x1

    :cond_f
    return v4

    :pswitch_7
    and-int/lit8 p1, p2, 0x1

    if-ne p1, v5, :cond_10

    const/4 v4, 0x1

    :cond_10
    return v4

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method V1([ILcom/e39/ak/e39ibus/app/r1/e;Z)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/16 v2, 0xf

    const/16 v3, 0x8

    if-eqz p3, :cond_0

    const/16 v4, 0xf

    goto :goto_0

    :cond_0
    const/16 v4, 0x8

    .line 1
    :goto_0
    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/d;->n0:Landroid/content/SharedPreferences;

    const v6, 0x7f120182

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2d5ed12938230125L    # 3.782092653785015E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0x2d5ed12538230125L    # 3.7820851631028477E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, 0x7

    const/16 v11, 0x16

    const/4 v12, 0x5

    const/16 v13, 0x12

    const/16 v14, 0x11

    const/16 v15, 0x13

    const/16 v16, 0xd

    const/16 v17, 0x9

    const/16 v18, 0xa

    const/16 v19, 0xb

    const/16 v20, 0xc

    const/16 v21, 0x2

    const/16 v22, 0x6

    const/16 v23, 0xe

    const/16 v24, 0x1

    if-nez v5, :cond_d

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/d;->n0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    const-wide v25, 0x2d5ed12138230125L    # 3.78207767242068E-90

    invoke-static/range {v25 .. v26}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed11d38230125L    # 3.7820701817385127E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    .line 2
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz v5, :cond_6

    if-eqz p3, :cond_1

    const/16 v4, 0xe

    goto :goto_1

    :cond_1
    const/4 v4, 0x6

    .line 3
    :goto_1
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v25, 0x2d5ed11938230125L    # 3.782062691056345E-90

    invoke-static/range {v25 .. v26}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aget v6, p1, v4

    invoke-virtual {v0, v7, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v19

    .line 4
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed11a38230125L    # 3.782064563726887E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v12

    .line 5
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed11738230125L    # 3.7820589457152614E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_3

    const-wide v6, 0x2d5ed11038230125L    # 3.7820458370214683E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v7, v4, 0x1

    aget v7, p1, v7

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v6, 0x1

    :goto_3
    aput-boolean v6, v5, v3

    .line 6
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed10d38230125L    # 3.7820402190098426E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    if-nez v5, :cond_5

    const-wide v5, 0x2d5ed10e38230125L    # 3.7820420916803845E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v6, v4, 0x1

    aget v6, p1, v6

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_4

    :cond_4
    const/4 v6, 0x0

    goto :goto_5

    :cond_5
    :goto_4
    const/4 v6, 0x1

    :goto_5
    aput-boolean v6, v3, v10

    .line 7
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed10b38230125L    # 3.782036473668759E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v11

    .line 8
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed10438230125L    # 3.7820233649749657E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v8

    .line 9
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed10138230125L    # 3.78201774696334E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v24

    .line 10
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed10238230125L    # 3.782019619633882E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v14

    add-int/lit8 v4, v4, 0x1

    .line 11
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1ff38230125L    # 3.782493405280977E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v13

    .line 12
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1f838230125L    # 3.7824802965871837E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v9

    .line 13
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1f538230125L    # 3.782474678575558E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v21

    .line 14
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1f638230125L    # 3.7824765512461E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v22

    .line 15
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1f338230125L    # 3.7824709332344743E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v20

    add-int/lit8 v4, v4, 0x1

    .line 16
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1ec38230125L    # 3.782457824540681E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v17

    .line 17
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1e938230125L    # 3.7824522065290555E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v18

    .line 18
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1ea38230125L    # 3.7824540791995974E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v16

    .line 19
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1e738230125L    # 3.7824484611879718E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v23

    .line 20
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1e038230125L    # 3.7824353524941786E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v2

    .line 21
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const/16 v3, 0x10

    const-wide v5, 0x2d5ed1dd38230125L    # 3.782429734482553E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v2, v3

    .line 22
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed1de38230125L    # 3.782431607153095E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    aget v5, p1, v4

    invoke-virtual {v0, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v3

    aput-boolean v3, v2, v15

    .line 23
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const/16 v3, 0x14

    const-wide v5, 0x2d5ed1db38230125L    # 3.7824259891414693E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v2, v3

    add-int/lit8 v4, v4, 0x1

    .line 24
    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v2, 0x2d5ed1d438230125L    # 3.782412880447676E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    aget v3, p1, v4

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v2

    const/16 v3, 0x17

    aput-boolean v2, v1, v3

    goto/16 :goto_f

    .line 25
    :cond_6
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1d138230125L    # 3.7824072624360505E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_8

    const-wide v6, 0x2d5ed1d238230125L    # 3.7824091351065924E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v7, v4, 0x2

    aget v7, p1, v7

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_6

    :cond_7
    const/4 v6, 0x0

    goto :goto_7

    :cond_8
    :goto_6
    const/4 v6, 0x1

    :goto_7
    aput-boolean v6, v5, v11

    .line 26
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1cf38230125L    # 3.7824035170949667E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v14

    .line 27
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1c838230125L    # 3.7823904084011736E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v13

    .line 28
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1c538230125L    # 3.782384790389548E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v18

    .line 29
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1c638230125L    # 3.78238666306009E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v17

    add-int/lit8 v4, v4, 0x1

    .line 30
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1c338230125L    # 3.782381045048464E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v12

    .line 31
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1bc38230125L    # 3.782367936354671E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_a

    const-wide v6, 0x2d5ed1b938230125L    # 3.7823623183430454E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v7, v4, 0x1

    aget v7, p1, v7

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_8

    :cond_9
    const/4 v6, 0x0

    goto :goto_9

    :cond_a
    :goto_8
    const/4 v6, 0x1

    :goto_9
    aput-boolean v6, v5, v10

    .line 32
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1ba38230125L    # 3.7823641910135873E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v16

    .line 33
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const/16 v6, 0x14

    const-wide v10, 0x2d5ed1b738230125L    # 3.7823585730019617E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aget v10, p1, v4

    invoke-virtual {v0, v7, v10}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v7

    aput-boolean v7, v5, v6

    .line 34
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1b038230125L    # 3.7823454643081686E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v19

    .line 35
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1ad38230125L    # 3.782339846296543E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v20

    .line 36
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1ae38230125L    # 3.782341718967085E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v23

    .line 37
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const/16 v6, 0x10

    const-wide v10, 0x2d5ed1ab38230125L    # 3.782336100955459E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aget v10, p1, v4

    invoke-virtual {v0, v7, v10}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v7

    aput-boolean v7, v5, v6

    add-int/lit8 v4, v4, 0x1

    .line 38
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1a438230125L    # 3.782322992261666E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v15

    .line 39
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1a138230125L    # 3.7823173742500404E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v22

    .line 40
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed1a238230125L    # 3.7823192469205823E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v21

    .line 41
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed19f38230125L    # 3.7823136289089566E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v9

    add-int/lit8 v4, v4, 0x1

    .line 42
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed19838230125L    # 3.7823005202151635E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v8

    .line 43
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed19538230125L    # 3.782294902203538E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v2

    .line 44
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed19638230125L    # 3.7822967748740798E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    if-nez v5, :cond_c

    const-wide v5, 0x2d5ed19338230125L    # 3.782291156862454E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_b

    goto :goto_a

    :cond_b
    const/4 v6, 0x0

    goto :goto_b

    :cond_c
    :goto_a
    const/4 v6, 0x1

    :goto_b
    aput-boolean v6, v2, v3

    .line 45
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed18c38230125L    # 3.782278048168661E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    aget v5, p1, v4

    invoke-virtual {v0, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v3

    aput-boolean v3, v2, v24

    .line 46
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const/16 v3, 0x15

    const-wide v5, 0x2d5ed18938230125L    # 3.7822724301570354E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v2, v3

    add-int/lit8 v4, v4, 0x1

    if-nez p3, :cond_11

    .line 47
    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v2, 0x2d5ed18a38230125L    # 3.7822743028275772E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    aget v3, p1, v4

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v2

    const/16 v3, 0x17

    aput-boolean v2, v1, v3

    goto/16 :goto_f

    .line 48
    :cond_d
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed18738230125L    # 3.7822686848159516E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v15

    .line 49
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed18038230125L    # 3.7822555761221585E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v22

    .line 50
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed07d38230125L    # 3.7817705544518124E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v14

    .line 51
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed07e38230125L    # 3.7817724271223542E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v13

    .line 52
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed07b38230125L    # 3.7817668091107286E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v24

    .line 53
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed07438230125L    # 3.7817537004169355E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v21

    add-int/lit8 v4, v4, 0x1

    if-nez p3, :cond_e

    .line 54
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed07138230125L    # 3.78174808240531E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v18

    .line 55
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed07238230125L    # 3.7817499550758517E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v17

    goto :goto_c

    .line 56
    :cond_e
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed06f38230125L    # 3.781744337064226E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v20

    .line 57
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed06838230125L    # 3.781731228370433E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v19

    .line 58
    :goto_c
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed06538230125L    # 3.7817256103588073E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v12

    if-nez p3, :cond_f

    .line 59
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed06638230125L    # 3.781727483029349E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v19

    .line 60
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed06338230125L    # 3.7817218650177236E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v20

    goto :goto_d

    .line 61
    :cond_f
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed05c38230125L    # 3.7817087563239304E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v17

    .line 62
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed05938230125L    # 3.781703138312305E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v18

    .line 63
    :goto_d
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed05a38230125L    # 3.7817050109828467E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v10

    add-int/lit8 v4, v4, 0x1

    if-nez p3, :cond_10

    .line 64
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed05738230125L    # 3.781699392971221E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v16

    .line 65
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed05038230125L    # 3.781686284277428E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v23

    goto :goto_e

    .line 66
    :cond_10
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed04d38230125L    # 3.7816806662658023E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v16

    .line 67
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed04e38230125L    # 3.781682538936344E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v23

    .line 68
    :goto_e
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed04b38230125L    # 3.7816769209247185E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v11

    .line 69
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v6, 0x2d5ed04438230125L    # 3.7816638122309254E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    aget v7, p1, v4

    invoke-virtual {v0, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v6

    aput-boolean v6, v5, v3

    .line 70
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed04138230125L    # 3.7816581942192997E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v6, p1, v4

    invoke-virtual {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v5

    aput-boolean v5, v3, v2

    .line 71
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed04238230125L    # 3.7816600668898416E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    aget v5, p1, v4

    invoke-virtual {v0, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v3

    aput-boolean v3, v2, v9

    .line 72
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v5, 0x2d5ed03f38230125L    # 3.781654448878216E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    aget v5, p1, v4

    invoke-virtual {v0, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v3

    aput-boolean v3, v2, v8

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v4, v4, 0x1

    if-nez p3, :cond_11

    .line 73
    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    const-wide v2, 0x2d5ed03838230125L    # 3.781641340184423E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    aget v3, p1, v4

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/d;->U1(Ljava/lang/String;I)Z

    move-result v2

    const/16 v3, 0x17

    aput-boolean v2, v1, v3

    :cond_11
    :goto_f
    return-void
.end method

.method public W1(F)F
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v0, v0

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr v0, v1

    mul-float p1, p1, v0

    return p1
.end method

.method public X1([I)V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d;->e0:Lcom/e39/ak/e39ibus/app/r1/e;

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/e39/ak/e39ibus/app/r1/d;->V1([ILcom/e39/ak/e39ibus/app/r1/e;Z)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d;->f0:Lcom/e39/ak/e39ibus/app/r1/e;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v2}, Lcom/e39/ak/e39ibus/app/r1/d;->V1([ILcom/e39/ak/e39ibus/app/r1/e;Z)V

    .line 3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const/4 v8, 0x0

    .line 5
    :goto_0
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/d;->e0:Lcom/e39/ak/e39ibus/app/r1/e;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    array-length v5, v4

    if-ge v3, v5, :cond_2

    .line 6
    aget-boolean v4, v4, v3

    if-eqz v4, :cond_1

    .line 7
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ed29638230125L    # 3.7827761785328002E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-wide v4, 0x2d5ed29138230125L    # 3.782766815180091E-90

    .line 8
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    :cond_0
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/d;->e0:Lcom/e39/ak/e39ibus/app/r1/e;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/r1/e;->b:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    .line 10
    :goto_1
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/d;->f0:Lcom/e39/ak/e39ibus/app/r1/e;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/e;->c:[Z

    array-length v4, v3

    if-ge v2, v4, :cond_5

    .line 11
    aget-boolean v3, v3, v2

    if-eqz v3, :cond_4

    .line 12
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ed29338230125L    # 3.7827705605211746E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-wide v3, 0x2d5ed29238230125L    # 3.7827686878506327E-90

    .line 13
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    :cond_3
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/d;->e0:Lcom/e39/ak/e39ibus/app/r1/e;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/e;->b:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 15
    :cond_5
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/d$b;

    move-object v4, v0

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/e39/ak/e39ibus/app/r1/d$b;-><init>(Lcom/e39/ak/e39ibus/app/r1/d;ZLjava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method Y1(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    int-to-float p2, p2

    .line 1
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    const p3, 0x7f0c005c

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2
    new-instance p2, Lcom/e39/ak/e39ibus/app/r1/e;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/e39/ak/e39ibus/app/r1/e;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->e0:Lcom/e39/ak/e39ibus/app/r1/e;

    .line 3
    new-instance p2, Lcom/e39/ak/e39ibus/app/r1/e;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/e39/ak/e39ibus/app/r1/e;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->f0:Lcom/e39/ak/e39ibus/app/r1/e;

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->n0:Landroid/content/SharedPreferences;

    const p2, 0x7f09013b

    .line 5
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->l0:Landroid/widget/TextView;

    const p2, 0x7f09013a

    .line 6
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->g0:Landroid/widget/TextView;

    const p2, 0x7f09013c

    .line 7
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->j0:Landroid/widget/TextView;

    const p2, 0x7f090143

    .line 8
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->k0:Landroid/widget/TextView;

    const p2, 0x7f0900cf

    .line 9
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->m0:Landroid/widget/ImageView;

    const p2, 0x7f0900c2

    .line 10
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->h0:Landroid/widget/TextView;

    const p2, 0x7f090191

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->i0:Landroid/widget/TextView;

    .line 12
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/d;->g0:Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5ed29438230125L    # 3.7827724331917165E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 13
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/d;->g0:Landroid/widget/TextView;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 14
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->m0:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f060034

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p3, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 15
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/d;->m0:Landroid/widget/ImageView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 16
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p2

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p2

    .line 17
    new-instance p3, Landroid/graphics/Point;

    invoke-direct {p3}, Landroid/graphics/Point;-><init>()V

    .line 18
    invoke-virtual {p2, p3}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 19
    iget p2, p3, Landroid/graphics/Point;->x:I

    .line 20
    iget p3, p3, Landroid/graphics/Point;->y:I

    const v0, 0x7f0903b1

    .line 21
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 22
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-le p3, p2, :cond_0

    goto :goto_0

    :cond_0
    move p2, p3

    :goto_0
    int-to-double p2, p2

    const-wide v2, 0x4007333333333333L    # 2.9

    .line 23
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p2, v2

    double-to-int p2, p2

    iput p2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 24
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/r1/d;->T1()V

    return-object p1
.end method

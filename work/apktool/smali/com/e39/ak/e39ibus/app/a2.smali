.class public Lcom/e39/ak/e39ibus/app/a2;
.super Landroidx/fragment/app/Fragment;
.source "MIDFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field A0:Lcom/e39/ak/e39ibus/app/b2;

.field B0:Landroid/content/BroadcastReceiver;

.field c0:Landroid/widget/Button;

.field d0:Landroid/widget/Button;

.field e0:Landroid/widget/Button;

.field f0:Landroid/widget/Button;

.field g0:Landroid/widget/Button;

.field h0:Landroid/widget/Button;

.field i0:Landroid/widget/Button;

.field j0:Landroid/widget/Button;

.field k0:Landroid/widget/Button;

.field l0:Landroid/widget/Button;

.field m0:Landroid/widget/Button;

.field n0:Landroid/widget/Button;

.field o0:Landroid/widget/Button;

.field p0:Landroid/widget/Button;

.field q0:Landroid/widget/TextView;

.field r0:Landroid/widget/TextView;

.field s0:Landroid/widget/TextView;

.field t0:Landroid/widget/TextView;

.field u0:Landroid/widget/TextView;

.field v0:Landroid/widget/TextView;

.field w0:Landroid/widget/TextView;

.field x0:Landroid/widget/TextView;

.field y0:Landroid/widget/ImageView;

.field z0:Landroid/view/animation/Animation;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/a2$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/a2$a;-><init>(Lcom/e39/ak/e39ibus/app/a2;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/a2;->B0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static W1(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const-string p0, ""

    return-object p0

    :pswitch_0
    const-string p0, "\u00fc"

    return-object p0

    :pswitch_1
    const-string p0, "\u00f6"

    return-object p0

    :pswitch_2
    const-string p0, "\u00e4"

    return-object p0

    :pswitch_3
    const-string p0, "\u00dc"

    return-object p0

    :pswitch_4
    const-string p0, "\u00d6"

    return-object p0

    :pswitch_5
    const-string p0, "\u00c4"

    return-object p0

    :pswitch_6
    const-string p0, "\u00df"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0xa0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static b2(Landroid/view/View;IIII)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 3
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method


# virtual methods
.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/a2;->B0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Q0()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/a2;->B0:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "MID_DATA"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public T1([I)V
    .locals 2

    const/4 v0, 0x3

    .line 1
    aget v0, p1, v0

    const/16 v1, 0x2a

    if-ne v0, v1, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/a2;->Y1([I)V

    :cond_0
    return-void
.end method

.method U1(Landroid/view/View;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->o0:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "small"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "big"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_2
    const-string v1, "medium"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_3
    const-string v1, "very small"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_4
    const-string v1, "very big"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    :goto_0
    const/16 v0, 0x16

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const/16 v0, 0x12

    goto :goto_1

    :pswitch_1
    const/16 v0, 0x1a

    goto :goto_1

    :pswitch_2
    const/16 v0, 0xe

    goto :goto_1

    :pswitch_3
    const/16 v0, 0x1e

    .line 2
    :goto_1
    :pswitch_4
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/a2;->V1(Landroid/view/ViewGroup;I)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x761e54ea -> :sswitch_4
        -0x66eb6a63 -> :sswitch_3
        -0x4041708b -> :sswitch_2
        0x17d00 -> :sswitch_1
        0x6879507 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public V1(Landroid/view/ViewGroup;I)V
    .locals 7

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/a3;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/a3;-><init>()V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 3
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 4
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 5
    :try_start_0
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {p0, v4, p2}, Lcom/e39/ak/e39ibus/app/a2;->V1(Landroid/view/ViewGroup;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 6
    :goto_1
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/TextView;

    if-eqz v4, :cond_0

    .line 7
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    add-int/lit8 v5, p2, -0x1

    invoke-virtual {p0, v4, v5}, Lcom/e39/ak/e39ibus/app/a2;->a2(Landroid/widget/TextView;I)V

    .line 8
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    const/4 v6, 0x3

    invoke-virtual {v0, v1, v5, v6}, Lcom/e39/ak/e39ibus/app/a3;->a(Landroid/content/SharedPreferences;Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p0, v4, v5}, Lcom/e39/ak/e39ibus/app/a2;->c2(Landroid/widget/TextView;I)V

    .line 9
    :cond_0
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/Button;

    if-eqz v4, :cond_1

    .line 10
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    invoke-virtual {v0, v1, v5, v2}, Lcom/e39/ak/e39ibus/app/a3;->a(Landroid/content/SharedPreferences;Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p0, v4, v5}, Lcom/e39/ak/e39ibus/app/a2;->Z1(Landroid/widget/Button;I)V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method X1([I)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/4 v2, 0x3

    .line 1
    aget v3, v0, v2

    const/16 v4, 0x23

    const-string v5, "_"

    const/16 v6, 0x10

    const/4 v7, 0x6

    const/4 v8, 0x4

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eq v3, v4, :cond_0

    aget v3, v0, v2

    const/16 v12, 0x24

    if-ne v3, v12, :cond_a

    .line 2
    :cond_0
    invoke-static/range {p1 .. p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v3

    const-string v12, "MID String"

    invoke-static {v12, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    aget v3, v0, v8

    const/16 v12, 0xf

    if-ne v3, v12, :cond_1

    .line 4
    sput-boolean v11, Lcom/e39/ak/e39ibus/app/b2;->g:Z

    .line 5
    :cond_1
    aget v3, v0, v8

    if-ne v3, v6, :cond_2

    .line 6
    sput-boolean v11, Lcom/e39/ak/e39ibus/app/b2;->h:Z

    .line 7
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 8
    sget-boolean v12, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    if-nez v12, :cond_3

    .line 9
    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    aget v13, v0, v8

    iput v13, v12, Lcom/e39/ak/e39ibus/app/b2;->o:I

    .line 10
    :cond_3
    aget v12, v0, v2

    if-ne v12, v4, :cond_7

    const/4 v4, 0x6

    const/4 v12, 0x0

    .line 11
    :goto_0
    array-length v13, v0

    sub-int/2addr v13, v11

    if-ge v4, v13, :cond_9

    .line 12
    aget v13, v0, v4

    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v13

    int-to-char v13, v13

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 13
    aget v13, v0, v4

    if-eq v13, v2, :cond_4

    array-length v13, v0

    sub-int/2addr v13, v9

    if-ne v4, v13, :cond_5

    if-nez v12, :cond_5

    .line 14
    :cond_4
    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/a2;->q0:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 15
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x1

    :cond_5
    if-eqz v12, :cond_6

    .line 16
    array-length v13, v0

    sub-int/2addr v13, v9

    if-ne v4, v13, :cond_6

    .line 17
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/a2;->r0:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    const/4 v4, 0x6

    .line 18
    :goto_1
    array-length v12, v0

    sub-int/2addr v12, v11

    if-ge v4, v12, :cond_9

    .line 19
    aget v12, v0, v4

    invoke-static {v12}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v12

    int-to-char v12, v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 20
    aget v12, v0, v8

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/b2;->o:I

    if-ne v12, v13, :cond_8

    .line 21
    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/a2;->r0:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 22
    :cond_9
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Message Top"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    :cond_a
    aget v3, v0, v2

    const/16 v4, 0x21

    if-ne v3, v4, :cond_16

    .line 24
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x5

    const/4 v13, 0x0

    .line 25
    :goto_2
    array-length v14, v0

    sub-int/2addr v14, v11

    const-string v15, ""

    if-ge v12, v14, :cond_10

    if-eqz v13, :cond_c

    .line 26
    aget v14, v0, v12

    const/16 v4, 0x20

    if-lt v14, v4, :cond_c

    .line 27
    aget v4, v0, v12

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/a2;->W1(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 28
    aget v4, v0, v12

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/a2;->W1(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 29
    :cond_b
    aget v4, v0, v12

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    int-to-char v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 30
    :cond_c
    :goto_3
    aget v4, v0, v12

    const/16 v14, 0x26

    if-eq v4, v14, :cond_d

    aget v4, v0, v12

    if-eq v4, v7, :cond_d

    aget v4, v0, v12

    if-eq v4, v11, :cond_d

    aget v4, v0, v8

    if-ne v4, v9, :cond_f

    aget v4, v0, v12

    if-nez v4, :cond_f

    .line 31
    :cond_d
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v13, "[^A-Za-z0-9 _]"

    invoke-virtual {v4, v13, v15}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    .line 32
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    const/4 v13, 0x1

    :cond_f
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 33
    :cond_10
    aget v0, v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v11, :cond_11

    .line 35
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 36
    :cond_11
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "0"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 37
    :goto_4
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v0

    aget v0, v0, v10

    .line 38
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " position "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v12, "Message"

    invoke-static {v12, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    new-array v5, v7, [Landroid/widget/TextView;

    .line 40
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/a2;->s0:Landroid/widget/TextView;

    aput-object v7, v5, v10

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/a2;->t0:Landroid/widget/TextView;

    aput-object v7, v5, v11

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/a2;->u0:Landroid/widget/TextView;

    aput-object v7, v5, v9

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/a2;->v0:Landroid/widget/TextView;

    aput-object v7, v5, v2

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/a2;->w0:Landroid/widget/TextView;

    aput-object v2, v5, v8

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/a2;->x0:Landroid/widget/TextView;

    const/4 v7, 0x5

    aput-object v2, v5, v7

    .line 41
    rem-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_12

    add-int/lit8 v0, v0, 0x1

    move v2, v0

    goto :goto_5

    :cond_12
    move v2, v0

    const/4 v11, 0x0

    .line 42
    :goto_5
    :try_start_0
    div-int/lit8 v0, v2, 0x2

    const/4 v7, 0x0

    :goto_6
    array-length v8, v4

    div-int/lit8 v9, v2, 0x2

    add-int/2addr v8, v9

    sub-int/2addr v8, v11

    if-ge v0, v8, :cond_15

    .line 43
    aget-object v8, v4, v7

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x8

    if-le v8, v9, :cond_13

    .line 44
    aget-object v8, v4, v7

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v4, v7

    :cond_13
    const/4 v8, 0x5

    if-le v0, v8, :cond_14

    .line 45
    aget-object v9, v5, v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v13, v5, v8

    invoke-virtual {v13}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v13, v4, v7

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 46
    :cond_14
    aget-object v9, v5, v0

    aget-object v12, v4, v7

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_7
    const-string v9, "Buttontext"

    .line 47
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v13, v4, v7

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :catch_0
    move-exception v0

    .line 48
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 49
    :cond_15
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "SET"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/16 v0, 0xa

    if-le v2, v0, :cond_16

    .line 50
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/a2;->x0:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[^A-Za-z0-9 ]"

    invoke-virtual {v2, v3, v15}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_16
    return-void
.end method

.method public Y1([I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/a2$c;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/a2$c;-><init>(Lcom/e39/ak/e39ibus/app/a2;[I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method Z1(Landroid/widget/Button;I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method a2(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    int-to-float p2, p2

    .line 1
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method c2(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_1

    .line 2
    :pswitch_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->e:Z

    .line 3
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->g:Z

    .line 4
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->h:Z

    .line 5
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b2;->o()[I

    move-result-object p1

    invoke-static {p1, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto/16 :goto_1

    .line 7
    :pswitch_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    iput v1, p1, Lcom/e39/ak/e39ibus/app/b2;->o:I

    .line 8
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->e:Z

    .line 9
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->g:Z

    .line 10
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->h:Z

    .line 11
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    .line 12
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b2;->k()[I

    move-result-object p1

    invoke-static {p1, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto/16 :goto_1

    .line 13
    :pswitch_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto/16 :goto_1

    .line 14
    :pswitch_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto/16 :goto_1

    .line 15
    :pswitch_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 16
    :pswitch_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 17
    :pswitch_6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 18
    :pswitch_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 19
    :pswitch_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 20
    :pswitch_9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 21
    :pswitch_a
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    const-string v0, ""

    if-eqz p1, :cond_0

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->v0:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->w0:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->x0:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 25
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->s0:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->t0:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->u0:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 28
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 29
    :pswitch_b
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 30
    :pswitch_c
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    goto :goto_1

    .line 31
    :pswitch_d
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090288
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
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

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f0c0090

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2
    sget-object p2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string p3, "Light"

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f06006c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f060022

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 5
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    check-cast p2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/e;->J()Landroidx/appcompat/app/a;

    move-result-object p2

    const p3, 0x7f1202e2

    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroidx/appcompat/app/a;->y(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 6
    invoke-virtual {p2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 7
    :goto_1
    sget p2, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    invoke-static {p1, v0, p2, v0, v0}, Lcom/e39/ak/e39ibus/app/a2;->b2(Landroid/view/View;IIII)V

    .line 8
    new-instance p2, Lcom/e39/ak/e39ibus/app/b2;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/b2;-><init>()V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    .line 9
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/e39/ak/e39ibus/app/a2$b;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/a2$b;-><init>(Lcom/e39/ak/e39ibus/app/a2;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 10
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    const p2, 0x7f090288

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->c0:Landroid/widget/Button;

    const p2, 0x7f090289

    .line 12
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->d0:Landroid/widget/Button;

    const p2, 0x7f09028c

    .line 13
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->e0:Landroid/widget/Button;

    const p2, 0x7f09028d

    .line 14
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->f0:Landroid/widget/Button;

    const p2, 0x7f09028e

    .line 15
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->g0:Landroid/widget/Button;

    const p2, 0x7f09028f

    .line 16
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->h0:Landroid/widget/Button;

    const p2, 0x7f090290

    .line 17
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->i0:Landroid/widget/Button;

    const p2, 0x7f090291

    .line 18
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->j0:Landroid/widget/Button;

    const p2, 0x7f090292

    .line 19
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->k0:Landroid/widget/Button;

    const p2, 0x7f090293

    .line 20
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->l0:Landroid/widget/Button;

    const p2, 0x7f09028a

    .line 21
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->m0:Landroid/widget/Button;

    const p2, 0x7f09028b

    .line 22
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->n0:Landroid/widget/Button;

    const p2, 0x7f090294

    .line 23
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->o0:Landroid/widget/Button;

    const p2, 0x7f090295

    .line 24
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->p0:Landroid/widget/Button;

    .line 25
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->c0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 26
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->d0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->e0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->f0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 29
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->g0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->h0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->i0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->j0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->k0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->l0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->m0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->n0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 37
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->o0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->p0:Landroid/widget/Button;

    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090297

    .line 39
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->q0:Landroid/widget/TextView;

    const p2, 0x7f090298

    .line 40
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->r0:Landroid/widget/TextView;

    const p2, 0x7f09046f

    .line 41
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->s0:Landroid/widget/TextView;

    const p2, 0x7f090470

    .line 42
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->t0:Landroid/widget/TextView;

    const p2, 0x7f090471

    .line 43
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->u0:Landroid/widget/TextView;

    const p2, 0x7f090472

    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->v0:Landroid/widget/TextView;

    const p2, 0x7f090473

    .line 45
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->w0:Landroid/widget/TextView;

    const p2, 0x7f090474

    .line 46
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->x0:Landroid/widget/TextView;

    const p2, 0x7f0900ee

    .line 47
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->y0:Landroid/widget/ImageView;

    .line 48
    new-instance p2, Landroid/view/animation/AlphaAnimation;

    const/4 p3, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p2, p3, v0}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->z0:Landroid/view/animation/Animation;

    const-wide/16 v0, 0x1f4

    .line 49
    invoke-virtual {p2, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 50
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->z0:Landroid/view/animation/Animation;

    const-wide/16 v0, 0x14

    invoke-virtual {p2, v0, v1}, Landroid/view/animation/Animation;->setStartOffset(J)V

    .line 51
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->z0:Landroid/view/animation/Animation;

    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/view/animation/Animation;->setRepeatMode(I)V

    .line 52
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->z0:Landroid/view/animation/Animation;

    const/4 p3, -0x1

    invoke-virtual {p2, p3}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 53
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->s0:Landroid/widget/TextView;

    const-string p3, ""

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->t0:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->u0:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->v0:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->w0:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->x0:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/a2;->x0:Landroid/widget/TextView;

    const/4 p3, 0x3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 60
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/a2;->U1(Landroid/view/View;)V

    return-object p1
.end method

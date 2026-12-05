.class public Lcom/e39/ak/e39ibus/app/k2;
.super Ljava/lang/Object;
.source "OpenedDoors.java"


# static fields
.field public static a:Z = false

.field public static b:Z = false

.field public static c:Z = false

.field public static d:Z = false

.field public static e:Z = false

.field public static f:Z = false

.field public static g:Z = false

.field public static h:Z = false

.field static i:Z = true

.field static j:Z = true

.field static k:Z = true

.field static l:Z = true

.field public static m:Z = false

.field static n:Z = false

.field static o:Z = false

.field static p:Z = false

.field static q:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(Landroid/view/View;)V
    .locals 19

    move-object/from16 v1, p0

    const v2, 0x7f090046

    .line 1
    :try_start_0
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const v3, 0x7f090017

    .line 2
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const v4, 0x7f090018

    .line 3
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    const v5, 0x7f090019

    .line 4
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    const v6, 0x7f09001a

    .line 5
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    const v7, 0x7f09001c

    .line 6
    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    const v8, 0x7f09001b

    .line 7
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    const v9, 0x7f090016

    .line 8
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/ImageView;

    const v10, 0x7f090261

    .line 9
    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/ImageView;

    .line 10
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->m:Z

    const/4 v12, 0x1

    const/16 v13, 0x8

    const/4 v14, 0x0

    if-eqz v11, :cond_0

    const v11, 0x7f080381

    .line 11
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 12
    invoke-virtual {v3, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 13
    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 14
    invoke-virtual {v5, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 15
    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 16
    invoke-virtual {v7, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 17
    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 18
    invoke-virtual {v8, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_69

    .line 19
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v11

    .line 20
    sget-object v15, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v15}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v15

    if-nez v15, :cond_1

    .line 21
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    const v13, 0x7f120240

    invoke-virtual {v15, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v11, v13, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_2

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/o1$n;->r:Z

    if-eqz v11, :cond_1

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-eqz v11, :cond_2

    .line 22
    :cond_1
    sput-boolean v12, Lcom/e39/ak/e39ibus/app/j2/a;->N0:Z

    .line 23
    :cond_2
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->j:Z

    if-nez v11, :cond_3

    .line 24
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    .line 25
    :cond_3
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->i:Z

    if-nez v11, :cond_4

    .line 26
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    .line 27
    :cond_4
    sget v11, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-lez v11, :cond_5

    .line 28
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/o1;->L2:Z

    sput-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    .line 29
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/o1;->M2:Z

    sput-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    .line 30
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/o1;->N2:Z

    sput-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    .line 31
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/o1;->O2:Z

    sput-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    .line 32
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->l:Z

    if-nez v11, :cond_6

    .line 33
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    .line 34
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    goto :goto_0

    .line 35
    :cond_5
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    .line 36
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    .line 37
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    .line 38
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    :cond_6
    :goto_0
    if-eqz v4, :cond_a3

    if-eqz v3, :cond_a3

    if-eqz v5, :cond_a3

    if-eqz v6, :cond_a3

    if-eqz v7, :cond_a3

    if-eqz v8, :cond_a3

    if-eqz v9, :cond_a3

    const-wide v17, 0x2d5e24ec38230125L    # 3.699520991582038E-90

    .line 39
    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    const-wide v17, 0x2d5e24dd38230125L    # 3.6994929015239098E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    sget-object v11, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const/4 v13, -0x1

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v15

    sparse-switch v15, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-wide v17, 0x2d5e24a138230125L    # 3.699380541291397E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x6

    goto/16 :goto_2

    :sswitch_1
    const-wide v17, 0x2d5e24c838230125L    # 3.6994535754425304E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x1

    goto/16 :goto_2

    :sswitch_2
    const-wide v17, 0x2d5e24d338230125L    # 3.699474174818491E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x0

    goto/16 :goto_2

    :sswitch_3
    const-wide v17, 0x2d5e248238230125L    # 3.699322488504599E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/16 v11, 0xc

    goto/16 :goto_2

    :sswitch_4
    const-wide v17, 0x2d5e248c38230125L    # 3.6993412152100178E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/16 v11, 0x9

    goto/16 :goto_2

    :sswitch_5
    const-wide v17, 0x2d5e249638230125L    # 3.6993599419154365E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/16 v11, 0x8

    goto/16 :goto_2

    :sswitch_6
    const-wide v17, 0x2d5e248638230125L    # 3.6993299791867665E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/16 v11, 0xb

    goto :goto_2

    :sswitch_7
    const-wide v17, 0x2d5e248a38230125L    # 3.699337469868934E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/16 v11, 0xa

    goto :goto_2

    :sswitch_8
    const-wide v17, 0x2d5e249e38230125L    # 3.6993749232797715E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x7

    goto :goto_2

    :sswitch_9
    const-wide v17, 0x2d5e24a938230125L    # 3.699395522655732E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x5

    goto :goto_2

    :sswitch_a
    const-wide v17, 0x2d5e24b138230125L    # 3.699410504020067E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x4

    goto :goto_2

    :sswitch_b
    const-wide v17, 0x2d5e24b938230125L    # 3.699425485384402E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x3

    goto :goto_2

    :sswitch_c
    const-wide v17, 0x2d5e24c138230125L    # 3.6994404667487372E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/4 v11, 0x2

    goto :goto_2

    :cond_7
    :goto_1
    const/4 v11, -0x1

    :goto_2
    const v12, 0x7f08017f

    const v15, 0x7f08017d

    const v13, 0x7f08009d

    packed-switch v11, :pswitch_data_0

    const v11, 0x7f08009a

    .line 41
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_51

    :pswitch_0
    const v11, 0x7f080345

    .line 42
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 43
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_8

    const v11, 0x7f08034a

    .line 44
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3

    .line 45
    :cond_8
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_9

    const v11, 0x7f08034d

    .line 46
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3

    :cond_9
    const v11, 0x7f080349

    .line 47
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 48
    :goto_3
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_a

    const v11, 0x7f080350

    .line 49
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4

    .line 50
    :cond_a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    const v12, 0x7f08034f

    if-eqz v11, :cond_b

    .line 51
    invoke-static {v4, v12}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4

    .line 52
    :cond_b
    invoke-static {v4, v12}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 53
    :goto_4
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_c

    const v11, 0x7f080338

    .line 54
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_5

    .line 55
    :cond_c
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_d

    const v11, 0x7f08033b

    .line 56
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_5

    :cond_d
    const v11, 0x7f080337

    .line 57
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 58
    :goto_5
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_e

    const v11, 0x7f08033e

    .line 59
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_6

    .line 60
    :cond_e
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_f

    const v11, 0x7f080341

    .line 61
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_6

    :cond_f
    const v11, 0x7f08033d

    .line 62
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 63
    :goto_6
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_10

    .line 64
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080335

    .line 65
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_7

    :cond_10
    const/16 v11, 0x8

    .line 66
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 67
    :goto_7
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_11

    .line 68
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080347

    .line 69
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_8

    :cond_11
    const/16 v11, 0x8

    .line 70
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 71
    :goto_8
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_12

    .line 72
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080343

    .line 73
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_12
    const/16 v11, 0x8

    .line 74
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_1
    const v11, 0x7f080183

    .line 75
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 76
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_13

    const v11, 0x7f080186

    .line 77
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_9

    .line 78
    :cond_13
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_14

    const v11, 0x7f080189

    .line 79
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_9

    :cond_14
    const v11, 0x7f080185

    .line 80
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 81
    :goto_9
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_15

    const v11, 0x7f08018c

    .line 82
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_a

    .line 83
    :cond_15
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_16

    const v11, 0x7f08018f

    .line 84
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_a

    :cond_16
    const v11, 0x7f08018b

    .line 85
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 86
    :goto_a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_17

    .line 87
    invoke-static {v5, v15}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 88
    invoke-virtual {v5, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_b

    :cond_17
    const/16 v11, 0x8

    .line 89
    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 90
    :goto_b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_18

    .line 91
    invoke-static {v6, v12}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 92
    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_c

    :cond_18
    const/16 v11, 0x8

    .line 93
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 94
    :goto_c
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_19

    .line 95
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08017b

    .line 96
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_d

    :cond_19
    const/16 v11, 0x8

    .line 97
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 98
    :goto_d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_1a

    .line 99
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080181

    .line 100
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    const/16 v11, 0x8

    goto :goto_e

    :cond_1a
    const/16 v11, 0x8

    .line 101
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 102
    :goto_e
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_2
    const v11, 0x7f08016d

    .line 103
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 104
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_1b

    const v11, 0x7f080170

    .line 105
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_f

    .line 106
    :cond_1b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_1c

    const v11, 0x7f080173

    .line 107
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_f

    :cond_1c
    const v11, 0x7f08016f

    .line 108
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 109
    :goto_f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_1d

    const v11, 0x7f080176

    .line 110
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_10

    .line 111
    :cond_1d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_1e

    const v11, 0x7f080179

    .line 112
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_10

    :cond_1e
    const v11, 0x7f080175

    .line 113
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 114
    :goto_10
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_1f

    .line 115
    invoke-static {v5, v15}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 116
    invoke-virtual {v5, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_11

    :cond_1f
    const/16 v11, 0x8

    .line 117
    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 118
    :goto_11
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_20

    .line 119
    invoke-static {v6, v12}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 120
    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_12

    :cond_20
    const/16 v11, 0x8

    .line 121
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 122
    :goto_12
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_21

    .line 123
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080169

    .line 124
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_13

    :cond_21
    const/16 v11, 0x8

    .line 125
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 126
    :goto_13
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_22

    .line 127
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08016b

    .line 128
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    const/16 v11, 0x8

    goto :goto_14

    :cond_22
    const/16 v11, 0x8

    .line 129
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 130
    :goto_14
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_3
    const v11, 0x7f08015b

    .line 131
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 132
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_23

    const v11, 0x7f08015e

    .line 133
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_15

    .line 134
    :cond_23
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_24

    const v11, 0x7f080161

    .line 135
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_15

    :cond_24
    const v11, 0x7f08015d

    .line 136
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 137
    :goto_15
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_25

    const v11, 0x7f080164

    .line 138
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_16

    .line 139
    :cond_25
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_26

    const v11, 0x7f080167

    .line 140
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_16

    :cond_26
    const v11, 0x7f080163

    .line 141
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 142
    :goto_16
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_27

    const v11, 0x7f08014e

    .line 143
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_17

    .line 144
    :cond_27
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_28

    const v11, 0x7f080151

    .line 145
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_17

    :cond_28
    const v11, 0x7f08014d

    .line 146
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 147
    :goto_17
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_29

    const v11, 0x7f080154

    .line 148
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_18

    .line 149
    :cond_29
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_2a

    const v11, 0x7f080157

    .line 150
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_18

    :cond_2a
    const v11, 0x7f080153

    .line 151
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 152
    :goto_18
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_2b

    .line 153
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08014b

    .line 154
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_19

    :cond_2b
    const/16 v11, 0x8

    .line 155
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 156
    :goto_19
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_2c

    .line 157
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0801bb

    .line 158
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1a

    :cond_2c
    const/16 v11, 0x8

    .line 159
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 160
    :goto_1a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_2d

    .line 161
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080159

    .line 162
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_2d
    const/16 v11, 0x8

    .line 163
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_4
    const v11, 0x7f0801b9

    .line 164
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 165
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_2e

    const v11, 0x7f0801be

    .line 166
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1b

    .line 167
    :cond_2e
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_2f

    const v11, 0x7f0801c1

    .line 168
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1b

    :cond_2f
    const v11, 0x7f0801bd

    .line 169
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 170
    :goto_1b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_30

    const v11, 0x7f0801c4

    .line 171
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1c

    .line 172
    :cond_30
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_31

    const v11, 0x7f0801c7

    .line 173
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1c

    :cond_31
    const v11, 0x7f0801c3

    .line 174
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 175
    :goto_1c
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_32

    const v11, 0x7f0801ac

    .line 176
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1d

    .line 177
    :cond_32
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_33

    const v11, 0x7f0801af

    .line 178
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1d

    :cond_33
    const v11, 0x7f0801ab

    .line 179
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 180
    :goto_1d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_34

    const v11, 0x7f0801b2

    .line 181
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1e

    .line 182
    :cond_34
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_35

    const v11, 0x7f0801b5

    .line 183
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1e

    :cond_35
    const v11, 0x7f0801b1

    .line 184
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 185
    :goto_1e
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_36

    .line 186
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0801a9

    .line 187
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_1f

    :cond_36
    const/16 v11, 0x8

    .line 188
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 189
    :goto_1f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_37

    .line 190
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0801bb

    .line 191
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_20

    :cond_37
    const/16 v11, 0x8

    .line 192
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 193
    :goto_20
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_38

    .line 194
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0801b7

    .line 195
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_38
    const/16 v11, 0x8

    .line 196
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_5
    const v11, 0x7f08013a

    .line 197
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 198
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_39

    const v11, 0x7f080140

    .line 199
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_21

    .line 200
    :cond_39
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_3a

    const v11, 0x7f080143

    .line 201
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_21

    :cond_3a
    const v11, 0x7f08013f

    .line 202
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 203
    :goto_21
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_3b

    const v11, 0x7f080146

    .line 204
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_22

    .line 205
    :cond_3b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_3c

    const v11, 0x7f080149

    .line 206
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_22

    :cond_3c
    const v11, 0x7f080145

    .line 207
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 208
    :goto_22
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_3d

    const v11, 0x7f08012d

    .line 209
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_23

    .line 210
    :cond_3d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_3e

    const v11, 0x7f080130

    .line 211
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_23

    :cond_3e
    const v11, 0x7f08012c

    .line 212
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 213
    :goto_23
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_3f

    const v11, 0x7f080133

    .line 214
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_24

    .line 215
    :cond_3f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_40

    const v11, 0x7f080136

    .line 216
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_24

    :cond_40
    const v11, 0x7f080132

    .line 217
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 218
    :goto_24
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_41

    .line 219
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08012a

    .line 220
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_25

    :cond_41
    const/16 v11, 0x8

    .line 221
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 222
    :goto_25
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_42

    .line 223
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08013d

    .line 224
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_26

    :cond_42
    const/16 v11, 0x8

    .line 225
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 226
    :goto_26
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_43

    .line 227
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080138

    .line 228
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_43
    const/16 v11, 0x8

    .line 229
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_6
    const v11, 0x7f080119

    .line 230
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 231
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_44

    const v11, 0x7f08011d

    .line 232
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_27

    .line 233
    :cond_44
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_45

    const v11, 0x7f080121

    .line 234
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_27

    :cond_45
    const v11, 0x7f08011f

    .line 235
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 236
    :goto_27
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_46

    const v11, 0x7f080123

    .line 237
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_28

    .line 238
    :cond_46
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_47

    const v11, 0x7f080127

    .line 239
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_28

    :cond_47
    const v11, 0x7f080125

    .line 240
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 241
    :goto_28
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_48

    const v11, 0x7f08010b

    .line 242
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_29

    .line 243
    :cond_48
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_49

    const v11, 0x7f08010f

    .line 244
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_29

    :cond_49
    const v11, 0x7f08010d

    .line 245
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 246
    :goto_29
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_4a

    const v11, 0x7f080111

    .line 247
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2a

    .line 248
    :cond_4a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_4b

    const v11, 0x7f080115

    .line 249
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2a

    :cond_4b
    const v11, 0x7f080113

    .line 250
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 251
    :goto_2a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_4c

    .line 252
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080109

    .line 253
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2b

    :cond_4c
    const/16 v11, 0x8

    .line 254
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 255
    :goto_2b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_4d

    .line 256
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08011b

    .line 257
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2c

    :cond_4d
    const/16 v11, 0x8

    .line 258
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 259
    :goto_2c
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_4e

    .line 260
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080117

    .line 261
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_4e
    const/16 v11, 0x8

    .line 262
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_7
    const v11, 0x7f0800fb

    .line 263
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 264
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_4f

    const v11, 0x7f0800fe

    .line 265
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2d

    .line 266
    :cond_4f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_50

    const v11, 0x7f080101

    .line 267
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2d

    :cond_50
    const v11, 0x7f0800fd

    .line 268
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 269
    :goto_2d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_51

    const v11, 0x7f080104

    .line 270
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2e

    .line 271
    :cond_51
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_52

    const v11, 0x7f080107

    .line 272
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_2e

    :cond_52
    const v11, 0x7f080103

    .line 273
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 274
    :goto_2e
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_53

    const v11, 0x7f0800f5

    .line 275
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 276
    invoke-virtual {v5, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2f

    :cond_53
    const/16 v11, 0x8

    .line 277
    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 278
    :goto_2f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_54

    const v11, 0x7f0800f7

    .line 279
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 280
    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_30

    :cond_54
    const/16 v11, 0x8

    .line 281
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 282
    :goto_30
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_55

    .line 283
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800f3

    .line 284
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_31

    :cond_55
    const/16 v11, 0x8

    .line 285
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 286
    :goto_31
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_56

    .line 287
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08013d

    .line 288
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_32

    :cond_56
    const/16 v11, 0x8

    .line 289
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 290
    :goto_32
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_57

    .line 291
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800f9

    .line 292
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_57
    const/16 v11, 0x8

    .line 293
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_8
    const v11, 0x7f0800e5

    .line 294
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 295
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_58

    const v11, 0x7f0800e8

    .line 296
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_33

    .line 297
    :cond_58
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_59

    const v11, 0x7f0800eb

    .line 298
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_33

    :cond_59
    const v11, 0x7f0800e7

    .line 299
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 300
    :goto_33
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_5a

    const v11, 0x7f0800ee

    .line 301
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_34

    .line 302
    :cond_5a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_5b

    const v11, 0x7f0800f1

    .line 303
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_34

    :cond_5b
    const v11, 0x7f0800ed

    .line 304
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 305
    :goto_34
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_5c

    const v11, 0x7f0800f5

    .line 306
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 307
    invoke-virtual {v5, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_35

    :cond_5c
    const/16 v11, 0x8

    .line 308
    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 309
    :goto_35
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_5d

    const v11, 0x7f0800f7

    .line 310
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 311
    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_36

    :cond_5d
    const/16 v11, 0x8

    .line 312
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 313
    :goto_36
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_5e

    .line 314
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800e1

    .line 315
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_37

    :cond_5e
    const/16 v11, 0x8

    .line 316
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 317
    :goto_37
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_5f

    .line 318
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800e3

    .line 319
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    const/16 v11, 0x8

    goto :goto_38

    :cond_5f
    const/16 v11, 0x8

    .line 320
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 321
    :goto_38
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_9
    const v11, 0x7f0800d3

    .line 322
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 323
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_60

    const v11, 0x7f0800d6

    .line 324
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_39

    .line 325
    :cond_60
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_61

    const v11, 0x7f0800d9

    .line 326
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_39

    :cond_61
    const v11, 0x7f0800d5

    .line 327
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 328
    :goto_39
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_62

    const v11, 0x7f0800dc

    .line 329
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3a

    .line 330
    :cond_62
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_63

    const v11, 0x7f0800df

    .line 331
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3a

    :cond_63
    const v11, 0x7f0800db

    .line 332
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 333
    :goto_3a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_64

    const v11, 0x7f0800cd

    .line 334
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 335
    invoke-virtual {v5, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3b

    :cond_64
    const/16 v11, 0x8

    .line 336
    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 337
    :goto_3b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_65

    const v11, 0x7f0800cf

    .line 338
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 339
    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3c

    :cond_65
    const/16 v11, 0x8

    .line 340
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 341
    :goto_3c
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_66

    .line 342
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800cb

    .line 343
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3d

    :cond_66
    const/16 v11, 0x8

    .line 344
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 345
    :goto_3d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_67

    .line 346
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 347
    invoke-static {v8, v13}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3e

    :cond_67
    const/16 v11, 0x8

    .line 348
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 349
    :goto_3e
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_68

    .line 350
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800d1

    .line 351
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_68
    const/16 v11, 0x8

    .line 352
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_a
    const v11, 0x7f0800bb

    .line 353
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 354
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_69

    const v11, 0x7f0800c0

    .line 355
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3f

    .line 356
    :cond_69
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_6a

    const v11, 0x7f0800c3

    .line 357
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_3f

    :cond_6a
    const v11, 0x7f0800bf

    .line 358
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 359
    :goto_3f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_6b

    const v11, 0x7f0800c6

    .line 360
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_40

    .line 361
    :cond_6b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_6c

    const v11, 0x7f0800c9

    .line 362
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_40

    :cond_6c
    const v11, 0x7f0800c5

    .line 363
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 364
    :goto_40
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_6d

    const v11, 0x7f0800ae

    .line 365
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_41

    .line 366
    :cond_6d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_6e

    const v11, 0x7f0800b1

    .line 367
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_41

    :cond_6e
    const v11, 0x7f0800ad

    .line 368
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 369
    :goto_41
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_6f

    const v11, 0x7f0800b4

    .line 370
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_42

    .line 371
    :cond_6f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_70

    const v11, 0x7f0800b7

    .line 372
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_42

    :cond_70
    const v11, 0x7f0800b3

    .line 373
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 374
    :goto_42
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_71

    .line 375
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800ab

    .line 376
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_43

    :cond_71
    const/16 v11, 0x8

    .line 377
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 378
    :goto_43
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_72

    .line 379
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800bd

    .line 380
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_44

    :cond_72
    const/16 v11, 0x8

    .line 381
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 382
    :goto_44
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_73

    .line 383
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f0800b9

    .line 384
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_73
    const/16 v11, 0x8

    .line 385
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_b
    const v11, 0x7f08009a

    .line 386
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 387
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_74

    const v11, 0x7f0800a0

    .line 388
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_45

    .line 389
    :cond_74
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_75

    const v11, 0x7f0800a3

    .line 390
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_45

    :cond_75
    const v11, 0x7f08009f

    .line 391
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 392
    :goto_45
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_76

    const v11, 0x7f0800a6

    .line 393
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_46

    .line 394
    :cond_76
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_77

    const v11, 0x7f0800a9

    .line 395
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_46

    :cond_77
    const v11, 0x7f0800a5

    .line 396
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 397
    :goto_46
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_78

    const v11, 0x7f08008d

    .line 398
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_47

    .line 399
    :cond_78
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_79

    const v11, 0x7f080090

    .line 400
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_47

    :cond_79
    const v11, 0x7f08008c

    .line 401
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 402
    :goto_47
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_7a

    const v11, 0x7f080093

    .line 403
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_48

    .line 404
    :cond_7a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_7b

    const v11, 0x7f080096

    .line 405
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_48

    :cond_7b
    const v11, 0x7f080092

    .line 406
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 407
    :goto_48
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_7c

    .line 408
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08008a

    .line 409
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_49

    :cond_7c
    const/16 v11, 0x8

    .line 410
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 411
    :goto_49
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_7d

    .line 412
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 413
    invoke-static {v8, v13}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4a

    :cond_7d
    const/16 v11, 0x8

    .line 414
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 415
    :goto_4a
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_7e

    .line 416
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080098

    .line 417
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_7e
    const/16 v11, 0x8

    .line 418
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    :pswitch_c
    const v11, 0x7f080079

    .line 419
    invoke-static {v2, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 420
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_7f

    const v11, 0x7f08007e

    .line 421
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4b

    .line 422
    :cond_7f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v11, :cond_80

    const v11, 0x7f080081

    .line 423
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4b

    :cond_80
    const v11, 0x7f08007d

    .line 424
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 425
    :goto_4b
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_81

    const v11, 0x7f080084

    .line 426
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4c

    .line 427
    :cond_81
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v11, :cond_82

    const v11, 0x7f080087

    .line 428
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4c

    :cond_82
    const v11, 0x7f080083

    .line 429
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 430
    :goto_4c
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_83

    const v11, 0x7f08006c

    .line 431
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4d

    .line 432
    :cond_83
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v11, :cond_84

    const v11, 0x7f08006f

    .line 433
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4d

    :cond_84
    const v11, 0x7f08006b

    .line 434
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 435
    :goto_4d
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_85

    const v11, 0x7f080072

    .line 436
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4e

    .line 437
    :cond_85
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v11, :cond_86

    const v11, 0x7f080075

    .line 438
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4e

    :cond_86
    const v11, 0x7f080071

    .line 439
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 440
    :goto_4e
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_87

    .line 441
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080069

    .line 442
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_4f

    :cond_87
    const/16 v11, 0x8

    .line 443
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 444
    :goto_4f
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_88

    .line 445
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08007b

    .line 446
    invoke-static {v8, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_50

    :cond_88
    const/16 v11, 0x8

    .line 447
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 448
    :goto_50
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_89

    .line 449
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080077

    .line 450
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto/16 :goto_58

    :cond_89
    const/16 v11, 0x8

    .line 451
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_58

    .line 452
    :goto_51
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-eqz v11, :cond_8a

    const v11, 0x7f0800a0

    .line 453
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_52

    :cond_8a
    const v11, 0x7f08009f

    .line 454
    invoke-static {v3, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 455
    :goto_52
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-eqz v11, :cond_8b

    const v11, 0x7f0800a6

    .line 456
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_53

    :cond_8b
    const v11, 0x7f0800a5

    .line 457
    invoke-static {v4, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 458
    :goto_53
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-eqz v11, :cond_8c

    const v11, 0x7f08008d

    .line 459
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_54

    :cond_8c
    const v11, 0x7f08008c

    .line 460
    invoke-static {v5, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 461
    :goto_54
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v11, :cond_8d

    const v11, 0x7f080093

    .line 462
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_55

    :cond_8d
    const v11, 0x7f080092

    .line 463
    invoke-static {v6, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    .line 464
    :goto_55
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v11, :cond_8e

    .line 465
    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f08008a

    .line 466
    invoke-static {v7, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_56

    :cond_8e
    const/16 v11, 0x8

    .line 467
    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 468
    :goto_56
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v11, :cond_8f

    .line 469
    invoke-virtual {v8, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 470
    invoke-static {v8, v13}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_57

    :cond_8f
    const/16 v11, 0x8

    .line 471
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 472
    :goto_57
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v11, :cond_90

    .line 473
    invoke-virtual {v9, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    const v11, 0x7f080098

    .line 474
    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/k2;->d(Landroid/widget/ImageView;I)V

    goto :goto_58

    :cond_90
    const/16 v11, 0x8

    .line 475
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 476
    :goto_58
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/j2/a;->N0:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-nez v11, :cond_91

    sget-boolean v11, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-nez v11, :cond_91

    const/16 v11, 0x8

    .line 477
    invoke-virtual {v2, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 478
    invoke-virtual {v3, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 479
    invoke-virtual {v4, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 480
    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 481
    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_59

    .line 482
    :cond_91
    invoke-virtual {v2, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 483
    invoke-virtual {v3, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 484
    invoke-virtual {v4, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 485
    sget-object v11, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v12, 0x2d5e2b7738230125L    # 3.7026577147396817E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_92

    sget-object v11, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v12, 0x2d5e2b6f38230125L    # 3.7026427333753467E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    .line 486
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_92

    sget-object v11, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v12, 0x2d5e2b6738230125L    # 3.7026277520110117E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    .line 487
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_92

    sget-object v11, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v12, 0x2d5e2b5f38230125L    # 3.7026127706466767E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    .line 488
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_92

    sget-object v11, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v12, 0x2d5e2b5b38230125L    # 3.702605279964509E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    .line 489
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_92

    .line 490
    invoke-virtual {v5, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 491
    invoke-virtual {v6, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_92
    :goto_59
    const v11, 0x7f060068

    .line 492
    sget-object v12, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v15, 0x2d5e2b5738230125L    # 3.7025977892823416E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_93

    const v11, 0x7f060032

    .line 493
    :cond_93
    invoke-static {}, Lcom/e39/ak/e39ibus/app/k2;->b()I

    move-result v12

    .line 494
    sget-boolean v13, Lcom/e39/ak/e39ibus/app/k2;->f:Z

    if-eqz v13, :cond_94

    .line 495
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v12}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v13

    sget-object v15, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v8, v13, v15}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_5a

    .line 496
    :cond_94
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v13

    sget-object v15, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v8, v13, v15}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 497
    :goto_5a
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz v8, :cond_95

    .line 498
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v12}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v8

    sget-object v13, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v8, v13}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_5b

    .line 499
    :cond_95
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v8

    sget-object v13, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v8, v13}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 500
    :goto_5b
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->a:Z

    if-eqz v7, :cond_96

    .line 501
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v12}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v9, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_5c

    .line 502
    :cond_96
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v9, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 503
    :goto_5c
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-nez v7, :cond_98

    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v7, :cond_97

    goto :goto_5d

    .line 504
    :cond_97
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_5e

    .line 505
    :cond_98
    :goto_5d
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v12}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 506
    :goto_5e
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-nez v7, :cond_9a

    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    if-eqz v7, :cond_99

    goto :goto_5f

    .line 507
    :cond_99
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v3, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_60

    .line 508
    :cond_9a
    :goto_5f
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v12}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v3, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 509
    :goto_60
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-nez v7, :cond_9c

    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v7, :cond_9b

    goto :goto_61

    .line 510
    :cond_9b
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_62

    .line 511
    :cond_9c
    :goto_61
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v12}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 512
    :goto_62
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-nez v7, :cond_9e

    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v7, :cond_9d

    goto :goto_63

    .line 513
    :cond_9d
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v6, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_64

    .line 514
    :cond_9e
    :goto_63
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v12}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v6, v7, v8}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 515
    :goto_64
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/k2;->n:Z

    const v8, 0x3f4ccccd    # 0.8f

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v7, :cond_9f

    .line 516
    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_65

    .line 517
    :cond_9f
    invoke-virtual {v3, v9}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 518
    :goto_65
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->o:Z

    if-eqz v3, :cond_a0

    .line 519
    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_66

    .line 520
    :cond_a0
    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 521
    :goto_66
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->p:Z

    if-eqz v3, :cond_a1

    .line 522
    invoke-virtual {v5, v8}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_67

    .line 523
    :cond_a1
    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 524
    :goto_67
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->q:Z

    if-eqz v3, :cond_a2

    .line 525
    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_68

    .line 526
    :cond_a2
    invoke-virtual {v6, v9}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 527
    :goto_68
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->m:Z

    if-nez v3, :cond_a3

    .line 528
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v11}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v3

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 529
    :cond_a3
    :goto_69
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    if-nez v2, :cond_a6

    if-eqz v10, :cond_a6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f12019c

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_a6

    .line 530
    new-instance v2, Lcom/e39/ak/e39ibus/app/k2$a;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/k2$a;-><init>()V

    invoke-virtual {v10, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 531
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    .line 532
    new-instance v2, Lcom/e39/ak/e39ibus/app/k2$b;

    invoke-direct {v2, v10}, Lcom/e39/ak/e39ibus/app/k2$b;-><init>(Landroid/widget/ImageView;)V

    .line 533
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->R2:Z

    if-eqz v2, :cond_a4

    .line 534
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/k2;->k:Z

    if-nez v2, :cond_a5

    const v2, 0x7f080249

    .line 535
    invoke-virtual {v10, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 536
    invoke-virtual {v10, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 537
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lcom/e39/ak/e39ibus/app/k2$c;

    invoke-direct {v3, v10}, Lcom/e39/ak/e39ibus/app/k2$c;-><init>(Landroid/widget/ImageView;)V

    const-wide/16 v4, 0x7d0

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v2, 0x1

    .line 538
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/k2;->k:Z

    goto :goto_6a

    .line 539
    :cond_a4
    sput-boolean v14, Lcom/e39/ak/e39ibus/app/k2;->k:Z

    const v2, 0x7f080248

    .line 540
    invoke-virtual {v10, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 541
    invoke-virtual {v10, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 542
    :cond_a5
    :goto_6a
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Lcom/e39/ak/e39ibus/app/k2;->b()I

    move-result v2

    invoke-static {v1, v2}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v10, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6c

    :catch_0
    move-exception v0

    goto :goto_6b

    :catch_1
    move-exception v0

    :goto_6b
    move-object v1, v0

    .line 543
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_a6
    :goto_6c
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x639fc59d -> :sswitch_c
        -0x621ceeca -> :sswitch_b
        -0x621ceea5 -> :sswitch_a
        -0x621cedd2 -> :sswitch_9
        -0x62153381 -> :sswitch_8
        0x10a02 -> :sswitch_7
        0x10a03 -> :sswitch_6
        0x3e537c0 -> :sswitch_5
        0x3e694db -> :sswitch_4
        0x9e8a529 -> :sswitch_3
        0x78a7b0c6 -> :sswitch_2
        0x78a82525 -> :sswitch_1
        0x78b4df89 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method static b()I
    .locals 9

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-wide v7, 0x2d5e2b4638230125L    # 3.7025659538831297E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_1
    const-wide v7, 0x2d5e2b4838230125L    # 3.7025696992242135E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_2
    const-wide v7, 0x2d5e2b3738230125L    # 3.7025378638250016E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_3
    const-wide v7, 0x2d5e2b4d38230125L    # 3.702579062576923E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-wide v7, 0x2d5e2b3838230125L    # 3.7025397364955435E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_5
    const-wide v7, 0x2d5e2b3c38230125L    # 3.702547227177711E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const v1, 0x7f060033

    if-eqz v0, :cond_5

    if-eq v0, v6, :cond_5

    if-eq v0, v5, :cond_4

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_2

    if-eq v0, v2, :cond_1

    goto :goto_2

    :cond_1
    const v1, 0x7f060067

    goto :goto_2

    :cond_2
    const v1, 0x7f060023

    goto :goto_2

    :cond_3
    const v1, 0x7f0600d0

    goto :goto_2

    :cond_4
    const v1, 0x7f0600e4

    :cond_5
    :goto_2
    return v1

    :sswitch_data_0
    .sparse-switch
        0x14071 -> :sswitch_5
        0x1fa47a -> :sswitch_4
        0x206396 -> :sswitch_3
        0x41ddee3 -> :sswitch_2
        0x46044f6 -> :sswitch_1
        0x4fadc09 -> :sswitch_0
    .end sparse-switch
.end method

.method static c(Landroid/widget/ImageView;I)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    if-eq v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static d(Landroid/widget/ImageView;I)V
    .locals 1

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 3
    :cond_0
    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/k2;->c(Landroid/widget/ImageView;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

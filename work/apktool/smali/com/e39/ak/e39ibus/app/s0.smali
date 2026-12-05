.class public Lcom/e39/ak/e39ibus/app/s0;
.super Ljava/lang/Object;
.source "ActiveLights.java"


# instance fields
.field a:Landroid/app/Activity;

.field b:Landroid/view/View;

.field c:Landroid/os/CountDownTimer;

.field d:I

.field e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xc8

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/s0;->d:I

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/s0;->e:Z

    return-void
.end method

.method private b(Landroid/widget/ImageView;I)Z
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0;->a:Landroid/app/Activity;

    invoke-static {v0, p2}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p2

    if-eq p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private c(Landroid/view/View;)V
    .locals 9

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->F:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->O:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xc8

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v0, 0x96

    .line 2
    :goto_1
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/s0;->e:Z

    if-nez v1, :cond_3

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s0;->c:Landroid/os/CountDownTimer;

    if-eqz v1, :cond_2

    .line 4
    invoke-virtual {v1}, Landroid/os/CountDownTimer;->cancel()V

    .line 5
    :cond_2
    new-instance v1, Lcom/e39/ak/e39ibus/app/s0$e;

    int-to-long v6, v0

    move-object v2, v1

    move-object v3, p0

    move-wide v4, v6

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/e39/ak/e39ibus/app/s0$e;-><init>(Lcom/e39/ak/e39ibus/app/s0;JJLandroid/view/View;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/s0;->c:Landroid/os/CountDownTimer;

    const/4 p1, 0x1

    .line 6
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/s0;->e:Z

    .line 7
    invoke-virtual {v1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "ms start"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "indicTimer"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;Landroid/view/View;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1
    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/s0;->a:Landroid/app/Activity;

    const v3, 0x7f090257

    .line 2
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout;

    const v4, 0x7f090256

    .line 3
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RelativeLayout;

    const v5, 0x7f09022e

    .line 4
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/RelativeLayout;

    .line 5
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    if-eqz v3, :cond_34

    if-eqz v4, :cond_34

    if-eqz v5, :cond_34

    .line 6
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v7, 0x7f120240

    invoke-virtual {v2, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    invoke-interface {v6, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 7
    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-lez v2, :cond_0

    .line 8
    invoke-virtual {v3, v8}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v9, 0x7f0c007c

    invoke-virtual {v2, v9, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 10
    invoke-virtual {v3, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    :goto_0
    const v3, 0x7f090313

    .line 11
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/ImageView;

    const v10, 0x7f090314

    .line 12
    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    const-string v12, "AngleEyes"

    .line 13
    invoke-interface {v6, v12, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_2

    const v12, 0x7f080216

    .line 14
    invoke-direct {v0, v9, v12}, Lcom/e39/ak/e39ibus/app/s0;->b(Landroid/widget/ImageView;I)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 15
    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    const v12, 0x7f080217

    .line 16
    invoke-direct {v0, v11, v12}, Lcom/e39/ak/e39ibus/app/s0;->b(Landroid/widget/ImageView;I)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 17
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_2
    const v12, 0x7f08021a

    .line 18
    invoke-direct {v0, v9, v12}, Lcom/e39/ak/e39ibus/app/s0;->b(Landroid/widget/ImageView;I)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 19
    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_3
    const v12, 0x7f08021b

    .line 20
    invoke-direct {v0, v11, v12}, Lcom/e39/ak/e39ibus/app/s0;->b(Landroid/widget/ImageView;I)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 21
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 22
    :cond_4
    :goto_1
    new-instance v12, Lcom/e39/ak/e39ibus/app/s0$a;

    invoke-direct {v12, v0, v6, v9, v11}, Lcom/e39/ak/e39ibus/app/s0$a;-><init>(Lcom/e39/ak/e39ibus/app/s0;Landroid/content/SharedPreferences;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 23
    new-instance v12, Lcom/e39/ak/e39ibus/app/s0$b;

    invoke-direct {v12, v0, v6, v9, v11}, Lcom/e39/ak/e39ibus/app/s0$b;-><init>(Lcom/e39/ak/e39ibus/app/s0;Landroid/content/SharedPreferences;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 24
    sget-boolean v12, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    const/16 v13, 0x8

    if-eqz v12, :cond_5

    .line 25
    invoke-virtual {v9, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 26
    invoke-virtual {v11, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    .line 27
    :cond_5
    sget-boolean v12, Lcom/e39/ak/e39ibus/app/o1$n;->g:Z

    if-eqz v12, :cond_6

    .line 28
    invoke-virtual {v9, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 29
    :cond_6
    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 30
    :goto_2
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->g:Z

    if-eqz v9, :cond_7

    .line 31
    invoke-virtual {v11, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    .line 32
    :cond_7
    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 33
    :goto_3
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->e:Z

    const v11, 0x7f090266

    const v12, 0x7f090265

    if-eqz v9, :cond_8

    .line 34
    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    .line 35
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_5

    .line 36
    :cond_8
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->k:Z

    if-eqz v9, :cond_9

    .line 37
    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 38
    :cond_9
    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 39
    :goto_4
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->l:Z

    if-eqz v9, :cond_a

    .line 40
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_5

    .line 41
    :cond_a
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 42
    :goto_5
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->f:Z

    const v14, 0x7f090212

    const v15, 0x7f090211

    if-eqz v9, :cond_b

    .line 43
    invoke-virtual {v2, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    .line 44
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7

    .line 45
    :cond_b
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->m:Z

    if-eqz v9, :cond_c

    .line 46
    invoke-virtual {v2, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    .line 47
    :cond_c
    invoke-virtual {v2, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 48
    :goto_6
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->n:Z

    if-eqz v9, :cond_d

    .line 49
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7

    .line 50
    :cond_d
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 51
    :goto_7
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->o:Z

    const v7, 0x7f0901e7

    const v14, 0x7f0901e6

    if-eqz v9, :cond_e

    .line 52
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    .line 53
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9

    .line 54
    :cond_e
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->q:Z

    if-eqz v9, :cond_f

    .line 55
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8

    .line 56
    :cond_f
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 57
    :goto_8
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->p:Z

    if-eqz v9, :cond_10

    .line 58
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9

    .line 59
    :cond_10
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 60
    :goto_9
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->T:Z

    if-eqz v9, :cond_14

    .line 61
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v9, :cond_11

    .line 62
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 63
    :cond_11
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->H:Z

    if-eqz v3, :cond_12

    .line 64
    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 65
    :cond_12
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->I:Z

    if-eqz v3, :cond_13

    .line 66
    invoke-virtual {v2, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 67
    :cond_13
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->J:Z

    if-eqz v3, :cond_14

    .line 68
    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 69
    :cond_14
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->S:Z

    if-eqz v3, :cond_18

    .line 70
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v3, :cond_15

    .line 71
    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 72
    :cond_15
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->H:Z

    if-eqz v3, :cond_16

    .line 73
    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 74
    :cond_16
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->I:Z

    if-eqz v3, :cond_17

    const v3, 0x7f090212

    .line 75
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 76
    :cond_17
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->J:Z

    if-eqz v3, :cond_18

    .line 77
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    .line 78
    :cond_18
    invoke-virtual {v4}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_19

    .line 79
    invoke-virtual {v4, v8}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    goto :goto_a

    .line 80
    :cond_19
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0c007b

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 81
    invoke-virtual {v4, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    :goto_a
    const v3, 0x7f090315

    .line 82
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const v4, 0x7f090316

    .line 83
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 84
    new-instance v7, Lcom/e39/ak/e39ibus/app/s0$c;

    invoke-direct {v7, v0, v6, v1}, Lcom/e39/ak/e39ibus/app/s0$c;-><init>(Lcom/e39/ak/e39ibus/app/s0;Landroid/content/SharedPreferences;Landroid/app/Activity;)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    new-instance v7, Lcom/e39/ak/e39ibus/app/s0$d;

    invoke-direct {v7, v0, v6, v1}, Lcom/e39/ak/e39ibus/app/s0$d;-><init>(Lcom/e39/ak/e39ibus/app/s0;Landroid/content/SharedPreferences;Landroid/app/Activity;)V

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-eqz v6, :cond_1a

    .line 87
    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 88
    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_c

    .line 89
    :cond_1a
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1$n;->i:Z

    if-eqz v6, :cond_1b

    .line 90
    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_b

    .line 91
    :cond_1b
    invoke-virtual {v3, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 92
    :goto_b
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->j:Z

    if-eqz v3, :cond_1c

    .line 93
    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_c

    .line 94
    :cond_1c
    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 95
    :goto_c
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->s:Z

    const v4, 0x7f0901e9

    const v6, 0x7f0901e8

    if-eqz v3, :cond_1d

    .line 96
    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 97
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_e

    .line 98
    :cond_1d
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->t:Z

    if-eqz v3, :cond_1e

    .line 99
    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d

    .line 100
    :cond_1e
    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 101
    :goto_d
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->u:Z

    if-eqz v3, :cond_1f

    .line 102
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_e

    .line 103
    :cond_1f
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 104
    :goto_e
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->z:Z

    const v7, 0x7f090102

    if-eqz v3, :cond_20

    .line 105
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_10

    .line 106
    :cond_20
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->A:Z

    if-nez v3, :cond_22

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->B:Z

    if-nez v3, :cond_22

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->C:Z

    if-eqz v3, :cond_21

    goto :goto_f

    .line 107
    :cond_21
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    goto :goto_10

    .line 108
    :cond_22
    :goto_f
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 109
    :goto_10
    sget-char v3, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    const/16 v7, 0x52

    const v9, 0x7f090387

    const v10, 0x7f090386

    if-ne v3, v7, :cond_23

    .line 110
    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 111
    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_12

    .line 112
    :cond_23
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->D:Z

    if-eqz v3, :cond_24

    .line 113
    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_11

    .line 114
    :cond_24
    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 115
    :goto_11
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->E:Z

    if-eqz v3, :cond_25

    .line 116
    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_12

    .line 117
    :cond_25
    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 118
    :goto_12
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->U:Z

    if-eqz v3, :cond_28

    .line 119
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v3, :cond_26

    const v3, 0x7f090315

    .line 120
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 121
    :cond_26
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->K:Z

    if-eqz v3, :cond_27

    .line 122
    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 123
    :cond_27
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->P:Z

    if-eqz v3, :cond_28

    .line 124
    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 125
    :cond_28
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->V:Z

    if-eqz v3, :cond_2b

    .line 126
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v3, :cond_29

    const v3, 0x7f090316

    .line 127
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 128
    :cond_29
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->K:Z

    if-eqz v3, :cond_2a

    .line 129
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/view/View;->setVisibility(I)V

    .line 130
    :cond_2a
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->P:Z

    if-eqz v3, :cond_2b

    .line 131
    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    :cond_2b
    if-eqz p3, :cond_34

    .line 132
    invoke-virtual {v5}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_2c

    .line 133
    invoke-virtual {v5, v8}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_13

    .line 134
    :cond_2c
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c007d

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 135
    invoke-virtual {v5, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 136
    :goto_13
    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 137
    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/s0;->b:Landroid/view/View;

    .line 138
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->y:Z

    const v3, 0x7f09022c

    const v4, 0x7f09022d

    if-nez v2, :cond_32

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->x:Z

    if-eqz v2, :cond_2d

    goto :goto_14

    .line 139
    :cond_2d
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    if-eqz v2, :cond_2e

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    if-eqz v2, :cond_2e

    .line 140
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    .line 141
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    .line 142
    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/s0;->c(Landroid/view/View;)V

    goto :goto_15

    .line 143
    :cond_2e
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    if-eqz v2, :cond_2f

    .line 144
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    .line 145
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    .line 146
    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/s0;->c(Landroid/view/View;)V

    goto :goto_15

    .line 147
    :cond_2f
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    if-eqz v2, :cond_30

    .line 148
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    .line 149
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    .line 150
    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/s0;->c(Landroid/view/View;)V

    goto :goto_15

    .line 151
    :cond_30
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    .line 152
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    .line 153
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/s0;->c:Landroid/os/CountDownTimer;

    if-eqz v2, :cond_31

    .line 154
    invoke-virtual {v2}, Landroid/os/CountDownTimer;->cancel()V

    :cond_31
    const/4 v2, 0x4

    .line 155
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_15

    .line 156
    :cond_32
    :goto_14
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->x:Z

    if-eqz v2, :cond_33

    .line 157
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    .line 158
    :cond_33
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1$n;->y:Z

    if-eqz v2, :cond_34

    .line 159
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_34
    :goto_15
    return-void
.end method

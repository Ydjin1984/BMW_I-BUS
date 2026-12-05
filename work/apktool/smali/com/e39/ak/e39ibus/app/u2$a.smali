.class public final Lcom/e39/ak/e39ibus/app/u2$a;
.super Landroid/content/BroadcastReceiver;
.source "SportMode.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/u2;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/u2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/u2$a;->a:Lcom/e39/ak/e39ibus/app/u2;

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static synthetic a(Landroid/content/Intent;Lcom/e39/ak/e39ibus/app/u2;Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/u2$a;->c(Landroid/content/Intent;Lcom/e39/ak/e39ibus/app/u2;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic b(Landroid/content/Intent;Le/t/d/r;Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/u2$a;->d(Landroid/content/Intent;Le/t/d/r;Lcom/e39/ak/e39ibus/app/u2;)V

    return-void
.end method

.method private static final c(Landroid/content/Intent;Lcom/e39/ak/e39ibus/app/u2;Landroid/content/Context;)V
    .locals 26

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-wide v3, 0x2d5e6e5238230125L    # 3.7347084710639045E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x2d5e6e4a38230125L    # 3.7346934896995695E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x2d5e6e4338230125L    # 3.7346803810057763E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p2

    invoke-static {v4, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_39

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->l2()Z

    move-result v3

    if-eqz v3, :cond_39

    .line 2
    invoke-virtual/range {p0 .. p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5e6e3a38230125L    # 3.7346635269708995E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const v12, 0x7f12037f

    const v14, 0x7f1200a7

    const v15, 0x7f1201e0

    const v9, 0x7f12033f

    const/4 v6, 0x1

    if-eqz v3, :cond_26

    .line 3
    new-instance v3, Le/t/d/r;

    invoke-direct {v3}, Le/t/d/r;-><init>()V

    .line 4
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-static {v8}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v16, 0x2d5e6e0d38230125L    # 3.734579256796515E-90

    .line 5
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 6
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v10

    invoke-virtual {v2, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 7
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v10

    invoke-virtual {v2, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v10

    new-instance v11, Lcom/e39/ak/e39ibus/app/w;

    invoke-direct {v11, v1, v3, v2}, Lcom/e39/ak/e39ibus/app/w;-><init>(Landroid/content/Intent;Le/t/d/r;Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v10, v11}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    :goto_0
    const-wide v16, 0x2d5e6e0038230125L    # 3.7345549120794706E-90

    .line 9
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v11

    const/16 v5, 0x20

    const-wide v18, 0x3ffccccccccccccdL    # 1.8

    if-eqz v11, :cond_4

    .line 10
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v2, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2

    .line 11
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v2, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    const-wide v20, 0x2d5e6ef438230125L    # 3.7350118436916886E-90

    .line 12
    invoke-static/range {v20 .. v21}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v20, v8

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-int v7, v7

    .line 13
    sget-object v8, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v21, 0x2d5e6ee838230125L    # 3.734989371645186E-90

    invoke-static/range {v21 .. v22}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_c

    if-eqz v8, :cond_3

    int-to-double v7, v7

    .line 14
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v18

    int-to-double v13, v5

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v7, v13

    double-to-int v7, v7

    :cond_3
    int-to-float v7, v7

    .line 15
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->d2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v8

    invoke-static {v8}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v7, v8, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    goto :goto_1

    :cond_4
    move-object/from16 v20, v8

    :goto_1
    const-wide v7, 0x2d5e6ee538230125L    # 3.7349837536335604E-90

    .line 16
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    const/16 v8, 0x3e8

    const/16 v14, 0x64

    if-eqz v7, :cond_a

    const-wide v22, 0x2d5e6eda38230125L    # 3.7349631542575998E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 17
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v2, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 18
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v2, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_c

    :cond_5
    const-wide v22, 0x2d5e6ec838230125L    # 3.734929446187846E-90

    .line 19
    :try_start_2
    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-nez v10, :cond_6

    const-wide v22, 0x4050d02f837b4a23L    # 67.2529

    .line 20
    sget-wide v24, Lcom/e39/ak/e39ibus/app/o1;->b0:D

    mul-double v24, v24, v22

    int-to-float v7, v7

    int-to-float v13, v8

    div-float/2addr v7, v13

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    mul-double v24, v24, v7

    const/16 v7, 0x136

    int-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    add-double v7, v24, v7

    double-to-int v7, v7

    goto :goto_2

    :cond_6
    const/16 v7, -0x1f4

    :goto_2
    const-wide v8, 0x2d5e6eb938230125L    # 3.734901356129718E-90

    .line 21
    :try_start_3
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/16 v9, 0x226

    if-le v8, v9, :cond_7

    .line 22
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->i0:Z

    const/4 v13, 0x0

    goto :goto_3

    :cond_7
    const/16 v9, 0x96

    if-ge v8, v9, :cond_8

    const/16 v13, 0x64

    goto :goto_3

    :cond_8
    sub-int/2addr v8, v9

    mul-int/lit8 v8, v8, 0x64

    .line 23
    div-int/lit16 v8, v8, 0x190

    rsub-int/lit8 v13, v8, 0x64

    .line 24
    :goto_3
    sput v13, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    .line 25
    sget-object v8, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v24, 0x2d5e6eaf38230125L    # 3.734882629424299E-90

    invoke-static/range {v24 .. v25}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v8, :cond_9

    if-nez v10, :cond_9

    int-to-double v7, v7

    .line 26
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v18

    int-to-double v9, v5

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v7, v9

    double-to-int v7, v7

    goto :goto_5

    :catch_0
    move-exception v0

    move-object v5, v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v5, v0

    const/16 v7, -0x1f4

    .line 27
    :goto_4
    :try_start_4
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    :cond_9
    :goto_5
    const/16 v5, -0x64

    if-lt v7, v5, :cond_a

    .line 28
    iput-boolean v6, v3, Le/t/d/r;->b:Z

    int-to-float v3, v7

    .line 29
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->e2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 30
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->H:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_c

    :cond_a
    const-wide v7, 0x2d5e6ea838230125L    # 3.734869520730506E-90

    .line 31
    :try_start_5
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    const-wide v7, 0x2d5e6e9f38230125L    # 3.734852666695629E-90

    .line 32
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-int v13, v7

    goto :goto_6

    :cond_b
    const/4 v13, 0x0

    :goto_6
    const-wide v7, 0x2d5e6e9238230125L    # 3.7348283219785846E-90

    .line 33
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 34
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v5, 0x7f120339

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 35
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    const-wide v7, 0x2d5e6e8438230125L    # 3.7348021045909983E-90

    .line 36
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-int v3, v7

    sub-int/2addr v3, v13

    int-to-float v3, v3

    .line 37
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->b2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    :cond_d
    const-wide v7, 0x2d5e6d7e38230125L    # 3.7343114649090266E-90

    .line 38
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 39
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->c2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v3

    if-eqz v3, :cond_e

    const-wide v7, 0x2d5e6d6938230125L    # 3.734272138827647E-90

    .line 40
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-int v3, v7

    sub-int/2addr v3, v13

    int-to-float v3, v3

    .line 41
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->c2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    :cond_e
    const-wide v7, 0x2d5e6d5838230125L    # 3.7342403034284353E-90

    .line 42
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 43
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    .line 44
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f
    const-wide v7, 0x2d5e6d5038230125L    # 3.7342253220641003E-90

    .line 45
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-int v3, v7

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/u2;->G3(I)V

    .line 46
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->o2()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->h2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    :cond_10
    const-wide v7, 0x2d5e6d4838230125L    # 3.7342103406997652E-90

    .line 47
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v15}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_14

    .line 48
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v5, 0x7f1203da

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 49
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_11
    const-wide v7, 0x2d5e6d4238230125L    # 3.734199104676514E-90

    .line 50
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v3, v7

    .line 51
    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v7, 0x2d5e6d3438230125L    # 3.7341728872889277E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    const v5, 0x3f1f122b

    mul-float v3, v3, v5

    .line 52
    :cond_12
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->i2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 53
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->u2()Z

    move-result v5

    if-eqz v5, :cond_13

    float-to-int v5, v3

    .line 54
    invoke-virtual {v2, v5}, Lcom/e39/ak/e39ibus/app/u2;->Y1(I)V

    .line 55
    :cond_13
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->s2()Landroid/widget/TextView;

    move-result-object v5
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    if-eqz v5, :cond_14

    .line 56
    :try_start_6
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v7, 0x2d5e6d3038230125L    # 3.73416539660676E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2d5e6d2b38230125L    # 3.734156033254051E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    float-to-int v3, v3

    if-ge v5, v3, :cond_14

    .line 57
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->s2()Landroid/widget/TextView;

    move-result-object v7

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v5, v7}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 58
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-wide v7, 0x2d5e6d2538230125L    # 3.7341447972307996E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v7, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_7

    :catch_2
    move-exception v0

    move-object v3, v0

    .line 59
    :try_start_7
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :cond_14
    :goto_7
    const-wide v7, 0x2d5e6d1c38230125L    # 3.7341279431959227E-90

    .line 60
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    const-wide v7, 0x2d5e6d1038230125L    # 3.73410547114942E-90

    .line 61
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 62
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v5, 0x7f120425

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 63
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_15
    const-wide v7, 0x2d5e6d0538230125L    # 3.7340848717734595E-90

    .line 64
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    .line 65
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/q2;->p:Z

    if-eqz v3, :cond_16

    const-wide v9, 0x3ff5c28f5c28f5c3L    # 1.36

    mul-double v18, v7, v9

    .line 66
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->o2()I

    move-result v3
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    int-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v18, v18, v9

    const/16 v3, 0x254e

    int-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double v9, v18, v9

    :goto_8
    double-to-float v3, v9

    goto :goto_9

    .line 67
    :cond_16
    :try_start_8
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->o2()I

    move-result v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    int-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v7

    const/16 v3, 0x254e

    int-to-double v11, v3

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v9, v11

    goto :goto_8

    :goto_9
    const v9, 0x7f120290

    .line 68
    :try_start_9
    invoke-virtual {v2, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v9, v20

    invoke-interface {v9, v10, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_17

    const-wide v9, 0x3ff5b16d2aa5c5f8L    # 1.355817

    div-double/2addr v7, v9

    :cond_17
    double-to-float v9, v7

    .line 69
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->j2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v10

    invoke-static {v10}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v9, v10, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 70
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->f2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v10

    invoke-static {v10}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v10, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    double-to-int v10, v7

    .line 71
    invoke-virtual {v2, v10}, Lcom/e39/ak/e39ibus/app/u2;->H3(I)V

    .line 72
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->r2()Landroid/widget/TextView;

    move-result-object v11

    if-eqz v11, :cond_1c

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->t2()Landroid/widget/TextView;

    move-result-object v11
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    if-eqz v11, :cond_1c

    .line 73
    :try_start_a
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    if-eqz v11, :cond_1a

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    if-eqz v11, :cond_1a

    .line 74
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result v11

    cmpl-float v11, v3, v11

    if-lez v11, :cond_18

    .line 75
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v11, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v2, v11, v12}, Lcom/e39/ak/e39ibus/app/u2;->E3(J)V

    .line 77
    :cond_18
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result v11

    float-to-double v11, v11

    cmpl-double v19, v7, v11

    if-lez v19, :cond_19

    .line 78
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v9, v11, v6}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v2, v11, v12}, Lcom/e39/ak/e39ibus/app/u2;->E3(J)V

    .line 80
    :cond_19
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->m2()J

    move-result-wide v11

    const/16 v9, 0x1388

    int-to-long v5, v9

    add-long/2addr v11, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long v9, v11, v5

    if-gez v9, :cond_1a

    .line 81
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v6, 0x0

    const/4 v9, 0x0

    invoke-virtual {v2, v6, v5, v9}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 82
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v6, v5, v9}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 83
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v11, 0x2d5e6dfe38230125L    # 3.734551166738387E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    const-wide v11, 0x2d5e6df138230125L    # 3.7345268220213424E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v6, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    int-to-float v5, v5

    cmpg-float v5, v5, v3

    if-gez v5, :cond_1b

    float-to-int v3, v3

    .line 84
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->r2()Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v5, v6}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 85
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-wide v11, 0x2d5e6df338230125L    # 3.734530567362426E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 86
    :cond_1b
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v5, 0x2d5e6dea38230125L    # 3.7345137133275493E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v11, 0x2d5e6ddc38230125L    # 3.734487495939963E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    int-to-double v5, v3

    cmpg-double v3, v5, v7

    if-gez v3, :cond_1c

    .line 87
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->t2()Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 88
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-wide v5, 0x2d5e6dde38230125L    # 3.7344912412810468E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    goto :goto_a

    :catch_3
    move-exception v0

    move-object v3, v0

    .line 89
    :try_start_b
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1c
    :goto_a
    const/4 v3, 0x1

    goto :goto_b

    :cond_1d
    const/4 v3, 0x0

    :goto_b
    const/4 v5, 0x6

    const-wide v6, 0x2d5e6dd038230125L    # 3.7344650238934605E-90

    .line 90
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1e

    const-wide v6, 0x2d5e6dc838230125L    # 3.7344500425291255E-90

    .line 91
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-int v6, v6

    goto :goto_c

    :cond_1e
    const/16 v6, 0x64

    :goto_c
    const-wide v7, 0x2d5e6dc038230125L    # 3.7344350611647905E-90

    .line 92
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_25

    if-nez v3, :cond_25

    .line 93
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v7, 0x7f120425

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    .line 94
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1f
    const-wide v7, 0x2d5e6dbb38230125L    # 3.734425697812081E-90

    .line 95
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    rsub-int/lit8 v3, v6, 0x64

    mul-int/lit16 v3, v3, 0xf0

    .line 96
    div-int/2addr v3, v14

    add-int/lit16 v3, v3, 0xc8

    const-wide v9, 0x402d666666666666L    # 14.7

    div-double/2addr v7, v9

    const-wide v9, 0x3fe851eb851eb852L    # 0.76

    mul-double v7, v7, v9

    .line 97
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->o2()I

    move-result v6
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5

    int-to-double v9, v6

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    int-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v5

    const/16 v5, 0x1e

    int-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v5

    int-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v5

    const/16 v3, 0x3e8

    int-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v5

    const/16 v3, 0x254e

    int-to-double v5, v3

    .line 98
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    :try_start_c
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->o2()I

    move-result v3
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_5

    int-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v9

    .line 99
    :try_start_d
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/q2;->p:Z

    if-eqz v3, :cond_20

    const-wide v9, 0x3ff5c28f5c28f5c3L    # 1.36

    mul-double v7, v7, v9

    :cond_20
    double-to-float v3, v7

    .line 100
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->f2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v9

    invoke-static {v9}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v10, 0x1

    invoke-virtual {v2, v3, v9, v10}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    double-to-float v9, v5

    .line 101
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->j2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v9, v11, v10}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    double-to-int v10, v5

    .line 102
    invoke-virtual {v2, v10}, Lcom/e39/ak/e39ibus/app/u2;->H3(I)V

    .line 103
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->r2()Landroid/widget/TextView;

    move-result-object v11

    if-eqz v11, :cond_25

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->t2()Landroid/widget/TextView;

    move-result-object v11
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5

    if-eqz v11, :cond_25

    .line 104
    :try_start_e
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    if-eqz v11, :cond_23

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    if-eqz v11, :cond_23

    .line 105
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result v11

    float-to-double v11, v11

    cmpl-double v14, v7, v11

    if-lez v14, :cond_21

    .line 106
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v11

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v12, 0x1

    invoke-virtual {v2, v3, v11, v12}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 107
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v2, v11, v12}, Lcom/e39/ak/e39ibus/app/u2;->E3(J)V

    .line 108
    :cond_21
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result v3

    float-to-double v11, v3

    cmpl-double v3, v5, v11

    if-lez v3, :cond_22

    .line 109
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v11, 0x1

    invoke-virtual {v2, v9, v3, v11}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 110
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v2, v11, v12}, Lcom/e39/ak/e39ibus/app/u2;->E3(J)V

    .line 111
    :cond_22
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->m2()J

    move-result-wide v11

    const/16 v3, 0x1388

    int-to-long v13, v3

    add-long/2addr v11, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    cmp-long v3, v11, v13

    if-gez v3, :cond_23

    .line 112
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-virtual {v2, v9, v3, v11}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 113
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v9, v3, v11}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 114
    :cond_23
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v11, 0x2d5e6db238230125L    # 3.734408843777204E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x2d5e6da538230125L    # 3.73438449906016E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v3, v9, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    int-to-double v11, v3

    cmpg-double v3, v11, v7

    if-gez v3, :cond_24

    double-to-int v3, v7

    .line 115
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->r2()Landroid/widget/TextView;

    move-result-object v8

    invoke-static {v8}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v7, v8}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 116
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-wide v8, 0x2d5e6da738230125L    # 3.7343882444012435E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v8, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 117
    :cond_24
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v7, 0x2d5e6d9e38230125L    # 3.7343713903663667E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2d5e6d9038230125L    # 3.7343451729787804E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    int-to-double v7, v3

    cmpg-double v3, v7, v5

    if-gez v3, :cond_25

    .line 118
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->t2()Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 119
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-wide v5, 0x2d5e6d9238230125L    # 3.734348918319864E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_4

    goto :goto_d

    :catch_4
    move-exception v0

    move-object v3, v0

    .line 120
    :try_start_f
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_5

    goto :goto_d

    :catch_5
    move-exception v0

    move-object v3, v0

    .line 121
    :try_start_10
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :cond_25
    :goto_d
    sget-object v3, Le/o;->a:Le/o;

    .line 122
    :cond_26
    invoke-virtual/range {p0 .. p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5e6d8438230125L    # 3.734322700932278E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_c

    if-eqz v3, :cond_36

    const-wide v5, 0x2d5e6c6038230125L    # 3.73377588113405E-90

    .line 123
    :try_start_11
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_31

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v5, 0x7f120425

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_31

    const-wide v5, 0x2d5e6c3e38230125L    # 3.733712210335626E-90

    .line 124
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_9

    int-to-double v5, v3

    .line 125
    :try_start_12
    sget v7, Lcom/e39/ak/e39ibus/app/q2;->r:I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_6

    int-to-double v7, v7

    const-wide v9, 0x3fe6666666666666L    # 0.7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    cmpl-double v9, v5, v7

    if-lez v9, :cond_28

    :try_start_13
    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_27

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    goto :goto_e

    :cond_27
    const/4 v5, 0x0

    :goto_e
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    sget v7, Lcom/e39/ak/e39ibus/app/j2/a;->E0:I
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_6

    int-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    cmpg-double v9, v5, v7

    if-gez v9, :cond_28

    .line 126
    :try_start_14
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->n2()I

    move-result v3
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_6

    goto :goto_f

    :catch_6
    move-exception v0

    move-object v5, v0

    .line 127
    :try_start_15
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 128
    :cond_28
    :goto_f
    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/u2;->F3(I)V

    int-to-float v5, v3

    .line 129
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->f2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v6

    invoke-static {v6}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v7, 0x0

    invoke-virtual {v2, v5, v6, v7}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 130
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/q2;->p:Z
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_9

    if-eqz v6, :cond_29

    int-to-double v6, v3

    .line 131
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v8, 0x3ff5c28f5c28f5c3L    # 1.36

    div-double/2addr v6, v8

    double-to-int v6, v6

    goto :goto_10

    :cond_29
    move v6, v3

    .line 132
    :goto_10
    :try_start_16
    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    const-wide v8, 0x2d5e6c1438230125L    # 3.733633558172867E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2a

    const/16 v7, 0x254e

    mul-int/lit16 v6, v6, 0x254e

    .line 133
    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    const-wide v8, 0x2d5e6c1738230125L    # 3.733639176184493E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    div-int/2addr v6, v7

    .line 134
    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    const-wide v8, 0x2d5e6cfc38230125L    # 3.7340680177385826E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    const/16 v8, 0x5dc

    if-ge v7, v8, :cond_2b

    sget v7, Lcom/e39/ak/e39ibus/app/q2;->a:I

    if-lt v6, v7, :cond_2b

    .line 135
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->p2()I

    move-result v6

    goto :goto_11

    :cond_2a
    const/16 v7, 0x254e

    mul-int/lit16 v6, v6, 0x254e

    .line 136
    div-int/lit16 v6, v6, 0x7d0

    .line 137
    :cond_2b
    :goto_11
    invoke-static/range {p2 .. p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-wide v7, 0x2d5e6ce538230125L    # 3.7340249463161194E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const v7, 0x7f120290

    .line 138
    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-interface {v4, v7, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_9

    if-nez v4, :cond_2c

    int-to-double v6, v6

    .line 139
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v8, 0x3ff5b16d2aa5c5f8L    # 1.355817

    div-double/2addr v6, v8

    double-to-int v6, v6

    .line 140
    :cond_2c
    :try_start_17
    invoke-virtual {v2, v6}, Lcom/e39/ak/e39ibus/app/u2;->H3(I)V

    int-to-float v4, v6

    .line 141
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->j2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v7

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v8, 0x0

    invoke-virtual {v2, v4, v7, v8}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 142
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->r2()Landroid/widget/TextView;

    move-result-object v7

    if-eqz v7, :cond_31

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->t2()Landroid/widget/TextView;

    move-result-object v7
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_9

    if-eqz v7, :cond_31

    .line 143
    :try_start_18
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v7

    if-eqz v7, :cond_2f

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v7

    if-eqz v7, :cond_2f

    .line 144
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v7

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result v7

    cmpl-float v7, v5, v7

    if-lez v7, :cond_2d

    .line 145
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v7

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v8, 0x0

    invoke-virtual {v2, v5, v7, v8}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 146
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Lcom/e39/ak/e39ibus/app/u2;->E3(J)V

    .line 147
    :cond_2d
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/github/anastr/speedviewlib/a;->getSpeed()F

    move-result v5

    cmpl-float v5, v4, v5

    if-lez v5, :cond_2e

    .line 148
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v7, 0x0

    invoke-virtual {v2, v4, v5, v7}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 149
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/u2;->E3(J)V

    .line 150
    :cond_2e
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->m2()J

    move-result-wide v4

    const/16 v7, 0x1388

    int-to-long v7, v7

    add-long/2addr v4, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v9, v4, v7

    if-gez v9, :cond_2f

    .line 151
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual {v2, v5, v4, v7}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 152
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v5, v4, v7}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 153
    :cond_2f
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v7, 0x2d5e6cc038230125L    # 3.73395565750607E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0x2d5e6cbb38230125L    # 3.7339462941533606E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v5, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ge v4, v3, :cond_30

    .line 154
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->r2()Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 155
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-wide v7, 0x2d5e6cb538230125L    # 3.7339350581301093E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 156
    :cond_30
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v4, 0x2d5e6cac38230125L    # 3.7339182040952325E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x2d5e6ca638230125L    # 3.733906968071981E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-ge v3, v6, :cond_31

    .line 157
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->t2()Landroid/widget/TextView;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 158
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-wide v4, 0x2d5e6ca038230125L    # 3.73389573204873E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_7

    goto :goto_12

    :catch_7
    move-exception v0

    move-object v3, v0

    .line 159
    :try_start_19
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :cond_31
    :goto_12
    const-wide v3, 0x2d5e6c9a38230125L    # 3.7338844960254787E-90

    .line 160
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v4, 0x7f1200a7

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_32

    const-wide v3, 0x2d5e737238230125L    # 3.737165414814847E-90

    .line 161
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->d2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5, v4}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    :cond_32
    const-wide v3, 0x2d5e734a38230125L    # 3.737090507993172E-90

    .line 162
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v4, 0x7f1203da

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v15}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_34

    const-wide v3, 0x2d5e732038230125L    # 3.737011855830413E-90

    .line 163
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->i2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 164
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->u2()Z

    move-result v3

    if-eqz v3, :cond_33

    const-wide v3, 0x2d5e73fe38230125L    # 3.7374275886907097E-90

    .line 165
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/u2;->Y1(I)V

    .line 166
    :cond_33
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->s2()Landroid/widget/TextView;

    move-result-object v3
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_9

    if-eqz v3, :cond_34

    .line 167
    :try_start_1a
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v4, 0x2d5e73d438230125L    # 3.737348936527951E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e73cf38230125L    # 3.7373395731752415E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const-wide v4, 0x2d5e73c938230125L    # 3.7373283371519903E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ge v3, v4, :cond_34

    const-wide v3, 0x2d5e73a738230125L    # 3.7372646663535664E-90

    .line 168
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->s2()Landroid/widget/TextView;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 169
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-wide v4, 0x2d5e727d38230125L    # 3.736706610532087E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e727438230125L    # 3.7366897564972102E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_8

    goto :goto_13

    :catch_8
    move-exception v0

    move-object v3, v0

    .line 170
    :try_start_1b
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :cond_34
    :goto_13
    const-wide v3, 0x2d5e725238230125L    # 3.7366260856987864E-90

    .line 171
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v4, 0x7f12037f

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    const-wide v3, 0x2d5e722e38230125L    # 3.736558669559279E-90

    .line 172
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->h2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    :cond_35
    const-wide v3, 0x2d5e720a38230125L    # 3.7364912534197713E-90

    .line 173
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->a2()Ljava/util/ArrayList;

    move-result-object v3

    const v4, 0x7f12033f

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_36

    const-wide v3, 0x2d5e72e638230125L    # 3.736903240938984E-90

    .line 174
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/16 v4, -0x1f4

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->e2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_9

    goto :goto_14

    :catch_9
    move-exception v0

    move-object v3, v0

    .line 175
    :try_start_1c
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 176
    :cond_36
    :goto_14
    invoke-virtual/range {p0 .. p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e72c238230125L    # 3.7368358247994766E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v15}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_c

    if-eqz v3, :cond_39

    const-wide v3, 0x2d5e729538230125L    # 3.736751554625092E-90

    .line 177
    :try_start_1d
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_38

    const-wide v3, 0x2d5e729338230125L    # 3.7367478092840084E-90

    .line 178
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->i2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v5, v4}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    .line 179
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->u2()Z

    move-result v3

    if-eqz v3, :cond_37

    const-wide v5, 0x2d5e728938230125L    # 3.7367290825785896E-90

    .line 180
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/u2;->Y1(I)V

    .line 181
    :cond_37
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->s2()Landroid/widget/TextView;

    move-result-object v3
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_b

    if-eqz v3, :cond_38

    .line 182
    :try_start_1e
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v4, 0x2d5e728738230125L    # 3.736725337237506E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e717e38230125L    # 3.7362290795439085E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const-wide v4, 0x2d5e717838230125L    # 3.7362178435206573E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-ge v3, v4, :cond_38

    const-wide v3, 0x2d5e717638230125L    # 3.7362140981795735E-90

    .line 183
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->s2()Landroid/widget/TextView;

    move-result-object v4

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 184
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-wide v4, 0x2d5e716c38230125L    # 3.7361953714741547E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e716738230125L    # 3.7361860081214454E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_a

    goto :goto_15

    :catch_a
    move-exception v0

    move-object v3, v0

    .line 185
    :try_start_1f
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 186
    :cond_38
    :goto_15
    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->q2()Landroid/widget/TextView;

    move-result-object v3

    if-eqz v3, :cond_39

    const-wide v3, 0x2d5e715d38230125L    # 3.7361672814160266E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_39

    const-wide v3, 0x2d5e713438230125L    # 3.7360905019238096E-90

    .line 187
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/e39/ak/e39ibus/app/u2;->q2()Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1, v3}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_b

    goto :goto_16

    :catch_b
    move-exception v0

    move-object v1, v0

    .line 188
    :try_start_20
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_c

    goto :goto_16

    :catch_c
    move-exception v0

    move-object v1, v0

    .line 189
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_39
    :goto_16
    return-void
.end method

.method private static final d(Landroid/content/Intent;Le/t/d/r;Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 3

    const-wide v0, 0x2d5e6f8538230125L    # 3.7352833809202607E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5e6e7d38230125L    # 3.734788995897205E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5e6e7638230125L    # 3.734775887203412E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5e6e6f38230125L    # 3.734762778509619E-90

    const/16 v2, -0x1f4

    .line 1
    :try_start_0
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-wide v0, 0x2d5e6e6238230125L    # 3.7347384337925745E-90

    .line 3
    :try_start_1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    double-to-int p0, v0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 4
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/16 p0, -0x1f4

    :goto_0
    if-eq p0, v2, :cond_1

    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p1, Le/t/d/r;->b:Z

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v1, 0x2d5e6e5138230125L    # 3.7347065983933626E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    int-to-double p0, p0

    const-wide v1, 0x3ffccccccccccccdL    # 1.8

    .line 7
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p0, p0, v1

    const/16 v1, 0x20

    int-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr p0, v1

    double-to-int p0, p0

    :cond_0
    int-to-float p0, p0

    .line 8
    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/u2;->e2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object p1

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p2, p0, p1, v0}, Lcom/e39/ak/e39ibus/app/u2;->I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const-wide v0, 0x2d5e6f9438230125L    # 3.735311470978389E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5e6f8c38230125L    # 3.735296489614054E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2$a;->a:Lcom/e39/ak/e39ibus/app/u2;

    new-instance v2, Lcom/e39/ak/e39ibus/app/v;

    invoke-direct {v2, p2, v1, p1}, Lcom/e39/ak/e39ibus/app/v;-><init>(Landroid/content/Intent;Lcom/e39/ak/e39ibus/app/u2;Landroid/content/Context;)V

    .line 3
    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

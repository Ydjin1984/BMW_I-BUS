.class Lcom/e39/ak/e39ibus/app/j2/a$s0;
.super Landroid/content/BroadcastReceiver;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/j2/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    .line 1
    :try_start_0
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v3

    if-eqz v3, :cond_37

    .line 2
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e0f4238230125L    # 3.6891351607567888E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    const-wide v3, 0x2d5e0f1538230125L    # 3.6890508905824043E-90

    .line 3
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    const/16 v4, -0x1f4

    const-wide v5, 0x3ffccccccccccccdL    # 1.8

    const v7, 0x7f12033f

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v3, :cond_3

    .line 4
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 5
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    :cond_0
    const-wide v10, 0x2d5e0f0838230125L    # 3.68902654586536E-90

    .line 6
    :try_start_1
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v3, v0

    .line 7
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    const-wide v10, 0x2d5e0fff38230125L    # 3.6894890954892035E-90

    .line 8
    :try_start_3
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v10
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    double-to-int v3, v10

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v3, v0

    .line 9
    :try_start_4
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    const/16 v3, -0x1f4

    .line 10
    :goto_0
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    if-eq v3, v4, :cond_2

    .line 11
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v11, v10, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    if-eqz v11, :cond_2

    iget-object v11, v10, Lcom/e39/ak/e39ibus/app/j2/a;->o3:Landroid/widget/TextView;

    if-eqz v11, :cond_2

    iget-boolean v10, v10, Lcom/e39/ak/e39ibus/app/j2/a;->a2:Z

    if-nez v10, :cond_2

    .line 12
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->j1(I)V

    .line 13
    sget-object v10, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v11, 0x2d5e0ff238230125L    # 3.689464750772159E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6

    if-eqz v10, :cond_1

    int-to-double v10, v3

    .line 14
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v5

    double-to-int v3, v10

    add-int/lit8 v3, v3, 0x20

    .line 15
    :cond_1
    :try_start_5
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v11, v10, Lcom/e39/ak/e39ibus/app/j2/a;->F3:Landroid/widget/ProgressBar;

    invoke-virtual {v10, v11, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 16
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v11, v10, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v11, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 17
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/j2/a;->J2()V

    :cond_2
    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    const-wide v10, 0x2d5e0fef38230125L    # 3.6894591327605335E-90

    .line 18
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v10

    const/16 v11, 0x64

    if-eqz v10, :cond_a

    const-wide v12, 0x2d5e0fdc38230125L    # 3.689423552020238E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 19
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v12, v10, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    .line 20
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v12, v10, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_6

    :cond_4
    const/high16 v7, 0x447a0000    # 1000.0f

    if-nez v3, :cond_5

    const-wide v12, 0x2d5e0fd238230125L    # 3.689404825314819E-90

    .line 21
    :try_start_6
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const-wide v12, 0x2d5e0fc338230125L    # 3.689376735256691E-90

    .line 22
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    const-wide v12, 0x4050d02f837b4a23L    # 67.2529

    .line 23
    sget-wide v14, Lcom/e39/ak/e39ibus/app/o1;->b0:D

    mul-double v14, v14, v12

    int-to-float v10, v10

    div-float/2addr v10, v7

    float-to-double v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->log(D)D

    move-result-wide v12

    mul-double v14, v14, v12

    const-wide v12, 0x4073600000000000L    # 310.0

    add-double/2addr v14, v12

    double-to-int v4, v14

    :cond_5
    const-wide v12, 0x2d5e0fb638230125L    # 3.6893523905396465E-90

    .line 24
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    int-to-float v10, v10

    div-float v12, v10, v7

    .line 25
    sput v12, Lcom/e39/ak/e39ibus/app/o1;->h0:F

    .line 26
    sget v12, Lcom/e39/ak/e39ibus/app/o1;->f0:F

    mul-float v12, v12, v7

    cmpl-float v12, v10, v12

    if-lez v12, :cond_6

    .line 27
    sput-boolean v9, Lcom/e39/ak/e39ibus/app/o1;->i0:Z

    const/4 v7, 0x0

    goto :goto_2

    .line 28
    :cond_6
    sget v12, Lcom/e39/ak/e39ibus/app/o1;->g0:F

    mul-float v13, v12, v7

    cmpg-float v13, v10, v13

    if-gez v13, :cond_7

    const/16 v7, 0x64

    goto :goto_2

    :cond_7
    const/high16 v13, 0x42c80000    # 100.0f

    mul-float v12, v12, v7

    sub-float/2addr v10, v12

    mul-float v10, v10, v13

    const/high16 v7, 0x43c80000    # 400.0f

    div-float/2addr v10, v7

    float-to-int v7, v10

    rsub-int/lit8 v7, v7, 0x64

    .line 29
    :goto_2
    sput v7, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    if-nez v3, :cond_9

    .line 30
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1;->j1(I)V

    .line 31
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v12, 0x2d5e0fa438230125L    # 3.6893186824698927E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    if-eqz v3, :cond_8

    int-to-double v3, v4

    .line 32
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-int v3, v3

    add-int/lit8 v3, v3, 0x20

    move v4, v3

    .line 33
    :cond_8
    :try_start_7
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->H:Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v3, v0

    .line 34
    :try_start_8
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 35
    :cond_9
    :goto_3
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    new-instance v7, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;

    invoke-direct {v7, v1, v4}, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$s0;I)V

    invoke-virtual {v3, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    :cond_a
    const-wide v3, 0x2d5e0fa138230125L    # 3.689313064458267E-90

    .line 36
    :try_start_9
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    const-wide v3, 0x2d5e0f9438230125L    # 3.6892887197412227E-90

    .line 37
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-int v3, v3

    goto :goto_4

    :cond_b
    const/4 v3, 0x0

    :goto_4
    const-wide v12, 0x2d5e0f8b38230125L    # 3.6892718657063458E-90

    .line 38
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 39
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-eqz v4, :cond_c

    const-wide v12, 0x2d5e0e7d38230125L    # 3.688766244660039E-90

    .line 40
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    double-to-int v4, v12

    sub-int/2addr v4, v3

    .line 41
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v7, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    invoke-virtual {v7, v10, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 42
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v7, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v7, v10}, Lcom/e39/ak/e39ibus/app/j2/a;->P2(Landroid/widget/TextView;)V

    .line 43
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v7, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v13, 0x2d5e0e7738230125L    # 3.6887550086367878E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v10, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz v3, :cond_c

    .line 44
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    rsub-int v7, v3, 0xaf0

    invoke-virtual {v4, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    :cond_c
    const-wide v12, 0x2d5e0e6d38230125L    # 3.688736281931369E-90

    .line 45
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 46
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-eqz v4, :cond_d

    const-wide v12, 0x2d5e0e5c38230125L    # 3.688704446532157E-90

    .line 47
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    double-to-int v4, v12

    sub-int/2addr v4, v3

    .line 48
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v7, Lcom/e39/ak/e39ibus/app/j2/a;->C3:Landroid/widget/ProgressBar;

    invoke-virtual {v7, v10, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    if-eqz v3, :cond_d

    .line 49
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->C3:Landroid/widget/ProgressBar;

    rsub-int v3, v3, 0xaf0

    invoke-virtual {v4, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    :cond_d
    const-wide v3, 0x2d5e0e4f38230125L    # 3.6886801018151127E-90

    .line 50
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 51
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v7, 0x7f12037f

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 52
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    :cond_e
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    const-wide v12, 0x2d5e0e4738230125L    # 3.6886651204507777E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v12, 0x2d5e0e3f38230125L    # 3.6886501390864426E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const-wide v12, 0x2d5e0e3938230125L    # 3.6886389030631914E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v10, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 54
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const-wide v12, 0x2d5e0e3838230125L    # 3.6886370303926495E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    double-to-int v4, v12

    iput v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->v2:I

    .line 55
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->v2:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    .line 56
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->D3:Landroid/widget/ProgressBar;

    iget v7, v3, Lcom/e39/ak/e39ibus/app/j2/a;->v2:I

    mul-int/lit8 v7, v7, 0x64

    sget v10, Lcom/e39/ak/e39ibus/app/j2/a;->E0:I

    div-int/2addr v7, v10

    invoke-virtual {v3, v4, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    :cond_f
    const-wide v3, 0x2d5e0e3038230125L    # 3.6886220490283145E-90

    .line 57
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 58
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v7, 0x7f1203da

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    .line 59
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    :cond_10
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v12, 0x2d5e0e2a38230125L    # 3.6886108130050632E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    if-eqz v3, :cond_11

    .line 61
    :try_start_a
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j3:Landroid/widget/TextView;

    const-wide v12, 0x2d5e0e2638230125L    # 3.6886033223228957E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_a} :catch_3
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_5

    float-to-double v12, v7

    const-wide v14, 0x3fe3e2456f75d9a1L    # 0.621371

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v12, v12, v14

    double-to-int v7, v12

    :try_start_b
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5

    goto :goto_5

    :catch_3
    move-exception v0

    move-object v3, v0

    const-wide v12, 0x2d5e0e1838230125L    # 3.6885771049353095E-90

    .line 62
    :try_start_c
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 63
    :cond_11
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j3:Landroid/widget/TextView;

    const-wide v12, 0x2d5e0e1238230125L    # 3.688565868912058E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_12
    :goto_5
    const-wide v3, 0x2d5e0e0438230125L    # 3.688539651524472E-90

    .line 64
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 65
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v7, 0x7f120454

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    .line 66
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_13
    const-wide v3, 0x2d5e0ef838230125L    # 3.68899658313669E-90

    .line 67
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 68
    sget-object v4, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v12, 0x2d5e0eec38230125L    # 3.6889741110901873E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-wide v12, 0x2d5e0ee938230125L    # 3.6889684930785617E-90

    .line 69
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v12, 0x2d5e0eeb38230125L    # 3.6889722384196455E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 70
    :cond_14
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v4, Lcom/e39/ak/e39ibus/app/j2/a;->M2:Landroid/widget/TextView;

    invoke-virtual {v4, v7, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_15
    const-wide v3, 0x2d5e0ee538230125L    # 3.688961002396394E-90

    .line 71
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    const-wide v12, 0x3ff5b16d2aa5c5f8L    # 1.355817

    const v4, 0x7f120290

    const-wide v14, 0x3ff5c28f5c28f5c3L    # 1.36

    if-eqz v3, :cond_1a

    .line 72
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v10, 0x7f120373

    invoke-virtual {v3, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 73
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v3, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    :cond_16
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v7, v3, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    if-nez v7, :cond_18

    iget-boolean v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    if-nez v3, :cond_18

    .line 75
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/q2;->p:Z

    if-eqz v3, :cond_17

    const-wide v16, 0x2d5e0ede38230125L    # 3.688947893702601E-90

    .line 76
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v16

    mul-double v5, v16, v14

    double-to-int v3, v5

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->v2:I

    mul-int v3, v3, v5

    div-int/lit16 v3, v3, 0x254e

    goto :goto_6

    :cond_17
    const-wide v5, 0x2d5e0ed338230125L    # 3.6889272943266404E-90

    .line 77
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    double-to-int v3, v5

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->v2:I

    mul-int v3, v3, v5

    div-int/lit16 v3, v3, 0x254e

    .line 78
    :goto_6
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 79
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v11}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 80
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    mul-int/lit8 v3, v3, 0x64

    sget v7, Lcom/e39/ak/e39ibus/app/q2;->r:I

    div-int/2addr v3, v7

    invoke-virtual {v5, v6, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    const/4 v3, 0x1

    goto :goto_7

    :cond_18
    const/4 v3, 0x0

    .line 81
    :goto_7
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    if-eqz v5, :cond_1b

    const-wide v5, 0x2d5e0ec438230125L    # 3.6888992042685123E-90

    .line 82
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    .line 83
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v7, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-virtual {v7, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v10, v7, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_19

    div-double/2addr v5, v12

    .line 84
    :cond_19
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v10, v7, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    double-to-int v5, v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v10, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 85
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v6, v11}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 86
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v6, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    mul-int/lit8 v5, v5, 0x64

    sget v10, Lcom/e39/ak/e39ibus/app/q2;->a:I

    div-int/2addr v5, v10

    invoke-virtual {v6, v7, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto :goto_8

    :cond_1a
    const/4 v3, 0x0

    :cond_1b
    :goto_8
    const/4 v5, 0x6

    const-wide v6, 0x2d5e0eb938230125L    # 3.6888786048925516E-90

    .line 87
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1c

    const-wide v6, 0x2d5e0eb138230125L    # 3.6888636235282166E-90

    .line 88
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-int v6, v6

    goto :goto_9

    :cond_1c
    const/16 v6, 0x64

    :goto_9
    const-wide v16, 0x2d5e0ea938230125L    # 3.6888486421638816E-90

    .line 89
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_21

    if-nez v3, :cond_21

    .line 90
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v10, 0x7f120425

    invoke-virtual {v3, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 91
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    invoke-virtual {v3, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d
    const-wide v16, 0x2d5e0ea038230125L    # 3.6888317881290047E-90

    .line 92
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v16

    rsub-int/lit8 v3, v6, 0x64

    mul-int/lit16 v3, v3, 0xf0

    .line 93
    div-int/2addr v3, v11

    add-int/lit16 v3, v3, 0xc8

    const-wide v6, 0x402d666666666666L    # 14.7

    div-double v16, v16, v6

    const-wide v6, 0x3fe851eb851eb852L    # 0.76

    mul-double v16, v16, v6

    .line 94
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v7, v6, Lcom/e39/ak/e39ibus/app/j2/a;->v2:I
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_5

    int-to-double v14, v7

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v16, v16, v14

    int-to-double v14, v5

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v16, v16, v14

    const-wide/high16 v14, 0x403e000000000000L    # 30.0

    mul-double v16, v16, v14

    int-to-double v14, v3

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    div-double v16, v16, v14

    const-wide v14, 0x408f400000000000L    # 1000.0

    div-double v16, v16, v14

    .line 95
    :try_start_d
    iget-boolean v3, v6, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    if-nez v3, :cond_21

    .line 96
    iget-boolean v3, v6, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5

    if-eqz v3, :cond_1f

    const-wide v14, 0x40c2a70000000000L    # 9550.0

    mul-double v16, v16, v14

    int-to-double v14, v7

    .line 97
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    div-double v16, v16, v14

    .line 98
    :try_start_e
    iget-object v3, v6, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-virtual {v6, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1e

    div-double v16, v16, v12

    :cond_1e
    move-wide/from16 v3, v16

    .line 99
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    double-to-int v3, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 100
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v11}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 101
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    mul-int/lit8 v3, v3, 0x64

    sget v6, Lcom/e39/ak/e39ibus/app/q2;->a:I

    div-int/2addr v3, v6

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto :goto_a

    .line 102
    :cond_1f
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/q2;->p:Z

    if-eqz v3, :cond_20

    const-wide v3, 0x3ff5c28f5c28f5c3L    # 1.36

    mul-double v16, v16, v3

    :cond_20
    move-wide/from16 v3, v16

    .line 103
    iget-object v5, v6, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    double-to-int v3, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v5, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 104
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v11}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 105
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    mul-int/lit8 v3, v3, 0x64

    sget v6, Lcom/e39/ak/e39ibus/app/q2;->r:I

    div-int/2addr v3, v6

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    :cond_21
    :goto_a
    const-wide v3, 0x2d5e0e9b38230125L    # 3.6888224247762953E-90

    .line 106
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    const/16 v4, 0x3e8

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    if-eqz v3, :cond_23

    const-wide v12, 0x2d5e0e8e38230125L    # 3.688798080059251E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_5

    if-eqz v3, :cond_23

    .line 107
    :try_start_f
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    if-eqz v3, :cond_23

    const-wide v12, 0x2d5e0d7d38230125L    # 3.6882868410013185E-90

    .line 108
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v12, 0x2d5e0d7038230125L    # 3.688262496284274E-90

    .line 109
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 110
    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    mul-double v12, v12, v5

    double-to-int v10, v12

    .line 111
    invoke-static {v7}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    mul-double v12, v12, v5

    double-to-int v12, v12

    .line 112
    sget-object v13, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v14, 0x2d5e0d6738230125L    # 3.6882456422493972E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_22

    sget-object v13, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v14, 0x2d5e0d6638230125L    # 3.6882437695788554E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_22

    const-wide v13, 0x2d5e0d6338230125L    # 3.6882381515672297E-90

    .line 113
    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x2d5e0d5d38230125L    # 3.6882269155439785E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-wide v13, 0x2d5e0d5f38230125L    # 3.6882306608850622E-90

    .line 114
    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x2d5e0d5938230125L    # 3.688219424861811E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 115
    :cond_22
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v14, v13, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v16, 0x2d5e0d5b38230125L    # 3.6882231702028947E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v14, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 116
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v3, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    add-int/2addr v10, v12

    div-int/lit8 v10, v10, 0x2

    invoke-virtual {v3, v7, v10}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 117
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setMax(I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4

    const/4 v3, 0x1

    goto :goto_b

    :catch_4
    move-exception v0

    move-object v3, v0

    .line 118
    :try_start_10
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :cond_23
    const/4 v3, 0x0

    :goto_b
    const-wide v12, 0x2d5e0d5538230125L    # 3.6882119341796435E-90

    .line 119
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_27

    const-wide v12, 0x2d5e0d4938230125L    # 3.688189462133141E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_27

    .line 120
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v7, v7, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    if-eqz v7, :cond_27

    if-nez v3, :cond_27

    const-wide v12, 0x2d5e0d3d38230125L    # 3.6881669900866384E-90

    .line 121
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    mul-double v12, v12, v5

    const-wide v5, 0x2d5e0d3138230125L    # 3.688144518040136E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    const-wide v14, 0x3feb333333333333L    # 0.85

    mul-double v5, v5, v14

    const-wide/high16 v14, 0x402d000000000000L    # 14.5

    mul-double v5, v5, v14

    div-double/2addr v12, v5

    double-to-int v3, v12

    if-le v3, v4, :cond_24

    .line 122
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    const-wide v12, 0x2d5e0d2538230125L    # 3.6881220459936334E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_d

    :cond_24
    const-wide v5, 0x2d5e0d2138230125L    # 3.688114555311466E-90

    .line 123
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    .line 124
    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v12, 0x2d5e0d2338230125L    # 3.6881183006525496E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_25

    .line 125
    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v12, 0x2d5e0d2238230125L    # 3.6881164279820077E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_25

    const-wide v5, 0x2d5e0d1f38230125L    # 3.688110809970382E-90

    .line 126
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    .line 127
    :cond_25
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 128
    :goto_c
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v10, 0x3

    if-ge v7, v10, :cond_26

    .line 129
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v12, 0x2d5e0d1938230125L    # 3.688099573947131E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_c

    .line 130
    :cond_26
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 131
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x2

    invoke-virtual {v7, v6, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 133
    :goto_d
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v6, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 134
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    :cond_27
    const-wide v3, 0x2d5e0d1b38230125L    # 3.6881033192882146E-90

    .line 135
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_30

    .line 136
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-eqz v3, :cond_30

    const-wide v3, 0x2d5e0d0e38230125L    # 3.68807897457117E-90

    .line 137
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-int v3, v3

    const/16 v4, 0x46

    if-ge v3, v4, :cond_28

    .line 138
    sget-object v5, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v6, 0x2d5e0dfd38230125L    # 3.6885265428306788E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28

    .line 139
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const v6, 0x7f060023

    invoke-virtual {v4, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->O2(Landroid/widget/TextView;I)V

    goto :goto_e

    :cond_28
    const/16 v5, 0x82

    if-lt v3, v4, :cond_2a

    if-ge v3, v5, :cond_2a

    .line 140
    sget-object v4, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v5, 0x2d5e0df838230125L    # 3.6885171794779694E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 141
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const v6, 0x7f060022

    invoke-virtual {v4, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->O2(Landroid/widget/TextView;I)V

    goto :goto_e

    .line 142
    :cond_29
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const v6, 0x7f0600e4

    invoke-virtual {v4, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->O2(Landroid/widget/TextView;I)V

    goto :goto_e

    :cond_2a
    if-lt v3, v5, :cond_2b

    .line 143
    sget-object v4, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v5, 0x2d5e0df638230125L    # 3.6885134341368856E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    .line 144
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const v6, 0x7f0600d0

    invoke-virtual {v4, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->O2(Landroid/widget/TextView;I)V

    .line 145
    :cond_2b
    :goto_e
    sget-object v4, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v5, 0x2d5e0df238230125L    # 3.688505943454718E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_5

    if-eqz v4, :cond_2c

    int-to-double v3, v3

    .line 146
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v5, 0x3ffccccccccccccdL    # 1.8

    mul-double v3, v3, v5

    double-to-int v3, v3

    add-int/lit8 v3, v3, 0x20

    .line 147
    :cond_2c
    :try_start_11
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->P2(Landroid/widget/TextView;)V

    const-wide v4, 0x2d5e0def38230125L    # 3.6885003254430925E-90

    .line 148
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 149
    sget-char v4, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    const/16 v5, 0x50

    if-eq v4, v5, :cond_2e

    const/16 v5, 0x4e

    if-eq v4, v5, :cond_2e

    const-wide v4, 0x2d5e0de638230125L    # 3.6884834714082156E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e0dd938230125L    # 3.688459126691171E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2d

    sget-char v4, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    const/16 v5, 0x52

    if-eq v4, v5, :cond_2e

    .line 150
    :cond_2d
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e0ddb38230125L    # 3.688462872032255E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e0dd538230125L    # 3.6884516360090037E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e0dd138230125L    # 3.688444145326836E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_f

    .line 151
    :cond_2e
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e0dc838230125L    # 3.6884272912919593E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e0dca38230125L    # 3.688431036633043E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-char v3, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_f

    .line 152
    :cond_2f
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e0dc638230125L    # 3.6884235459508755E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_30
    :goto_f
    const-wide v3, 0x2d5e0dc038230125L    # 3.6884123099276243E-90

    .line 153
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 154
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->G1:Z

    if-eqz v3, :cond_32

    .line 155
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v4, 0x2d5e0db138230125L    # 3.688384219869496E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    const-wide v3, 0x2d5e0db238230125L    # 3.688386092540038E-90

    .line 156
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    .line 157
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->j4:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    const-wide v12, 0x2d5e0da338230125L    # 3.68835800248191E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    new-array v9, v9, [Ljava/lang/Object;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_5

    float-to-double v12, v3

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v14, 0x3ffccccccccccccdL    # 1.8

    mul-double v12, v12, v14

    const-wide/high16 v14, 0x4040000000000000L    # 32.0

    add-double/2addr v12, v14

    :try_start_12
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v9, v8

    invoke-static {v7, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5e0d9e38230125L    # 3.6883486391292005E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_10

    .line 158
    :cond_31
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j4:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e0d9838230125L    # 3.688337403105949E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e0d8938230125L    # 3.688309313047821E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_10

    .line 159
    :cond_32
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    if-eqz v3, :cond_33

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v3

    if-eqz v3, :cond_33

    .line 160
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    new-instance v4, Lcom/e39/ak/e39ibus/app/j2/a$s0$b;

    invoke-direct {v4, v1}, Lcom/e39/ak/e39ibus/app/j2/a$s0$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$s0;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_33
    :goto_10
    const-wide v3, 0x2d5e0d8b38230125L    # 3.688313058388905E-90

    .line 161
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 162
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v5, 0x7f1204b4

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    .line 163
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v5, 0x7f1204b4

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_34
    const-wide v3, 0x2d5e0c7938230125L    # 3.6877999466604305E-90

    .line 164
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 165
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->y0:Ljava/lang/String;

    const-wide v4, 0x2d5e0c6f38230125L    # 3.6877812199550118E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    .line 166
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t2:Z

    if-eqz v3, :cond_35

    int-to-float v2, v2

    const v3, 0x3e87418d

    mul-float v2, v2, v3

    .line 167
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    goto :goto_11

    :cond_35
    int-to-float v2, v2

    const v3, 0x3e613f8e

    mul-float v2, v2, v3

    .line 168
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 169
    :cond_36
    :goto_11
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->J:Ljava/lang/String;

    .line 170
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->P2:Landroid/widget/TextView;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 171
    sget v3, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    if-eqz v3, :cond_37

    .line 172
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->E3:Landroid/widget/ProgressBar;

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v3

    invoke-virtual {v4, v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_5

    goto :goto_12

    :catch_5
    move-exception v0

    move-object v2, v0

    .line 173
    :try_start_13
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_6

    goto :goto_12

    :catch_6
    move-exception v0

    move-object v2, v0

    .line 174
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_37
    :goto_12
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/p1$b;
.super Ljava/lang/Object;
.source "IBUSMessageHandling.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p1;->e(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/p1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p1;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p1$b;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 21

    move-object/from16 v1, p0

    .line 1
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/p1$b;->b:Ljava/lang/String;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v2

    .line 2
    array-length v3, v2

    const/4 v4, 0x4

    if-le v3, v4, :cond_92

    .line 3
    :try_start_0
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->R([I)Z

    move-result v3

    if-eqz v3, :cond_92

    array-length v3, v2

    const/4 v5, 0x1

    aget v6, v2, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_10

    const/4 v7, 0x2

    add-int/2addr v6, v7

    if-ne v3, v6, :cond_92

    const/4 v3, 0x0

    .line 4
    :try_start_1
    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v6, :cond_0

    .line 5
    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5eb20538230125L    # 3.7671637242251727E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v9}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v6
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    move-object v6, v0

    .line 6
    :try_start_2
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    move-object v6, v3

    .line 7
    :goto_1
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    if-eqz v8, :cond_2

    .line 8
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f0()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 9
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-nez v8, :cond_1

    .line 10
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->W2()V

    .line 11
    :cond_1
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-nez v8, :cond_2

    .line 12
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->V2()V

    :cond_2
    const/4 v8, 0x0

    .line 13
    aget v9, v2, v8

    const/16 v14, 0xbf

    const/16 v12, 0x3f

    const/16 v17, 0x9

    const/16 v11, 0xb

    const/4 v13, 0x6

    const/4 v10, 0x7

    const/4 v5, 0x5

    const/4 v15, 0x3

    sparse-switch v9, :sswitch_data_0

    goto/16 :goto_27

    .line 14
    :sswitch_0
    aget v9, v2, v7

    if-ne v9, v14, :cond_9

    aget v9, v2, v15

    const/16 v14, 0x5b

    if-ne v9, v14, :cond_9

    const/16 v9, 0x28

    .line 15
    sput v9, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    .line 16
    aget v9, v2, v4

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/o1$n;->d(I)V

    .line 17
    aget v9, v2, v5

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/o1$n;->c(I)V

    .line 18
    aget v9, v2, v13

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/o1$n;->a(I)V

    .line 19
    aget v9, v2, v10

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/o1$n;->b(I)V

    .line 20
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    invoke-virtual {v9, v11, v3}, Lcom/e39/ak/e39ibus/app/p1;->g(I[I)V

    const-wide v9, 0x2d5eb75238230125L    # 3.7697049381504996E-90

    .line 21
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v10, 0x2d5eb74e38230125L    # 3.769697447468332E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v10, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5eb73c38230125L    # 3.7696637393985783E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v10, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    if-nez v3, :cond_3

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    if-eqz v3, :cond_4

    :cond_3
    aget v3, v2, v13

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_5

    .line 23
    :cond_4
    aget v3, v2, v4

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->k(I)V

    .line 24
    :cond_5
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/p1;->a(Lcom/e39/ak/e39ibus/app/p1;)V

    .line 25
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    if-nez v3, :cond_6

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-nez v3, :cond_6

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    if-nez v3, :cond_6

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    if-eqz v3, :cond_7

    :cond_6
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    if-lt v3, v9, :cond_7

    .line 26
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v3, :cond_7

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-nez v3, :cond_7

    .line 27
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f()V

    .line 28
    :cond_7
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->e:Z

    if-nez v3, :cond_8

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-eqz v3, :cond_9

    :cond_8
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-eqz v3, :cond_9

    .line 29
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e()V

    .line 30
    :cond_9
    aget v3, v2, v7

    if-ne v3, v12, :cond_a

    aget v3, v2, v15

    const/16 v9, 0xa2

    if-ne v3, v9, :cond_a

    .line 31
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/b1/c;->a:Z

    .line 32
    :cond_a
    aget v3, v2, v7

    if-ne v3, v12, :cond_1b

    aget v3, v2, v15

    const/16 v9, 0xa0

    if-ne v3, v9, :cond_1b

    const/4 v3, 0x1

    .line 33
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/b1/c;->a:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_10

    .line 34
    :try_start_3
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v3, :cond_c

    .line 35
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v10, 0x2d5eb72f38230125L    # 3.769639394681534E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v10}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    .line 36
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v10, v9, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v11, 0x7f120182

    invoke-virtual {v9, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x2d5eb71238230125L    # 3.7695850872358195E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v9, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x2d5eb70e38230125L    # 3.769577596553652E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    const/4 v9, 0x2

    goto :goto_2

    :cond_b
    const/4 v9, 0x3

    .line 37
    :goto_2
    sget-object v10, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v10}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v10

    if-ne v10, v9, :cond_c

    if-eqz v3, :cond_c

    array-length v3, v2

    const/16 v9, 0x14

    if-le v3, v9, :cond_c

    .line 38
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb70a38230125L    # 3.7695701058714845E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb7e038230125L    # 3.769970857367446E-90

    .line 39
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 40
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v3, v0

    .line 41
    :try_start_4
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 42
    :cond_c
    :goto_3
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    if-eqz v3, :cond_d

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->H1:Z

    if-eqz v3, :cond_d

    array-length v3, v2

    const/16 v9, 0x12

    if-ge v3, v9, :cond_d

    .line 43
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb7be38230125L    # 3.7699071865690223E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb7ac38230125L    # 3.7698734784992685E-90

    .line 44
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 45
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 46
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->H1:Z

    .line 47
    :cond_d
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    if-eqz v3, :cond_10

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    if-eqz v3, :cond_10

    const/4 v3, 0x0

    .line 48
    :goto_4
    aget v9, v2, v4

    if-ge v3, v9, :cond_f

    const-wide v9, 0x2d5eb7a138230125L    # 3.769852879123308E-90

    .line 49
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    aget v11, v2, v5

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v11, 0x2d5eb79f38230125L    # 3.769849133782224E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    new-instance v9, Landroid/content/Intent;

    const-wide v10, 0x2d5eb79e38230125L    # 3.7698472611116823E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v10, 0x2d5eb79238230125L    # 3.7698247890651797E-90

    .line 51
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    new-array v11, v7, [I

    aget v12, v2, v5

    aput v12, v11, v8

    add-int/lit8 v5, v5, 0x1

    aget v12, v2, v5

    const/4 v13, 0x1

    aput v12, v11, v13

    invoke-virtual {v9, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const-wide v10, 0x2d5eb78438230125L    # 3.7697985716775935E-90

    .line 52
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    aget v11, v2, v5

    and-int/lit8 v11, v11, 0x1f

    invoke-virtual {v9, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 v5, v5, 0x1

    .line 53
    aget v10, v2, v4

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    if-ne v3, v10, :cond_e

    const-wide v12, 0x2d5eb67338230125L    # 3.769287332619661E-90

    .line 54
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 55
    :cond_e
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v10}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v10

    invoke-virtual {v10, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4

    .line 56
    :cond_f
    aget v3, v2, v4

    if-nez v3, :cond_10

    .line 57
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb66438230125L    # 3.769259242561533E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb65838230125L    # 3.7692367705150304E-90

    .line 58
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v9, 0x2d5eb64738230125L    # 3.7692049351158185E-90

    .line 59
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x1

    invoke-virtual {v3, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 60
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 61
    :cond_10
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    if-eqz v3, :cond_11

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    if-eqz v3, :cond_11

    .line 62
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb63838230125L    # 3.7691768450576903E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb62c38230125L    # 3.769154373011188E-90

    .line 63
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x1

    invoke-virtual {v3, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 64
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 65
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    .line 66
    :cond_11
    array-length v3, v2

    const/16 v5, 0x14

    if-le v3, v5, :cond_1a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->I0:Z

    if-eqz v3, :cond_1a

    const/16 v3, 0xa

    .line 67
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    .line 68
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->l([I)V

    .line 69
    array-length v3, v2

    const/16 v5, 0x1a

    if-le v3, v5, :cond_13

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-nez v3, :cond_13

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->d0:Ljava/lang/String;

    const-wide v9, 0x2d5eb62238230125L    # 3.769135646305769E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->d0:Ljava/lang/String;

    const-wide v9, 0x2d5eb61438230125L    # 3.7691094289181828E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    :cond_12
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v9, 0x2d5eb61238230125L    # 3.769105683577099E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    .line 70
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->B0([I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    goto :goto_5

    .line 71
    :cond_13
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    if-lez v3, :cond_14

    :goto_5
    const/4 v5, 0x1

    goto :goto_6

    :cond_14
    const/4 v5, 0x0

    .line 72
    :goto_6
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->C0([I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    .line 73
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    if-nez v3, :cond_18

    .line 74
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v3, :cond_15

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v3, :cond_15

    goto :goto_8

    .line 75
    :cond_15
    array-length v3, v2

    const/16 v9, 0x1a

    if-le v3, v9, :cond_17

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-nez v3, :cond_17

    .line 76
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v9, 0x2d5eb60e38230125L    # 3.7690981928949315E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 77
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    const/16 v9, -0x1f4

    if-eq v3, v9, :cond_16

    if-eqz v5, :cond_16

    .line 78
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    goto :goto_7

    .line 79
    :cond_16
    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    .line 80
    :cond_17
    :goto_7
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v9, 0x2d5eb60638230125L    # 3.7690832115305965E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 81
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->B(I)V

    .line 82
    :cond_18
    :goto_8
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb6fe38230125L    # 3.769547633824982E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz v5, :cond_19

    const-wide v9, 0x2d5eb6da38230125L    # 3.7694802176854744E-90

    .line 83
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    invoke-virtual {v3, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_19
    const-wide v9, 0x2d5eb6b638230125L    # 3.769412801545967E-90

    .line 84
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    invoke-virtual {v3, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 85
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 86
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/j2/a;->I0:Z

    .line 87
    :cond_1a
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    if-eqz v3, :cond_1b

    array-length v3, v2

    const/16 v5, 0x12

    if-le v3, v5, :cond_1b

    .line 88
    new-instance v3, Landroid/content/Intent;

    sget-object v5, Lcom/e39/ak/e39ibus/app/c1;->h0:Ljava/lang/String;

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 89
    sget-object v5, Lcom/e39/ak/e39ibus/app/c1;->j0:Ljava/lang/String;

    invoke-virtual {v3, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 90
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 91
    :cond_1b
    aget v3, v2, v7

    const/16 v5, 0x80

    if-ne v3, v5, :cond_1c

    aget v3, v2, v15

    const/16 v5, 0x54

    if-ne v3, v5, :cond_1c

    .line 92
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->I0([I)[Ljava/lang/String;

    move-result-object v3

    .line 93
    new-instance v5, Landroid/content/Intent;

    const-wide v9, 0x2d5eb68e38230125L    # 3.7693378947242917E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 94
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v5}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 95
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/j2/a;->K0:Z

    if-eqz v5, :cond_1c

    .line 96
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/j2/a;->K0:Z

    .line 97
    aget-object v3, v3, v8

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    invoke-static {v3, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c

    const-wide v9, 0x2d5eb56738230125L    # 3.768785456914438E-90

    .line 98
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->R:Ljava/lang/String;

    :cond_1c
    const/16 v3, 0x22

    .line 99
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    goto/16 :goto_27

    .line 100
    :sswitch_1
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->d0:Ljava/lang/String;

    const-wide v9, 0x2d5eb0b538230125L    # 3.766534506923102E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8b

    aget v3, v2, v15

    const/16 v9, 0x23

    if-ne v3, v9, :cond_8b

    .line 101
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb0b238230125L    # 3.7665288889114764E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 102
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/j2/a;->L1:Z

    if-eqz v9, :cond_20

    .line 103
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 104
    :goto_9
    array-length v10, v2

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    if-ge v5, v10, :cond_1f

    .line 105
    aget v10, v2, v5

    const/16 v11, 0xa8

    if-ne v10, v11, :cond_1d

    const-wide v10, 0x2d5eb08e38230125L    # 3.766461472771969E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 106
    :cond_1d
    aget v10, v2, v5

    const/16 v11, 0xa2

    if-ne v10, v11, :cond_1e

    const-wide v10, 0x2d5eb08838230125L    # 3.7664502367487176E-90

    .line 107
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 108
    :cond_1e
    aget v10, v2, v5

    int-to-char v10, v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_a
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 109
    :cond_1f
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide v9, 0x2d5eb08a38230125L    # 3.7664539820898014E-90

    .line 110
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    :cond_20
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->v0([I)I

    move-result v5

    const-wide v9, 0x2d5eb77f38230125L    # 3.769789208324884E-90

    .line 112
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    sput v5, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    const-wide v9, 0x2d5eb77638230125L    # 3.769772354290007E-90

    .line 114
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 115
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    :sswitch_2
    const/4 v3, 0x1

    .line 116
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->g:Z

    .line 117
    aget v9, v2, v7

    const/16 v12, 0xab

    if-ne v9, v12, :cond_8b

    .line 118
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    if-eqz v9, :cond_22

    .line 119
    aget v9, v2, v3

    if-ne v9, v15, :cond_21

    .line 120
    aget v3, v2, v15

    int-to-byte v3, v3

    sput-byte v3, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    const-wide v19, 0x2d5ebfeb38230125L    # 3.7738266860131706E-90

    .line 121
    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-byte v12, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v19, 0x2d5ebfde38230125L    # 3.7738023412961262E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    :cond_21
    const-wide v19, 0x2d5ebfda38230125L    # 3.7737948506139587E-90

    .line 122
    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_b
    const/4 v3, 0x1

    .line 123
    :cond_22
    aget v9, v2, v3

    if-ne v9, v15, :cond_23

    aget v3, v2, v15

    const/16 v9, 0xff

    if-ne v3, v9, :cond_23

    const-wide v19, 0x2d5ebfc938230125L    # 3.773763015214747E-90

    .line 124
    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v19, 0x2d5ebfc338230125L    # 3.7737517791914956E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    .line 126
    :cond_23
    aget v3, v2, v15

    const/16 v9, 0x8

    if-ne v3, v9, :cond_26

    .line 127
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 128
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/t1/c;->a([ILandroid/content/Context;)V

    .line 129
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    if-eqz v3, :cond_24

    const-wide v19, 0x2d5ebfb238230125L    # 3.7737199437922836E-90

    .line 130
    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v19, 0x2d5ebfa938230125L    # 3.7737030897574068E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    new-instance v3, Landroid/content/Intent;

    const-wide v19, 0x2d5ebf9138230125L    # 3.7736581456644017E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 132
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 133
    :cond_24
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/t1/d;->d0:Z

    if-nez v3, :cond_25

    .line 134
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-wide v19, 0x2d5ebf8238230125L    # 3.7736300556062736E-90

    .line 135
    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v14, v12, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v11, 0x7f1201a9

    invoke-virtual {v12, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v19, 0x2d5ebe7738230125L    # 3.7731300525715924E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v14, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v9, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v11, 0x2d5ebe6d38230125L    # 3.7731113258661737E-90

    .line 136
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v12, v11, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v14, 0x7f1201aa

    invoke-virtual {v11, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v19, 0x2d5ebe6438230125L    # 3.7730944718312968E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v12, v11, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v9, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    new-instance v9, Landroid/content/Intent;

    const-wide v11, 0x2d5ebe6238230125L    # 3.773090726490213E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebe4338230125L    # 3.773032673703415E-90

    .line 138
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 139
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v11}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v11

    invoke-virtual {v11, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-wide v11, 0x2d5ebe2e38230125L    # 3.7729933476220354E-90

    .line 140
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v19, 0x2d5ebe2038230125L    # 3.772967130234449E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_c

    .line 141
    :cond_25
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5ebe1638230125L    # 3.7729484035290304E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebef738230125L    # 3.7733697544009527E-90

    .line 142
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0xc

    new-array v12, v11, [B

    aget v11, v2, v4

    int-to-byte v11, v11

    aput-byte v11, v12, v8

    aget v11, v2, v5

    int-to-byte v11, v11

    const/4 v14, 0x1

    aput-byte v11, v12, v14

    aget v11, v2, v13

    int-to-byte v11, v11

    aput-byte v11, v12, v7

    aget v11, v2, v10

    int-to-byte v11, v11

    aput-byte v11, v12, v15

    const/16 v11, 0x8

    aget v14, v2, v11

    int-to-byte v11, v14

    aput-byte v11, v12, v4

    aget v11, v2, v17

    int-to-byte v11, v11

    aput-byte v11, v12, v5

    const/16 v11, 0xa

    aget v14, v2, v11

    int-to-byte v11, v14

    aput-byte v11, v12, v13

    const/16 v11, 0xb

    aget v14, v2, v11

    int-to-byte v11, v14

    aput-byte v11, v12, v10

    const/16 v11, 0xc

    aget v14, v2, v11

    int-to-byte v11, v14

    const/16 v14, 0x8

    aput-byte v11, v12, v14

    const/16 v11, 0xd

    aget v14, v2, v11

    int-to-byte v11, v14

    aput-byte v11, v12, v17

    const/16 v11, 0xe

    aget v11, v2, v11

    int-to-byte v11, v11

    const/16 v14, 0xa

    aput-byte v11, v12, v14

    const/16 v11, 0xf

    aget v11, v2, v11

    int-to-byte v11, v11

    const/16 v14, 0xb

    aput-byte v11, v12, v14

    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/d3/c/a;->a([B)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 143
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 144
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/t1/d;->d0:Z

    .line 145
    :cond_26
    :goto_c
    aget v3, v2, v15

    const/16 v9, 0xd1

    if-ne v3, v9, :cond_27

    .line 146
    aget v3, v2, v4

    mul-int/lit16 v3, v3, 0x100

    aget v9, v2, v5

    add-int/2addr v3, v9

    sput v3, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    const v9, 0xffff

    if-ge v3, v9, :cond_27

    .line 147
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->m([I)Landroid/os/Bundle;

    move-result-object v3

    .line 148
    new-instance v9, Landroid/content/Intent;

    const-wide v11, 0x2d5ebeed38230125L    # 3.773351027695534E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebed238230125L    # 3.7733004655909032E-90

    .line 149
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 150
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v11}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v11

    invoke-virtual {v11, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-wide v11, 0x2d5ebeca38230125L    # 3.773285484226568E-90

    .line 151
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v19, 0x2d5ebebc38230125L    # 3.773259266838982E-90

    invoke-static/range {v19 .. v20}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    const/4 v3, 0x1

    .line 152
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    .line 153
    aget v3, v2, v15

    if-ne v3, v7, :cond_28

    aget v3, v2, v4

    if-nez v3, :cond_28

    .line 154
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5ebeb138230125L    # 3.7732386674630213E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 155
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 156
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 157
    :cond_28
    aget v3, v2, v15

    .line 158
    aget v3, v2, v15

    if-nez v3, :cond_29

    array-length v3, v2

    const/16 v9, 0x8

    if-le v3, v9, :cond_29

    const/4 v3, 0x1

    .line 159
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->T:Z

    .line 160
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->y([I)Ljava/lang/String;

    move-result-object v3

    .line 161
    sput-object v3, Lcom/e39/ak/e39ibus/app/t1/b;->a:Ljava/lang/String;

    .line 162
    new-instance v9, Landroid/content/Intent;

    const-wide v11, 0x2d5ebe9938230125L    # 3.7731937233700162E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebd7e38230125L    # 3.772663757606665E-90

    .line 163
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v11, 0x2d5ebd7338230125L    # 3.7726431582307044E-90

    .line 164
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v3}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    invoke-virtual {v3, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 166
    :cond_29
    aget v3, v2, v15

    const/16 v9, 0xe0

    if-ne v3, v9, :cond_2a

    const/4 v3, 0x1

    .line 167
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->T:Z

    .line 168
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 169
    array-length v3, v2

    const/16 v9, 0xa

    if-le v3, v9, :cond_2a

    .line 170
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/t1/c;->v([ILandroid/content/Context;)Landroid/os/Bundle;

    move-result-object v3

    .line 171
    new-instance v9, Landroid/content/Intent;

    const-wide v11, 0x2d5ebd6438230125L    # 3.7726150681725763E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebd4538230125L    # 3.772557015385778E-90

    .line 172
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 173
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v11}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v11

    invoke-virtual {v11, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-wide v11, 0x2d5ebd3f38230125L    # 3.772545779362527E-90

    .line 174
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-nez v9, :cond_2a

    const-wide v11, 0x2d5ebd3138230125L    # 3.7725195619749406E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    .line 176
    :cond_2a
    aget v3, v2, v15

    const/16 v9, 0xec

    if-ne v3, v9, :cond_2b

    .line 177
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->n([I)Landroid/os/Bundle;

    move-result-object v3

    .line 178
    new-instance v9, Landroid/content/Intent;

    const-wide v11, 0x2d5ebd2a38230125L    # 3.7725064532811474E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebd0b38230125L    # 3.7724484004943492E-90

    .line 179
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 180
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v11}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v11

    invoke-virtual {v11, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-wide v11, 0x2d5ebdf538230125L    # 3.7728866054011484E-90

    .line 181
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    :cond_2b
    aget v3, v2, v15

    const/16 v9, 0x21

    if-ne v3, v9, :cond_2c

    array-length v3, v2

    const/16 v9, 0xe

    if-le v3, v9, :cond_2c

    .line 183
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 184
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/t1/c;->b([ILandroid/content/Context;)V

    .line 185
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5ebde738230125L    # 3.772860388013562E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebdc438230125L    # 3.7727948445445965E-90

    .line 186
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0xb

    new-array v12, v11, [B

    aget v11, v2, v4

    int-to-byte v11, v11

    aput-byte v11, v12, v8

    aget v11, v2, v5

    int-to-byte v11, v11

    const/4 v14, 0x1

    aput-byte v11, v12, v14

    aget v11, v2, v13

    int-to-byte v11, v11

    aput-byte v11, v12, v7

    aget v11, v2, v10

    int-to-byte v11, v11

    aput-byte v11, v12, v15

    const/16 v11, 0x8

    aget v14, v2, v11

    int-to-byte v11, v14

    aput-byte v11, v12, v4

    aget v11, v2, v17

    int-to-byte v11, v11

    aput-byte v11, v12, v5

    const/16 v11, 0xa

    aget v14, v2, v11

    int-to-byte v11, v14

    aput-byte v11, v12, v13

    const/16 v11, 0xb

    aget v14, v2, v11

    int-to-byte v11, v14

    aput-byte v11, v12, v10

    const/16 v11, 0xc

    aget v11, v2, v11

    int-to-byte v11, v11

    const/16 v14, 0x8

    aput-byte v11, v12, v14

    const/16 v11, 0xd

    aget v11, v2, v11

    int-to-byte v11, v11

    aput-byte v11, v12, v17

    const/16 v11, 0xe

    aget v11, v2, v11

    int-to-byte v11, v11

    const/16 v14, 0xa

    aput-byte v11, v12, v14

    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/d3/c/a;->a([B)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 187
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 188
    :cond_2c
    aget v3, v2, v15

    const/16 v9, 0x31

    if-ne v3, v9, :cond_2d

    .line 189
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->c(Landroid/content/Context;[I)V

    .line 190
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5ebdc238230125L    # 3.7727910992035127E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebda338230125L    # 3.7727330464167145E-90

    .line 191
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aget v11, v2, v4

    const/4 v12, 0x1

    add-int/2addr v11, v12

    invoke-virtual {v3, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v11, 0x2d5ebd9938230125L    # 3.7727143197112958E-90

    .line 192
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-array v11, v13, [I

    aget v12, v2, v4

    aput v12, v11, v8

    aget v12, v2, v5

    const/4 v14, 0x1

    aput v12, v11, v14

    aget v12, v2, v13

    aput v12, v11, v7

    aget v12, v2, v10

    aput v12, v11, v15

    const/16 v12, 0x8

    aget v14, v2, v12

    aput v14, v11, v4

    aget v12, v2, v17

    aput v12, v11, v5

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 193
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 194
    :cond_2d
    aget v3, v2, v15

    const/16 v9, 0x41

    if-ne v3, v9, :cond_2e

    .line 195
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/t1/c;->e([I)V

    .line 196
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5ebd9338230125L    # 3.7727030836880445E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5ebc7038230125L    # 3.7721581365603583E-90

    .line 197
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x8

    new-array v12, v11, [B

    aget v11, v2, v4

    int-to-byte v11, v11

    aput-byte v11, v12, v8

    aget v11, v2, v5

    int-to-byte v11, v11

    const/4 v14, 0x1

    aput-byte v11, v12, v14

    aget v11, v2, v13

    int-to-byte v11, v11

    aput-byte v11, v12, v7

    aget v11, v2, v10

    int-to-byte v11, v11

    aput-byte v11, v12, v15

    const/16 v11, 0x8

    aget v11, v2, v11

    int-to-byte v11, v11

    aput-byte v11, v12, v4

    aget v11, v2, v17

    int-to-byte v11, v11

    aput-byte v11, v12, v5

    const/16 v11, 0xa

    aget v11, v2, v11

    int-to-byte v11, v11

    aput-byte v11, v12, v13

    const/16 v11, 0xb

    aget v11, v2, v11

    int-to-byte v11, v11

    aput-byte v11, v12, v10

    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/d3/c/a;->a([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 198
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 199
    :cond_2e
    aget v3, v2, v15

    const/16 v9, 0xf1

    if-ne v3, v9, :cond_2f

    .line 200
    aget v3, v2, v4

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v3, v9}, Lcom/e39/ak/e39ibus/app/t1/c;->d(ILandroid/content/Context;)V

    .line 201
    :cond_2f
    aget v3, v2, v15

    const/16 v9, 0xbb

    if-ne v3, v9, :cond_8b

    .line 202
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5ebc6e38230125L    # 3.7721543912192746E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5ebc4a38230125L    # 3.772086975079767E-90

    .line 203
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aget v5, v2, v5

    invoke-virtual {v3, v9, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v9, 0x2d5ebc3b38230125L    # 3.772058885021639E-90

    .line 204
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v9, v2, v4

    invoke-virtual {v3, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 205
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    .line 206
    :sswitch_3
    aget v3, v2, v7

    const/16 v5, 0x8b

    if-ne v3, v5, :cond_8b

    const/4 v3, 0x1

    aget v3, v2, v3

    if-lt v3, v4, :cond_8b

    .line 207
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5ebcd538230125L    # 3.772347276285088E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5ebcb138230125L    # 3.7722798601455803E-90

    .line 208
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v9, v2, v4

    invoke-virtual {v3, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v9, 0x2d5ebca438230125L    # 3.772255515428536E-90

    .line 209
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    aget v9, v2, v15

    invoke-virtual {v3, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 210
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    .line 211
    :sswitch_4
    aget v3, v2, v7

    if-ne v3, v14, :cond_3d

    .line 212
    aget v3, v2, v15

    const/16 v9, 0x11

    if-ne v3, v9, :cond_3d

    const/16 v3, 0x23

    .line 213
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    .line 214
    aget v3, v2, v4

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->w0(I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    .line 215
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    .line 216
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    const/4 v9, 0x1

    if-ne v3, v9, :cond_30

    .line 217
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/f1/a;->b:Z

    .line 218
    :cond_30
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-lez v3, :cond_31

    .line 219
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->b3:Z

    .line 220
    :cond_31
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-ne v3, v15, :cond_33

    .line 221
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->V4:Z

    if-eqz v3, :cond_32

    const/4 v3, 0x1

    .line 222
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->T4:Z

    .line 223
    new-instance v3, Lcom/e39/ak/e39ibus/app/o1$o;

    invoke-direct {v3}, Lcom/e39/ak/e39ibus/app/o1$o;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 224
    :cond_32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sput-wide v9, Lcom/e39/ak/e39ibus/app/o1;->M0:J

    .line 225
    :cond_33
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    const/4 v9, 0x1

    if-ne v3, v9, :cond_35

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->a3:I

    if-ne v3, v7, :cond_35

    .line 226
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v3, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const v10, 0x7f1201ca

    invoke-static {v3, v10}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v9, v3, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_35

    const-wide v9, 0x2d5eb56638230125L    # 3.768783584243896E-90

    .line 227
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v10, 0x2d5eb55538230125L    # 3.7687517488446843E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v10, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v12, 0x7f120191

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v11, v10, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5eb54638230125L    # 3.768723658786556E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v10, Lcom/e39/ak/e39ibus/app/x1;->a:Z

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v3, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v10, 0x7f120191

    invoke-virtual {v3, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v9, v3, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_34

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/x1;->a:Z

    if-nez v3, :cond_34

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    .line 229
    invoke-static {v9, v10, v11, v12}, Lcom/e39/ak/e39ibus/app/t1/c;->G(DD)V

    goto :goto_d

    .line 230
    :cond_34
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const-wide v9, 0x2d5eb53538230125L    # 3.7686918233873442E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x2d5eb52838230125L    # 3.7686674786703E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const-wide v11, 0x2d5eb52a38230125L    # 3.7686712240113836E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2d5eb51e38230125L    # 3.768648751964881E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v3, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Lcom/e39/ak/e39ibus/app/t1/c;->G(DD)V

    .line 231
    :cond_35
    :goto_d
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-nez v3, :cond_3d

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    if-nez v3, :cond_3d

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->a3:I

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-le v3, v9, :cond_3d

    const-wide v9, 0x2d5eb51838230125L    # 3.76863751594163E-90

    .line 232
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v10, 0x2d5eb51338230125L    # 3.7686281525889204E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v10, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    invoke-static {v10}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5eb50638230125L    # 3.768603807871876E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v10, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v12, 0x7f1204c3

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v11, v10, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5eb5f438230125L    # 3.7690495034608427E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v10, Lcom/e39/ak/e39ibus/app/o1;->R2:Z

    invoke-static {v10}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R2:Z

    if-nez v3, :cond_36

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v3, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v10, 0x7f1204c3

    invoke-virtual {v3, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v9, v3, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_36

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    if-nez v3, :cond_36

    .line 234
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o()V

    .line 235
    :cond_36
    new-instance v3, Ljava/lang/Thread;

    new-instance v9, Lcom/e39/ak/e39ibus/app/p1$b$b;

    invoke-direct {v9, v1}, Lcom/e39/ak/e39ibus/app/p1$b$b;-><init>(Lcom/e39/ak/e39ibus/app/p1$b;)V

    invoke-direct {v3, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 236
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 237
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z5:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_10

    if-eqz v3, :cond_37

    .line 238
    :try_start_5
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->y5:I

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->s(I)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_f

    :catch_3
    move-exception v0

    goto :goto_e

    :catch_4
    move-exception v0

    :goto_e
    move-object v3, v0

    .line 239
    :try_start_6
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 240
    :cond_37
    :goto_f
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->Y4:Z

    if-eqz v3, :cond_38

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->a3:I

    if-eqz v3, :cond_38

    .line 241
    new-instance v3, Ljava/lang/Thread;

    new-instance v9, Lcom/e39/ak/e39ibus/app/p1$b$c;

    invoke-direct {v9, v1}, Lcom/e39/ak/e39ibus/app/p1$b$c;-><init>(Lcom/e39/ak/e39ibus/app/p1$b;)V

    invoke-direct {v3, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 242
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 243
    :cond_38
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->U4:Z

    if-eqz v3, :cond_39

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-nez v3, :cond_39

    .line 244
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->T4:Z

    .line 245
    new-instance v3, Lcom/e39/ak/e39ibus/app/o1$m;

    invoke-direct {v3}, Lcom/e39/ak/e39ibus/app/o1$m;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 246
    :cond_39
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-eqz v3, :cond_3a

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->s2:Ljava/lang/String;

    const-wide v9, 0x2d5eb5eb38230125L    # 3.769032649425966E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->a1:Z

    if-eqz v3, :cond_3a

    .line 247
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->s1()V

    .line 248
    :cond_3a
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz v3, :cond_3b

    .line 249
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 250
    :cond_3b
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz v3, :cond_3c

    .line 251
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    :cond_3c
    const/4 v3, 0x1

    .line 252
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->b3:Z

    .line 253
    :cond_3d
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->Q4:[I

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_10

    if-eqz v3, :cond_3e

    .line 254
    :try_start_7
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->Q0()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_11

    :catch_5
    move-exception v0

    goto :goto_10

    :catch_6
    move-exception v0

    :goto_10
    move-object v3, v0

    .line 255
    :try_start_8
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 256
    :cond_3e
    :goto_11
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-lez v3, :cond_45

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    if-nez v3, :cond_45

    .line 257
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t5:Z
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_10

    if-eqz v3, :cond_3f

    .line 258
    :try_start_9
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->N5:Landroid/os/CountDownTimer;

    invoke-virtual {v3}, Landroid/os/CountDownTimer;->cancel()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_8
    .catch Ljava/lang/Error; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_13

    :catch_7
    move-exception v0

    goto :goto_12

    :catch_8
    move-exception v0

    :goto_12
    move-object v3, v0

    .line 259
    :try_start_a
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 260
    :cond_3f
    :goto_13
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o0()Z

    move-result v3

    if-eqz v3, :cond_40

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-ne v3, v15, :cond_40

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/f1/a;->a:Z

    if-eqz v3, :cond_40

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/f1/a;->b:Z

    if-nez v3, :cond_40

    const/4 v3, 0x1

    .line 261
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/f1/a;->b:Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_10

    .line 262
    :try_start_b
    new-instance v3, Ljava/util/Timer;

    invoke-direct {v3}, Ljava/util/Timer;-><init>()V

    .line 263
    new-instance v9, Lcom/e39/ak/e39ibus/app/p1$b$d;

    invoke-direct {v9, v1}, Lcom/e39/ak/e39ibus/app/p1$b$d;-><init>(Lcom/e39/ak/e39ibus/app/p1$b;)V

    .line 264
    sget v10, Lcom/e39/ak/e39ibus/app/f1/a;->s:I

    mul-int/lit16 v10, v10, 0x3e8

    int-to-long v10, v10

    invoke-virtual {v3, v9, v10, v11}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_a
    .catch Ljava/lang/Error; {:try_start_b .. :try_end_b} :catch_9

    goto :goto_15

    :catch_9
    move-exception v0

    goto :goto_14

    :catch_a
    move-exception v0

    :goto_14
    move-object v3, v0

    .line 265
    :try_start_c
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 266
    :cond_40
    :goto_15
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->b0()Z

    move-result v3

    if-eqz v3, :cond_45

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->a1:Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_10

    if-nez v3, :cond_45

    .line 267
    :try_start_d
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->l2:Ljava/lang/String;

    const-wide v9, 0x2d5eb5e538230125L    # 3.7690214134027146E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->m2:I

    if-eqz v3, :cond_41

    const-wide v9, 0x2d5eb5e438230125L    # 3.7690195407321727E-90

    .line 268
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x1

    invoke-static {v3, v8, v9}, Lcom/e39/ak/e39ibus/app/o1;->j(Ljava/lang/String;IZ)[I

    move-result-object v3

    invoke-static {v3, v9}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 269
    invoke-static {v8, v9}, Lcom/e39/ak/e39ibus/app/o1;->z1(IZ)I

    move-result v3

    invoke-static {v3, v9}, Lcom/e39/ak/e39ibus/app/o1;->l1(IZ)V

    .line 270
    :cond_41
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-nez v3, :cond_42

    .line 271
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->W2()V

    .line 272
    :cond_42
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-nez v3, :cond_43

    .line 273
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->V2()V

    .line 274
    :cond_43
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->r0()Z

    move-result v3

    if-eqz v3, :cond_44

    .line 275
    new-instance v3, Ljava/util/Timer;

    invoke-direct {v3}, Ljava/util/Timer;-><init>()V

    .line 276
    new-instance v9, Lcom/e39/ak/e39ibus/app/p1$b$e;

    invoke-direct {v9, v1}, Lcom/e39/ak/e39ibus/app/p1$b$e;-><init>(Lcom/e39/ak/e39ibus/app/p1$b;)V

    .line 277
    sget v10, Lcom/e39/ak/e39ibus/app/f1/a;->s:I

    mul-int/lit16 v10, v10, 0x3e8

    int-to-long v10, v10

    invoke-virtual {v3, v9, v10, v11}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :cond_44
    const/4 v3, 0x1

    .line 278
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->a1:Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_c
    .catch Ljava/lang/Error; {:try_start_d .. :try_end_d} :catch_b

    goto :goto_17

    :catch_b
    move-exception v0

    goto :goto_16

    :catch_c
    move-exception v0

    :goto_16
    move-object v3, v0

    .line 279
    :try_start_e
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 280
    :cond_45
    :goto_17
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    if-lt v3, v9, :cond_47

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    if-nez v3, :cond_46

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-nez v3, :cond_46

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    if-nez v3, :cond_46

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    if-eqz v3, :cond_47

    :cond_46
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v3, :cond_47

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-nez v3, :cond_47

    .line 281
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f()V

    .line 282
    :cond_47
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    if-ge v3, v9, :cond_48

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-eqz v3, :cond_48

    .line 283
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e()V

    .line 284
    :cond_48
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->a3:I

    .line 285
    aget v3, v2, v15

    const/16 v9, 0x13

    if-ne v3, v9, :cond_4d

    .line 286
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/o1;->L0([ILandroid/content/Context;)V

    .line 287
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->L3:Z

    if-eqz v3, :cond_49

    .line 288
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb5e738230125L    # 3.7690251587437983E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 289
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 290
    :cond_49
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R0:Z

    if-eqz v3, :cond_4a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->n1:Z

    if-eqz v3, :cond_4a

    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    sget v9, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-eq v3, v9, :cond_4a

    .line 291
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb5c238230125L    # 3.768955869933749E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 292
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-wide v9, 0x2d5eb59838230125L    # 3.76887721777099E-90

    .line 293
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v9, 0x2d5eb59438230125L    # 3.7688697270888225E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :cond_4a
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb58438230125L    # 3.7688397643601525E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb46238230125L    # 3.768296689903008E-90

    .line 295
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    invoke-virtual {v3, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 296
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 297
    sget-char v3, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    const/16 v9, 0x52

    if-ne v3, v9, :cond_4b

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->J3:Z

    .line 298
    :cond_4b
    sget-char v3, Lcom/e39/ak/e39ibus/app/o1;->I3:C

    const/16 v9, 0x52

    if-ne v3, v9, :cond_4c

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->J3:Z

    if-eqz v3, :cond_4c

    sget-char v3, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    const/16 v9, 0x52

    if-eq v3, v9, :cond_4c

    .line 299
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    sget v9, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v3, v9, :cond_4c

    if-eqz v6, :cond_4c

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R3:Z

    if-eqz v3, :cond_4c

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    if-eqz v3, :cond_4c

    .line 300
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb45a38230125L    # 3.768281708538673E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb42c38230125L    # 3.768195565693747E-90

    .line 301
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x2d5eb42838230125L    # 3.7681880750115793E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 303
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    .line 304
    :cond_4c
    sget-char v3, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    sput-char v3, Lcom/e39/ak/e39ibus/app/o1;->I3:C

    .line 305
    :cond_4d
    aget v3, v2, v15

    const/16 v9, 0x15

    if-ne v3, v9, :cond_4e

    .line 306
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->U([I)V

    .line 307
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v3, :cond_4e

    .line 308
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v10, 0x2d5eb40e38230125L    # 3.7681393855774905E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v10}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    .line 309
    sget-object v9, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v9}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v9

    if-nez v9, :cond_4e

    if-eqz v3, :cond_4e

    .line 310
    array-length v3, v2

    const/16 v9, 0x8

    if-le v3, v9, :cond_4e

    .line 311
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb4ed38230125L    # 3.768556991108329E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 312
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_4e
    const/4 v3, 0x1

    .line 313
    aget v9, v2, v3

    if-ne v9, v5, :cond_56

    aget v3, v2, v7

    if-ne v3, v14, :cond_56

    aget v3, v2, v15

    const/16 v5, 0x18

    if-ne v3, v5, :cond_56

    .line 314
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->H0([I)[I

    move-result-object v3

    .line 315
    new-instance v5, Landroid/content/Intent;

    const-wide v9, 0x2d5eb4ca38230125L    # 3.7684914476393634E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 316
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v10, v9, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const v11, 0x7f1201fd

    invoke-static {v9, v11}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v10, v9, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_10

    if-eqz v9, :cond_50

    .line 317
    :try_start_f
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v12, v11, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const v13, 0x7f1201fc

    invoke-static {v11, v13}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v11

    const-wide v16, 0x2d5eb4a638230125L    # 3.768424031499856E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v12, v11, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_4f

    .line 318
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v10, v9, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-static {v9, v13}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x2d5eb4a138230125L    # 3.7684146681471464E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v9, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 319
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    invoke-static {v4, v13}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v16, 0x2d5eb4a338230125L    # 3.76841841348823E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v11, v4, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    goto :goto_18

    :cond_4f
    const/4 v4, 0x0

    const-wide/16 v9, 0x0

    :goto_18
    const/4 v11, 0x1

    add-int/2addr v4, v11

    .line 320
    aget v11, v3, v8

    int-to-long v11, v11

    add-long/2addr v9, v11

    .line 321
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    invoke-static {v12, v13}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v11, v12, v15}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-wide/16 v11, 0xa

    mul-long v11, v11, v9

    int-to-long v14, v4

    .line 322
    div-long/2addr v11, v14

    long-to-float v11, v11

    const/high16 v12, 0x41200000    # 10.0f

    div-float/2addr v11, v12

    const-wide v14, 0x2d5eb49838230125L    # 3.7683978141122696E-90

    .line 323
    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v12, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 324
    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v12}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    iget-object v14, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    invoke-static {v14, v13}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v12, v14, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 325
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    const-wide v14, 0x2d5ebb7438230125L    # 3.7716862235838054E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v11}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 326
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    invoke-static {v11, v13}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v11, 0x2d5ebb6438230125L    # 3.7716562608551353E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_d

    goto :goto_19

    :catch_d
    move-exception v0

    move-object v4, v0

    .line 327
    :try_start_10
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    :cond_50
    :goto_19
    const-wide v9, 0x2d5ebb5d38230125L    # 3.771643152161342E-90

    .line 328
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    aget v9, v3, v8

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v4, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v9, 0x2d5ebb3b38230125L    # 3.7715794813629184E-90

    .line 329
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x1

    aget v10, v3, v9

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v4, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 330
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v5}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 331
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->P5:Z

    if-eqz v4, :cond_51

    .line 332
    aget v4, v3, v8

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->N:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-static {v4, v5}, Lcom/e39/ak/e39ibus/app/o1;->r(ILcom/e39/ak/e39ibus/app/g3/a;)V

    .line 333
    :cond_51
    aget v4, v3, v8

    sput v4, Lcom/e39/ak/e39ibus/app/o1;->K4:I

    .line 334
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    if-nez v4, :cond_53

    .line 335
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v4, :cond_52

    sget-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v4, :cond_52

    goto :goto_1a

    .line 336
    :cond_52
    sget-object v4, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v9, 0x2d5ebb1738230125L    # 3.771512065223411E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_53

    .line 337
    sget v4, Lcom/e39/ak/e39ibus/app/o1;->K4:I

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1;->v(I)V

    .line 338
    :cond_53
    :goto_1a
    aget v4, v3, v8

    if-nez v4, :cond_55

    sget-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->S4:Z

    if-eqz v4, :cond_55

    .line 339
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-eqz v3, :cond_54

    .line 340
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v3}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    new-instance v4, Landroid/content/Intent;

    const-wide v9, 0x2d5ebb0d38230125L    # 3.771493338517992E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 341
    :cond_54
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->S4:Z

    goto :goto_1b

    .line 342
    :cond_55
    aget v3, v3, v8

    if-lez v3, :cond_56

    const/4 v3, 0x1

    .line 343
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->S4:Z

    .line 344
    :cond_56
    :goto_1b
    aget v3, v2, v7

    const/16 v4, 0xbf

    if-ne v3, v4, :cond_58

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0x19

    if-ne v4, v3, :cond_58

    .line 345
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->E0([I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->b1:I

    .line 346
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebbfc38230125L    # 3.7719409067775006E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5ebbd838230125L    # 3.771873490637993E-90

    .line 347
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->b1:I

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 348
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 349
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    if-nez v3, :cond_58

    .line 350
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v3, :cond_57

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v3, :cond_57

    goto :goto_1c

    .line 351
    :cond_57
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e0()Z

    move-result v3

    if-eqz v3, :cond_58

    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v4, 0x2d5ebbb038230125L    # 3.771798583816318E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_58

    .line 352
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->b1:I

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->d(I)V

    .line 353
    :cond_58
    :goto_1c
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->a([I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {v5, v9}, Lcom/e39/ak/e39ibus/app/p1;->f(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v4, v2, v5}, Lcom/e39/ak/e39ibus/app/p1;->h(Ljava/lang/String;[IZ)V

    .line 354
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-lt v3, v7, :cond_59

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->S:I
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_10

    const/16 v4, 0x14

    if-lt v3, v4, :cond_8b

    .line 355
    :cond_59
    :try_start_11
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebba838230125L    # 3.771783602451983E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 356
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 357
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->y:Z

    if-eqz v3, :cond_5a

    .line 358
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebb9338230125L    # 3.7717442763706035E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 359
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_e

    goto :goto_1d

    :catch_e
    move-exception v0

    move-object v3, v0

    .line 360
    :try_start_12
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 361
    :cond_5a
    :goto_1d
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 362
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    sget v4, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v3, v4, :cond_8b

    if-eqz v6, :cond_8b

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    if-eqz v3, :cond_8b

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->P0:Z

    if-nez v3, :cond_8b

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    if-eqz v3, :cond_8b

    .line 363
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebb8a38230125L    # 3.7717274223357266E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 364
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-wide v3, 0x2d5eba5c38230125L    # 3.77116187583208E-90

    .line 365
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5eba5838230125L    # 3.7711543851499123E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    goto/16 :goto_27

    :sswitch_5
    const/4 v3, 0x3

    .line 367
    aget v4, v2, v3

    const/16 v3, 0x39

    if-ne v4, v3, :cond_8b

    .line 368
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5eb01838230125L    # 3.7662404976480274E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 369
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    aget v5, v2, v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/x0;->d(I)V

    const-wide v4, 0x2d5eb0f038230125L    # 3.766644994485073E-90

    .line 370
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-wide v4, 0x2d5eb0e638230125L    # 3.766626267779654E-90

    .line 371
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget-boolean v5, v5, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 372
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    aget v5, v2, v10

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/x0;->b(I)V

    const-wide v4, 0x2d5eb0d538230125L    # 3.766594432380442E-90

    .line 373
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/x0;->g:[Z

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Z)Landroid/content/Intent;

    .line 374
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    aget v5, v2, v17

    const/16 v9, 0xa

    aget v9, v2, v9

    invoke-virtual {v4, v5, v9}, Lcom/e39/ak/e39ibus/app/x0;->c(II)Ljava/lang/String;

    const-wide v4, 0x2d5eb0cc38230125L    # 3.7665775783455652E-90

    .line 375
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/x0;->e:I

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v4, 0x2d5eb0c338230125L    # 3.7665607243106883E-90

    .line 376
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/x0;->f:I

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 377
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto/16 :goto_27

    :sswitch_6
    const/4 v3, 0x3

    .line 378
    aget v4, v2, v3

    if-ne v4, v7, :cond_5b

    const/4 v3, 0x1

    .line 379
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/f1/a;->u:Z

    const/4 v4, 0x4

    .line 380
    aget v9, v2, v4

    if-ne v9, v3, :cond_5b

    .line 381
    invoke-static {}, Lcom/e39/ak/e39ibus/app/f1/a;->a()V

    .line 382
    :cond_5b
    aget v3, v2, v7

    if-ne v3, v12, :cond_63

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v9, 0xa0

    if-ne v4, v9, :cond_64

    const/4 v4, 0x1

    .line 383
    aget v9, v2, v4

    if-ne v9, v3, :cond_5c

    .line 384
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/b1/f;->g:Z

    .line 385
    :cond_5c
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->q0()Z

    move-result v3

    if-eqz v3, :cond_5d

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->I1:Z

    if-eqz v3, :cond_5d

    array-length v3, v2

    const/16 v4, 0x12

    if-le v3, v4, :cond_5d

    .line 386
    new-instance v3, Landroid/content/Intent;

    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->e0:Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 387
    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->f0:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 388
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 389
    :cond_5d
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o0()Z

    move-result v3

    if-eqz v3, :cond_5e

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->u:Z

    if-eqz v3, :cond_5e

    array-length v3, v2

    const/16 v4, 0x12

    if-ge v3, v4, :cond_5e

    array-length v3, v2

    if-le v3, v5, :cond_5e

    .line 390
    new-instance v3, Landroid/content/Intent;

    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->e0:Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 391
    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->g0:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 392
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 393
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5eb9b038230125L    # 3.770839776498877E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5eb9a638230125L    # 3.7708210497934582E-90

    .line 394
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 395
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 396
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->u:Z

    .line 397
    :cond_5e
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    if-eqz v3, :cond_61

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    if-eqz v3, :cond_61

    const/4 v3, 0x0

    :goto_1e
    const/4 v4, 0x4

    .line 398
    aget v9, v2, v4

    if-ge v3, v9, :cond_60

    .line 399
    new-instance v4, Landroid/content/Intent;

    const-wide v11, 0x2d5eb99b38230125L    # 3.7708004504174976E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v4, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v11, 0x2d5eb98f38230125L    # 3.770777978370995E-90

    .line 400
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-array v11, v7, [I

    aget v12, v2, v5

    aput v12, v11, v8

    add-int/lit8 v5, v5, 0x1

    aget v12, v2, v5

    const/4 v13, 0x1

    aput v12, v11, v13

    invoke-virtual {v4, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const-wide v11, 0x2d5eb98138230125L    # 3.770751760983409E-90

    .line 401
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aget v11, v2, v5

    and-int/lit8 v11, v11, 0x1f

    invoke-virtual {v4, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 v5, v5, 0x1

    const/4 v9, 0x4

    .line 402
    aget v11, v2, v9

    const/4 v9, 0x1

    sub-int/2addr v11, v9

    if-ne v3, v11, :cond_5f

    const-wide v11, 0x2d5eb86c38230125L    # 3.770233031243309E-90

    .line 403
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 404
    :cond_5f
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v4}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    :cond_60
    const/4 v3, 0x4

    .line 405
    aget v4, v2, v3

    if-nez v4, :cond_61

    .line 406
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb86138230125L    # 3.7702124318673483E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eb85538230125L    # 3.7701899598208457E-90

    .line 407
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v4, 0x2d5eb84038230125L    # 3.7701506337394663E-90

    .line 408
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 409
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 410
    :cond_61
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    if-eqz v3, :cond_62

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    if-eqz v3, :cond_62

    .line 411
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb83538230125L    # 3.7701300343635057E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eb82938230125L    # 3.770107562317003E-90

    .line 412
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 413
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 414
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    :cond_62
    const/4 v3, 0x1

    .line 415
    aget v3, v2, v3

    if-ne v3, v10, :cond_63

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/f1/a;->i:Z

    if-eqz v3, :cond_63

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->m0()Z

    move-result v3

    if-eqz v3, :cond_63

    .line 416
    sget-object v3, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5eb81f38230125L    # 3.7700888356115844E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    .line 417
    sget-object v4, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v4}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v4

    if-nez v4, :cond_63

    if-eqz v3, :cond_63

    .line 418
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb80238230125L    # 3.77003452816587E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eb8de38230125L    # 3.770446515685083E-90

    .line 419
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    aget v9, v2, v5

    invoke-virtual {v3, v4, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 420
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_63
    const/4 v3, 0x3

    .line 421
    :cond_64
    aget v4, v2, v3

    const/16 v3, 0x35

    if-ne v4, v3, :cond_8b

    if-nez v6, :cond_8b

    .line 422
    sget-object v3, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5eb8b438230125L    # 3.770367863522324E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    .line 423
    sget-object v4, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v4}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v4

    if-nez v4, :cond_8b

    if-eqz v3, :cond_8b

    .line 424
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb89b38230125L    # 3.770321046758777E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5ebf7738230125L    # 3.773609456230313E-90

    .line 425
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 426
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    .line 427
    :sswitch_7
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->d0:Ljava/lang/String;

    const-wide v4, 0x2d5eb1ce38230125L    # 3.7670607273453695E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8b

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0x23

    if-ne v4, v3, :cond_8b

    .line 428
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->y0([I)I

    move-result v3

    .line 429
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    .line 430
    new-instance v4, Landroid/content/Intent;

    const-wide v9, 0x2d5eb1c738230125L    # 3.7670476186515763E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb1a338230125L    # 3.7669802025120688E-90

    .line 431
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 432
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v3}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    invoke-virtual {v3, v4}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    .line 433
    :sswitch_8
    aget v3, v2, v7

    if-ne v3, v12, :cond_6b

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v9, 0xa0

    if-ne v4, v9, :cond_6c

    const/4 v4, 0x1

    .line 434
    aget v9, v2, v4

    if-ne v9, v3, :cond_65

    .line 435
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/m2;->a:Z

    .line 436
    :cond_65
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->J1:Z

    if-eqz v3, :cond_66

    array-length v3, v2

    const/16 v4, 0x12

    if-le v3, v4, :cond_66

    .line 437
    new-instance v3, Landroid/content/Intent;

    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->n0:Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 438
    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->p0:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 439
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 440
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->J1:Z

    .line 441
    :cond_66
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->G1:Z

    if-eqz v3, :cond_67

    array-length v3, v2

    const/16 v4, 0x12

    if-ge v3, v4, :cond_67

    .line 442
    new-instance v3, Landroid/content/Intent;

    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->n0:Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 443
    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->o0:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 444
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 445
    new-instance v3, Landroid/content/Intent;

    const-wide v13, 0x2d5eba2d38230125L    # 3.7710738603166116E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v13, 0x2d5eba2338230125L    # 3.771055133611193E-90

    .line 446
    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 447
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 448
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->G1:Z

    .line 449
    :cond_67
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    if-eqz v3, :cond_6a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    if-eqz v3, :cond_6a

    .line 450
    array-length v3, v2

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-static {v2, v5, v3}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v3

    const-wide v4, 0x2d5eba1438230125L    # 3.7710270435530647E-90

    .line 451
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    .line 452
    :goto_1f
    array-length v11, v3

    const/4 v13, 0x3

    div-int/2addr v11, v13

    if-ge v4, v11, :cond_69

    .line 453
    new-instance v11, Landroid/content/Intent;

    const-wide v13, 0x2d5eba0d38230125L    # 3.7710139348592716E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v13, 0x2d5eba0138230125L    # 3.770991462812769E-90

    .line 454
    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v13, 0x2d5ebaf538230125L    # 3.771448394424987E-90

    .line 455
    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x3

    new-array v15, v14, [I

    aget v14, v3, v9

    aput v14, v15, v8

    add-int/lit8 v14, v9, 0x1

    aget v17, v3, v14

    const/16 v18, 0x1

    aput v17, v15, v18

    add-int/lit8 v9, v9, 0x2

    aget v9, v3, v9

    aput v9, v15, v7

    invoke-virtual {v11, v13, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    add-int/lit8 v14, v14, 0x1

    const-wide v17, 0x2d5ebaef38230125L    # 3.7714371584017357E-90

    .line 456
    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aget v13, v3, v14

    invoke-virtual {v11, v9, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 v5, v5, 0x1

    .line 457
    array-length v9, v3

    const/4 v13, 0x1

    sub-int/2addr v9, v13

    if-ne v14, v9, :cond_68

    const-wide v3, 0x2d5ebada38230125L    # 3.7713978323203563E-90

    .line 458
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 459
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v3}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    invoke-virtual {v3, v11}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_20

    .line 460
    :cond_68
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v11}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    add-int/lit8 v9, v14, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_69
    :goto_20
    const/4 v3, 0x4

    .line 461
    aget v4, v2, v3

    if-nez v4, :cond_6a

    .line 462
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebacf38230125L    # 3.7713772329443957E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5ebac338230125L    # 3.771354760897893E-90

    .line 463
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v4, 0x2d5ebaae38230125L    # 3.7713154348165137E-90

    .line 464
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 465
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 466
    :cond_6a
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    if-eqz v3, :cond_6b

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    if-eqz v3, :cond_6b

    .line 467
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebaa338230125L    # 3.771294835440553E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eba9738230125L    # 3.7712723633940506E-90

    .line 468
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 469
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 470
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    :cond_6b
    const/4 v3, 0x3

    .line 471
    :cond_6c
    aget v4, v2, v3

    if-eq v4, v10, :cond_6d

    aget v4, v2, v3

    const/16 v3, 0x5a

    if-ne v4, v3, :cond_71

    .line 472
    :cond_6d
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-nez v3, :cond_6f

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-nez v3, :cond_6e

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    if-eqz v3, :cond_6f

    :cond_6e
    const/4 v3, 0x1

    .line 473
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 474
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 475
    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/e$m;

    invoke-direct {v3}, Lcom/e39/ak/e39ibus/app/j2/e$m;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 476
    :cond_6f
    sget-wide v3, Lcom/e39/ak/e39ibus/app/o1;->S3:J

    const-wide/16 v13, 0x2710

    add-long/2addr v3, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    cmp-long v5, v3, v13

    if-gez v5, :cond_70

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    if-eqz v3, :cond_70

    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    sget v4, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-eq v3, v4, :cond_70

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R3:Z

    if-nez v3, :cond_70

    .line 477
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eba8538230125L    # 3.7712386553242968E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 478
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const-wide v3, 0x2d5eb96338230125L    # 3.7706955808671525E-90

    .line 479
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5eb95f38230125L    # 3.770688090184985E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    .line 480
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    .line 481
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/e39/ak/e39ibus/app/o1;->S3:J

    .line 482
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    if-eqz v3, :cond_70

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    if-nez v3, :cond_70

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->y:Z

    if-eqz v3, :cond_70

    .line 483
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->N:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v4}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v4

    if-ge v3, v4, :cond_70

    .line 484
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb95338230125L    # 3.7706656181384825E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 485
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_70
    const/4 v3, 0x3

    .line 486
    aget v4, v2, v3

    const/16 v3, 0x5a

    if-ne v4, v3, :cond_71

    .line 487
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb94438230125L    # 3.7706375280803543E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 488
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 489
    :cond_71
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    sget v4, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v3, v4, :cond_73

    if-eqz v6, :cond_73

    .line 490
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->R:Landroid/os/CountDownTimer;

    if-eqz v3, :cond_72

    .line 491
    invoke-virtual {v3}, Landroid/os/CountDownTimer;->cancel()V

    .line 492
    :cond_72
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb92d38230125L    # 3.770594456657891E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eb90938230125L    # 3.7705270405183836E-90

    .line 493
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const-wide v4, 0x2d5eb9e538230125L    # 3.7709390280375965E-90

    .line 494
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->N:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/g3/a;->d()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 495
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_21

    :cond_73
    const/4 v3, 0x3

    .line 496
    aget v4, v2, v3

    if-ne v4, v10, :cond_75

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e0()Z

    move-result v3

    if-eqz v3, :cond_75

    .line 497
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->R:Landroid/os/CountDownTimer;

    if-eqz v3, :cond_74

    .line 498
    invoke-virtual {v3}, Landroid/os/CountDownTimer;->cancel()V

    .line 499
    :cond_74
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->R:Landroid/os/CountDownTimer;

    invoke-virtual {v3}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_10

    .line 500
    :cond_75
    :goto_21
    :try_start_13
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    if-eqz v3, :cond_76

    .line 501
    aget v3, v2, v7

    if-ne v3, v12, :cond_76

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0xa0

    if-ne v4, v3, :cond_76

    array-length v3, v2

    const/16 v4, 0xd

    if-le v3, v4, :cond_76

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f0()Z

    move-result v3

    if-eqz v3, :cond_76

    .line 502
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb9d938230125L    # 3.770916555991094E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eb9b538230125L    # 3.7708491398515864E-90

    .line 503
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 504
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 505
    :cond_76
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v3, :cond_8b

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v3, :cond_8b

    array-length v3, v2

    const/16 v4, 0x8

    if-le v3, v4, :cond_8b

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0xa0

    if-ne v4, v3, :cond_8b

    .line 506
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/j2/e;->c2([I)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    .line 507
    aget-object v4, v3, v4

    aget-object v5, v3, v8

    aget-object v9, v3, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/4 v10, 0x3

    aget-object v3, v3, v10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v4, v5, v9, v3}, Lcom/e39/ak/e39ibus/app/o1;->p(Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_f

    goto/16 :goto_27

    :catch_f
    move-exception v0

    move-object v3, v0

    .line 508
    :try_start_14
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_27

    .line 509
    :sswitch_9
    aget v3, v2, v7

    if-ne v3, v12, :cond_8b

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0xa0

    if-ne v4, v3, :cond_8b

    array-length v3, v2

    const/16 v4, 0xd

    if-le v3, v4, :cond_8b

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v4, 0x2d5ebc2f38230125L    # 3.7720364129751363E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8b

    .line 510
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebc2b38230125L    # 3.772028922292969E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5ebc0738230125L    # 3.7719615061534613E-90

    .line 511
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/util/Locale;

    sget-object v9, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    invoke-direct {v5, v9}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5ebcde38230125L    # 3.772364130319965E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->x0([I)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v10, v8

    invoke-static {v5, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 512
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    .line 513
    :sswitch_a
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->Q:Lcom/e39/ak/e39ibus/app/y1;

    if-nez v3, :cond_77

    .line 514
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 515
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    new-instance v4, Lcom/e39/ak/e39ibus/app/y1;

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-direct {v4, v5}, Lcom/e39/ak/e39ibus/app/y1;-><init>(Landroid/content/Context;)V

    iput-object v4, v3, Lcom/e39/ak/e39ibus/app/p1;->Q:Lcom/e39/ak/e39ibus/app/y1;

    .line 516
    :cond_77
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->t0()Z

    move-result v3

    if-eqz v3, :cond_78

    aget v3, v2, v7

    const/16 v4, 0x6a

    if-ne v3, v4, :cond_78

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0x32

    if-ne v4, v3, :cond_78

    const/4 v3, 0x4

    .line 517
    aget v4, v2, v3

    .line 518
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 519
    new-instance v3, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-direct {v3, v5}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v9, v5, Lcom/e39/ak/e39ibus/app/p1;->Q:Lcom/e39/ak/e39ibus/app/y1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {v9, v4, v5, v8}, Lcom/e39/ak/e39ibus/app/y1;->a(ILandroid/content/Context;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V

    .line 520
    invoke-static {}, Landroid/os/Looper;->loop()V

    goto/16 :goto_27

    .line 521
    :cond_78
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A5:Z

    if-eqz v3, :cond_8b

    .line 522
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->Q:Lcom/e39/ak/e39ibus/app/y1;

    invoke-virtual {v3, v2}, Lcom/e39/ak/e39ibus/app/y1;->b([I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/y1;->c(Ljava/lang/String;Lcom/e39/ak/e39ibus/app/x0;)V

    goto/16 :goto_27

    .line 523
    :sswitch_b
    aget v3, v2, v7

    const/16 v4, 0xbf

    if-ne v3, v4, :cond_8b

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0x74

    if-ne v4, v3, :cond_8b

    .line 524
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->h([I)V

    goto/16 :goto_27

    .line 525
    :sswitch_c
    aget v4, v2, v7

    .line 526
    aget v4, v2, v7

    .line 527
    aget v4, v2, v7

    .line 528
    aget v4, v2, v7

    .line 529
    aget v4, v2, v7

    const/16 v5, 0xd0

    if-ne v4, v5, :cond_8b

    const/4 v4, 0x3

    .line 530
    aget v5, v2, v4

    const/16 v4, 0xc

    if-ne v5, v4, :cond_79

    .line 531
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->N([I)V

    .line 532
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    const/16 v5, 0xb

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/p1;->g(I[I)V

    :cond_79
    const/4 v4, 0x3

    .line 533
    aget v5, v2, v4

    const/16 v4, 0x9f

    if-ne v5, v4, :cond_8b

    .line 534
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->X()V

    .line 535
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    const/16 v5, 0xb

    invoke-virtual {v4, v5, v3}, Lcom/e39/ak/e39ibus/app/p1;->g(I[I)V

    goto/16 :goto_27

    .line 536
    :sswitch_d
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v3, :cond_7a

    .line 537
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5ebf4c38230125L    # 3.773528931397012E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    .line 538
    sget-object v4, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v4}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v4

    if-ne v4, v7, :cond_8b

    if-eqz v3, :cond_8b

    .line 539
    array-length v3, v2

    const/16 v4, 0x8

    if-le v3, v4, :cond_8b

    .line 540
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebf3338230125L    # 3.7734821146334653E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5ebf0f38230125L    # 3.7734146984939577E-90

    .line 541
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 542
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    .line 543
    :cond_7a
    array-length v3, v2

    const/16 v4, 0x8

    if-le v3, v4, :cond_8b

    .line 544
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/r1/a;->Y1([ILandroid/content/SharedPreferences;)V

    goto/16 :goto_27

    .line 545
    :sswitch_e
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/x0;->n()V

    const/4 v3, 0x3

    .line 546
    aget v4, v2, v3

    const/16 v3, 0x39

    if-ne v4, v3, :cond_8b

    .line 547
    new-instance v3, Landroid/content/Intent;

    const-wide v11, 0x2d5eb07f38230125L    # 3.7664333827138407E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 548
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    aget v5, v2, v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/x0;->d(I)V

    const-wide v4, 0x2d5eb05738230125L    # 3.7663584758921656E-90

    .line 549
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-wide v4, 0x2d5eb04538230125L    # 3.766324767822412E-90

    .line 550
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget-boolean v5, v5, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 551
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    aget v5, v2, v10

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/x0;->b(I)V

    const-wide v4, 0x2d5eb03838230125L    # 3.7663004231053675E-90

    .line 552
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/x0;->g:[Z

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Z)Landroid/content/Intent;

    .line 553
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    aget v5, v2, v17

    const/16 v9, 0xa

    aget v9, v2, v9

    invoke-virtual {v4, v5, v9}, Lcom/e39/ak/e39ibus/app/x0;->c(II)Ljava/lang/String;

    const-wide v4, 0x2d5eb03338230125L    # 3.766291059752658E-90

    .line 554
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/x0;->e:I

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v4, 0x2d5eb02638230125L    # 3.7662667150356137E-90

    .line 555
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p1;->L:Lcom/e39/ak/e39ibus/app/x0;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/x0;->f:I

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 556
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto/16 :goto_27

    :sswitch_f
    const/4 v3, 0x3

    .line 557
    aget v4, v2, v3

    const/16 v3, 0x7c

    if-ne v4, v3, :cond_8b

    const/4 v3, 0x1

    .line 558
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->h:Z

    .line 559
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-wide v9, 0x2d5eb1f938230125L    # 3.76714125217867E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 560
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->k1([I)V

    .line 561
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb1f338230125L    # 3.767130016155419E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 562
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_27

    .line 563
    :sswitch_10
    aget v3, v2, v7

    const/16 v4, 0x80

    if-ne v3, v4, :cond_7b

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0x54

    if-ne v4, v3, :cond_7b

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v9, 0x2d5eb2e838230125L    # 3.7675888204381787E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 564
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->I0([I)[Ljava/lang/String;

    .line 565
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb2e738230125L    # 3.767586947767637E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 566
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 567
    :cond_7b
    aget v3, v2, v7

    if-ne v3, v12, :cond_83

    const/4 v3, 0x3

    .line 568
    aget v4, v2, v3

    const/16 v9, 0xa0

    if-ne v4, v9, :cond_82

    const/4 v4, 0x1

    .line 569
    aget v9, v2, v4

    if-ne v9, v3, :cond_7c

    .line 570
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/b1/b;->a:Z

    .line 571
    :cond_7c
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    if-eqz v3, :cond_7d

    array-length v3, v2

    const/16 v4, 0x12

    if-le v3, v4, :cond_7d

    .line 572
    new-instance v3, Landroid/content/Intent;

    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->k0:Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 573
    sget-object v4, Lcom/e39/ak/e39ibus/app/c1;->m0:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 574
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 575
    :cond_7d
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    if-eqz v3, :cond_7e

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->K1:Z

    if-eqz v3, :cond_7e

    array-length v3, v2

    const/16 v4, 0x12

    if-ge v3, v4, :cond_7e

    .line 576
    new-instance v3, Landroid/content/Intent;

    const-wide v9, 0x2d5eb2bc38230125L    # 3.767506422934336E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v9, 0x2d5eb2b238230125L    # 3.7674876962289174E-90

    .line 577
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 578
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 579
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->K1:Z

    .line 580
    :cond_7e
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    if-eqz v3, :cond_81

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    if-eqz v3, :cond_81

    .line 581
    array-length v3, v2

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const/4 v9, 0x4

    invoke-static {v2, v9, v3}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v3

    .line 582
    array-length v9, v2

    sub-int/2addr v9, v4

    invoke-static {v2, v5, v9}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v4

    .line 583
    array-length v5, v3

    rem-int/2addr v5, v7

    if-eqz v5, :cond_7f

    const/4 v5, 0x4

    aget v9, v2, v5

    array-length v5, v4

    div-int/2addr v5, v7

    if-ne v9, v5, :cond_7f

    move-object v3, v4

    :cond_7f
    const-wide v4, 0x2d5eb2a738230125L    # 3.7674670968529567E-90

    .line 584
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 585
    :goto_22
    array-length v9, v3

    div-int/2addr v9, v7

    if-ge v4, v9, :cond_81

    .line 586
    new-instance v9, Landroid/content/Intent;

    const-wide v10, 0x2d5eb29c38230125L    # 3.767446497476996E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v10, 0x2d5eb29038230125L    # 3.7674240254304936E-90

    .line 587
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    new-array v11, v7, [I

    aget v12, v3, v5

    aput v12, v11, v8

    add-int/lit8 v5, v5, 0x1

    aget v12, v3, v5

    const/4 v13, 0x1

    aput v12, v11, v13

    invoke-virtual {v9, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const-wide v10, 0x2d5eb28a38230125L    # 3.7674127894072423E-90

    .line 588
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    aget v11, v3, v5

    and-int/lit8 v11, v11, 0x1f

    invoke-virtual {v9, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 589
    array-length v10, v3

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    if-ne v5, v10, :cond_80

    const-wide v3, 0x2d5eb17138230125L    # 3.766886568984975E-90

    .line 590
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 591
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v3}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    invoke-virtual {v3, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_23

    .line 592
    :cond_80
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v10}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v10

    invoke-virtual {v10, v9}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 593
    :cond_81
    :goto_23
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    if-eqz v3, :cond_83

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    if-eqz v3, :cond_83

    .line 594
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb16a38230125L    # 3.7668734602911818E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eb15e38230125L    # 3.7668509882446793E-90

    .line 595
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 596
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 597
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    goto :goto_24

    .line 598
    :cond_82
    aget v4, v2, v3

    const/16 v3, 0xb0

    if-ne v4, v3, :cond_83

    .line 599
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    if-eqz v3, :cond_83

    .line 600
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb14c38230125L    # 3.7668172801749255E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5eb14038230125L    # 3.766794808128423E-90

    .line 601
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v4, 0x2d5eb12f38230125L    # 3.766762972729211E-90

    .line 602
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 603
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 604
    :cond_83
    :goto_24
    aget v3, v2, v7

    const/16 v4, 0xbf

    if-ne v3, v4, :cond_8b

    const/4 v3, 0x3

    .line 605
    aget v4, v2, v3

    const/16 v3, 0x72

    if-ne v4, v3, :cond_84

    const/4 v3, 0x4

    .line 606
    aget v4, v2, v3

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1;->q(I)V

    :cond_84
    const/4 v3, 0x3

    .line 607
    aget v4, v2, v3

    const/16 v3, 0x76

    if-ne v4, v3, :cond_85

    const/4 v3, 0x4

    .line 608
    aget v4, v2, v3

    if-ne v4, v7, :cond_85

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-eqz v3, :cond_85

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->s2:Ljava/lang/String;

    const-wide v4, 0x2d5eb12038230125L    # 3.766734882671083E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_85

    .line 609
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->s1()V

    :cond_85
    const/4 v3, 0x3

    .line 610
    aget v4, v2, v3

    const/16 v5, 0x7a

    if-ne v4, v5, :cond_8b

    .line 611
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    .line 612
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->K0([I)V

    .line 613
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v5, 0x7f1201cf

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_88

    .line 614
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->b:Z

    if-nez v3, :cond_87

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->c:Z

    if-nez v3, :cond_87

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->d:Z

    if-nez v3, :cond_87

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->e:Z

    if-eqz v3, :cond_86

    goto :goto_25

    .line 615
    :cond_86
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->x:Z

    if-eqz v3, :cond_88

    .line 616
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->N:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/g3/a;->e()V

    .line 617
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->x:Z

    goto :goto_26

    .line 618
    :cond_87
    :goto_25
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->x:Z

    if-nez v3, :cond_88

    .line 619
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/p1;->N:Lcom/e39/ak/e39ibus/app/g3/a;

    sget v4, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    const/4 v3, 0x1

    .line 620
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->x:Z

    .line 621
    :cond_88
    :goto_26
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->g5:Z

    if-nez v3, :cond_8a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    if-nez v3, :cond_8a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    if-nez v3, :cond_8a

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-nez v3, :cond_8a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->a1:Z

    if-nez v3, :cond_8a

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-eqz v3, :cond_8a

    .line 622
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->U4:Z

    if-eqz v3, :cond_89

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->V4:Z

    if-nez v3, :cond_89

    const/4 v3, 0x1

    .line 623
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->T4:Z

    .line 624
    new-instance v3, Lcom/e39/ak/e39ibus/app/o1$o;

    invoke-direct {v3}, Lcom/e39/ak/e39ibus/app/o1$o;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 625
    :cond_89
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/e39/ak/e39ibus/app/p1$b$a;

    invoke-direct {v4, v1}, Lcom/e39/ak/e39ibus/app/p1$b$a;-><init>(Lcom/e39/ak/e39ibus/app/p1$b;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 626
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 627
    :cond_8a
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5eb12238230125L    # 3.7667386280121666E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 628
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 629
    :cond_8b
    :goto_27
    aget v3, v2, v8

    const/16 v4, 0x80

    if-eq v3, v4, :cond_8c

    aget v3, v2, v8

    const/16 v4, 0x5b

    if-ne v3, v4, :cond_8f

    :cond_8c
    aget v3, v2, v7

    const/16 v4, 0xc0

    if-eq v3, v4, :cond_8d

    aget v3, v2, v7

    const/16 v4, 0xe7

    if-ne v3, v4, :cond_8f

    .line 630
    :cond_8d
    aget v3, v2, v8

    const/16 v4, 0x80

    if-ne v3, v4, :cond_8e

    .line 631
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/b2;->e:Z

    goto :goto_28

    .line 632
    :cond_8e
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/b2;->e:Z

    .line 633
    :goto_28
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebc9838230125L    # 3.7722330433820334E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5ebc9338230125L    # 3.772223680029324E-90

    .line 634
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 635
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const/4 v3, 0x3

    .line 636
    aget v4, v2, v3

    const/16 v3, 0x21

    if-ne v4, v3, :cond_8f

    .line 637
    aget v3, v2, v8

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/b2;->b(I)V

    .line 638
    :cond_8f
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    sget v4, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    if-ne v3, v4, :cond_91

    if-eqz v6, :cond_91

    .line 639
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->a([I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ebc8738230125L    # 3.7722012079828215E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_90

    const/4 v3, 0x3

    aget v4, v2, v3

    const/16 v3, 0x2a

    if-ne v4, v3, :cond_91

    const/4 v3, 0x4

    aget v3, v2, v3

    if-nez v3, :cond_91

    .line 640
    :cond_90
    new-instance v3, Landroid/content/Intent;

    const-wide v4, 0x2d5ebc8338230125L    # 3.772193717300654E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5ec35b38230125L    # 3.7754746360900223E-90

    .line 641
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 642
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v4}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_91
    const/4 v3, 0x3

    .line 643
    aget v2, v2, v3
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_10

    goto :goto_29

    :catch_10
    move-exception v0

    move-object v2, v0

    .line 644
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_92
    :goto_29
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_10
        0x8 -> :sswitch_f
        0x18 -> :sswitch_e
        0x30 -> :sswitch_d
        0x3f -> :sswitch_c
        0x44 -> :sswitch_b
        0x50 -> :sswitch_a
        0x5b -> :sswitch_9
        0x60 -> :sswitch_8
        0x68 -> :sswitch_7
        0x6a -> :sswitch_6
        0x76 -> :sswitch_5
        0x80 -> :sswitch_4
        0x8a -> :sswitch_3
        0xaa -> :sswitch_2
        0xc8 -> :sswitch_1
        0xd0 -> :sswitch_0
    .end sparse-switch
.end method

.class Lcom/e39/ak/e39ibus/app/MainActivity$b0;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;->u0(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 1
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->b:Ljava/lang/String;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v2

    .line 2
    array-length v3, v2

    const/4 v4, 0x4

    if-le v3, v4, :cond_5d

    .line 3
    :try_start_0
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->R([I)Z

    move-result v3

    if-eqz v3, :cond_5d

    array-length v3, v2

    const/4 v5, 0x1

    aget v6, v2, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_13

    const/4 v7, 0x2

    add-int/2addr v6, v7

    if-ne v3, v6, :cond_5d

    const/4 v3, 0x0

    .line 4
    :try_start_1
    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5ee48638230125L    # 3.791375481661099E-90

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

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    const/4 v6, 0x0

    .line 5
    :try_start_2
    aget v8, v2, v6

    const/16 v9, 0x80

    const/16 v11, 0x14

    const/16 v15, 0xa

    const/16 v13, 0xa0

    const/16 v14, 0x3f

    const v4, 0x7f0904b1

    const/16 v12, 0x12

    const/4 v10, 0x3

    sparse-switch v8, :sswitch_data_0

    :cond_0
    :goto_0
    const/4 v5, 0x0

    goto/16 :goto_18

    .line 6
    :sswitch_0
    sget-object v8, Lcom/e39/ak/e39ibus/app/o1;->x2:[I

    invoke-static {v2, v8}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 7
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/b1/c;->a:Z

    .line 8
    :cond_1
    aget v5, v2, v7

    if-ne v5, v14, :cond_b

    aget v5, v2, v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_13

    if-ne v5, v13, :cond_b

    .line 9
    :try_start_3
    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v13, 0x2d5eeb9338230125L    # 3.7947556519891866E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v13, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v13}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    .line 10
    sget-object v8, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    const v14, 0x7f120182

    invoke-virtual {v13, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v13

    const-wide v16, 0x2d5eea7638230125L    # 3.7942219408847517E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v8, v13, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v13, 0x2d5eea7238230125L    # 3.794214450202584E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/4 v8, 0x2

    goto :goto_1

    :cond_2
    const/4 v8, 0x3

    .line 11
    :goto_1
    sget-object v13, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v13}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v13

    if-ne v13, v8, :cond_3

    if-eqz v5, :cond_3

    array-length v5, v2

    if-le v5, v11, :cond_3

    .line 12
    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    invoke-static {v4, v8}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/r1/d;

    .line 13
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 14
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/r1/d;->X1([I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 15
    :catch_1
    :cond_3
    :try_start_4
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    if-eqz v5, :cond_4

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->H1:Z

    if-eqz v5, :cond_4

    array-length v5, v2

    if-ge v5, v12, :cond_4

    .line 16
    new-instance v5, Landroid/content/Intent;

    sget-object v8, Lcom/e39/ak/e39ibus/app/c1;->h0:Ljava/lang/String;

    invoke-direct {v5, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 17
    sget-object v8, Lcom/e39/ak/e39ibus/app/c1;->i0:Ljava/lang/String;

    invoke-virtual {v5, v8, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 18
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v8}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v8

    invoke-virtual {v8, v5}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 19
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->H1:Z

    .line 20
    :cond_4
    array-length v5, v2

    if-le v5, v11, :cond_a

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/j2/a;->I0:Z

    if-eqz v5, :cond_a

    .line 21
    sput v15, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    .line 22
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->l([I)V

    .line 23
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    if-nez v5, :cond_8

    .line 24
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v5, :cond_5

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v5, :cond_5

    goto :goto_3

    .line 25
    :cond_5
    array-length v5, v2

    const/16 v8, 0x1a

    if-le v5, v8, :cond_7

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-nez v5, :cond_7

    .line 26
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->B0([I)I

    move-result v5

    sput v5, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    .line 27
    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v13, 0x2d5eea6e38230125L    # 3.7942069595204167E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 28
    sget v5, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    const/16 v8, -0x1f4

    if-eq v5, v8, :cond_6

    .line 29
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    goto :goto_2

    .line 30
    :cond_6
    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    .line 31
    :cond_7
    :goto_2
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->C0([I)I

    move-result v5

    sput v5, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    .line 32
    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v13, 0x2d5eea6638230125L    # 3.7941919781560817E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 33
    sget v5, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->B(I)V

    .line 34
    :cond_8
    :goto_3
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    if-nez v5, :cond_9

    if-eqz v3, :cond_9

    .line 35
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v5}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    .line 36
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    invoke-static {v4, v6}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/j2/a;

    .line 37
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v8

    if-eqz v8, :cond_9

    .line 38
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->X1([I)V

    .line 39
    :cond_9
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->I0:Z

    .line 40
    :cond_a
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    if-eqz v5, :cond_b

    array-length v5, v2

    if-le v5, v12, :cond_b

    .line 41
    new-instance v5, Landroid/content/Intent;

    sget-object v8, Lcom/e39/ak/e39ibus/app/c1;->h0:Ljava/lang/String;

    invoke-direct {v5, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 42
    sget-object v8, Lcom/e39/ak/e39ibus/app/c1;->j0:Ljava/lang/String;

    invoke-virtual {v5, v8, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 43
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v8}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v8

    invoke-virtual {v8, v5}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 44
    :cond_b
    aget v5, v2, v7

    if-ne v5, v9, :cond_e

    aget v5, v2, v10

    const/16 v8, 0x54

    if-ne v5, v8, :cond_e

    .line 45
    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v5, :cond_c

    .line 46
    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v11, 0x2d5eea5e38230125L    # 3.7941769967917467E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v11, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v11}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    .line 47
    sget-object v8, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v8}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v8

    if-nez v8, :cond_d

    if-eqz v5, :cond_d

    .line 48
    array-length v5, v2

    const/16 v8, 0x8

    if-le v5, v8, :cond_d

    .line 49
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v8, Lcom/e39/ak/e39ibus/app/MainActivity$b0$r;

    invoke-direct {v8, v1, v2}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$r;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;[I)V

    invoke-virtual {v5, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_4

    .line 50
    :cond_c
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->I0([I)[Ljava/lang/String;

    move-result-object v5

    .line 51
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/j2/a;->K0:Z

    if-eqz v8, :cond_d

    .line 52
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->K0:Z

    .line 53
    aget-object v5, v5, v6

    sget-object v8, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    invoke-static {v5, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    const-wide v11, 0x2d5eea3d38230125L    # 3.7941151986638647E-90

    .line 54
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/e39/ak/e39ibus/app/o1;->R:Ljava/lang/String;

    :cond_d
    :goto_4
    const/16 v5, 0x22

    .line 55
    sput v5, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    .line 56
    :cond_e
    aget v5, v2, v7

    const/16 v8, 0xbf

    if-ne v5, v8, :cond_0

    aget v5, v2, v10

    const/16 v8, 0x5b

    if-ne v5, v8, :cond_0

    const/16 v5, 0x28

    .line 57
    sput v5, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    const/4 v5, 0x4

    .line 58
    aget v8, v2, v5

    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/o1$n;->d(I)V

    const/4 v5, 0x6

    .line 59
    aget v5, v2, v5

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1$n;->a(I)V

    .line 60
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v8, Lcom/e39/ak/e39ibus/app/MainActivity$b0$s;

    invoke-direct {v8, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$s;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v5, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v5, 0x4

    .line 61
    aget v8, v2, v5

    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/o1;->k(I)V

    .line 62
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    if-nez v5, :cond_f

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-nez v5, :cond_f

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    if-nez v5, :cond_f

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    if-eqz v5, :cond_10

    :cond_f
    sget v5, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sget v8, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    if-lt v5, v8, :cond_10

    .line 63
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v5, :cond_10

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-nez v5, :cond_10

    .line 64
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f()V

    .line 65
    :cond_10
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1$n;->e:Z

    if-nez v5, :cond_11

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-eqz v5, :cond_0

    :cond_11
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-eqz v5, :cond_0

    .line 66
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e()V

    goto/16 :goto_0

    .line 67
    :sswitch_1
    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->d0:Ljava/lang/String;

    const-wide v11, 0x2d5eeb9a38230125L    # 3.7947687606829798E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    aget v5, v2, v10

    const/16 v8, 0x23

    if-ne v5, v8, :cond_0

    .line 68
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    if-nez v5, :cond_0

    if-eqz v3, :cond_0

    .line 69
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    invoke-static {v4, v6}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/j2/a;

    .line 70
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 71
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->c2([I)V

    goto/16 :goto_0

    .line 72
    :sswitch_2
    aget v8, v2, v7

    const/16 v11, 0xab

    if-ne v8, v11, :cond_0

    .line 73
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    .line 74
    aget v5, v2, v10

    if-ne v5, v7, :cond_12

    const/4 v5, 0x4

    aget v8, v2, v5

    if-nez v8, :cond_12

    .line 75
    new-instance v5, Landroid/content/Intent;

    const-wide v13, 0x2d5ee95c38230125L    # 3.7936938477919424E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 76
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v8, v5}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    .line 77
    :cond_12
    aget v5, v2, v10

    const/16 v8, 0xcc

    if-ne v5, v8, :cond_13

    .line 78
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->B0([I)I

    .line 79
    :cond_13
    aget v5, v2, v10

    const/16 v8, 0xe0

    if-ne v5, v8, :cond_0

    array-length v5, v2

    const/16 v8, 0x13

    if-le v5, v8, :cond_0

    const/4 v5, 0x4

    .line 80
    aget v8, v2, v5

    mul-int/lit16 v8, v8, 0x100

    const/4 v5, 0x5

    aget v5, v2, v5

    add-int/2addr v8, v5

    const/4 v5, 0x6

    .line 81
    aget v5, v2, v5

    mul-int/lit16 v5, v5, 0x100

    const/4 v11, 0x7

    aget v11, v2, v11

    add-int/2addr v5, v11

    const/16 v11, 0x8

    .line 82
    aget v11, v2, v11

    mul-int/lit16 v11, v11, 0x100

    const/16 v13, 0x9

    aget v13, v2, v13

    add-int/2addr v11, v13

    .line 83
    aget v13, v2, v15

    mul-int/lit16 v13, v13, 0x100

    const/16 v14, 0xb

    aget v14, v2, v14

    add-int/2addr v13, v14

    const/16 v14, 0xc

    .line 84
    aget v14, v2, v14

    mul-int/lit16 v14, v14, 0x100

    const/16 v15, 0xd

    aget v15, v2, v15

    add-int/2addr v14, v15

    const/16 v15, 0xe

    .line 85
    aget v15, v2, v15

    mul-int/lit16 v15, v15, 0x100

    const/16 v16, 0xf

    aget v16, v2, v16

    add-int v15, v15, v16

    const/16 v16, 0x10

    .line 86
    aget v9, v2, v16

    mul-int/lit16 v9, v9, 0x100

    mul-int/lit16 v9, v9, 0x100

    mul-int/lit16 v9, v9, 0x100

    const/16 v16, 0x11

    aget v4, v2, v16

    mul-int/lit16 v4, v4, 0x100

    mul-int/lit16 v4, v4, 0x100

    add-int/2addr v9, v4

    aget v4, v2, v12

    mul-int/lit16 v4, v4, 0x100

    add-int/2addr v9, v4

    const/16 v4, 0x13

    aget v4, v2, v4

    add-int/2addr v9, v4

    int-to-long v6, v9

    const-wide v16, 0x2d5ee94438230125L    # 3.7936489036989374E-90

    .line 87
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v16, 0x2d5ee93e38230125L    # 3.793637667675686E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v16, 0x2d5ee93038230125L    # 3.7936114502881E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee92838230125L    # 3.793596468923765E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee91938230125L    # 3.7935683788656367E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee90e38230125L    # 3.793547779489676E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee90638230125L    # 3.793532798125341E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee9fb38230125L    # 3.793991602408101E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 94
    invoke-static {v9, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :sswitch_3
    const/4 v4, 0x2

    .line 95
    aget v6, v2, v4

    const/16 v7, 0xbf

    if-ne v6, v7, :cond_1e

    .line 96
    aget v6, v2, v10

    const/16 v7, 0x11

    if-ne v6, v7, :cond_1e

    const/16 v6, 0x23

    .line 97
    sput v6, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    const/4 v6, 0x4

    .line 98
    aget v7, v2, v6

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/o1;->w0(I)I

    move-result v6

    sput v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    const/4 v6, 0x0

    .line 99
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    .line 100
    sget v7, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-ne v7, v5, :cond_14

    .line 101
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/f1/a;->b:Z

    .line 102
    :cond_14
    sget v7, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-lez v7, :cond_15

    .line 103
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->b3:Z

    .line 104
    :cond_15
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-ne v6, v10, :cond_16

    .line 105
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lcom/e39/ak/e39ibus/app/o1;->M0:J

    .line 106
    :cond_16
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-nez v6, :cond_1e

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    if-nez v6, :cond_1e

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->a3:I

    sget v7, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-le v6, v7, :cond_1e

    const-wide v6, 0x2d5eea3c38230125L    # 3.794113325993323E-90

    .line 107
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5eea3738230125L    # 3.7941039626406135E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    invoke-static {v8}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5eea2a38230125L    # 3.794079617923569E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    const v12, 0x7f1204c3

    invoke-virtual {v9, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x0

    invoke-interface {v8, v9, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5eea1838230125L    # 3.7940459098538153E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->R2:Z

    invoke-static {v8}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v6, 0xc8

    .line 108
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 109
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->R2:Z

    if-nez v6, :cond_17

    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    const v8, 0x7f1204c3

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_17

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    if-nez v6, :cond_17

    .line 110
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o()V

    .line 111
    :cond_17
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->z5:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_13

    if-eqz v6, :cond_18

    .line 112
    :try_start_5
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->y5:I

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/o1;->s(I)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_6

    :catch_2
    move-exception v0

    goto :goto_5

    :catch_3
    move-exception v0

    :goto_5
    move-object v6, v0

    .line 113
    :try_start_6
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    .line 114
    :cond_18
    :goto_6
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->Y4:Z

    if-eqz v6, :cond_19

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->a3:I

    if-eqz v6, :cond_19

    .line 115
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$t;

    invoke-direct {v7, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$t;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-direct {v6, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 116
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 117
    :cond_19
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->U4:Z

    if-eqz v6, :cond_1a

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-nez v6, :cond_1a

    const/4 v6, 0x0

    .line 118
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->T4:Z

    .line 119
    new-instance v6, Lcom/e39/ak/e39ibus/app/o1$m;

    invoke-direct {v6}, Lcom/e39/ak/e39ibus/app/o1$m;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 120
    :cond_1a
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-eqz v6, :cond_1b

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->s2:Ljava/lang/String;

    const-wide v7, 0x2d5eea0f38230125L    # 3.7940290558189384E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1b

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->a1:Z

    if-eqz v6, :cond_1b

    .line 121
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->s1()V

    .line 122
    :cond_1b
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz v6, :cond_1c

    .line 123
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 124
    :cond_1c
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz v6, :cond_1d

    .line 125
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    .line 126
    :cond_1d
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->b3:Z

    .line 127
    :cond_1e
    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->Q4:[I

    invoke-static {v2, v6}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v6
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_13

    if-eqz v6, :cond_1f

    .line 128
    :try_start_7
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->Q0()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_8

    :catch_4
    move-exception v0

    goto :goto_7

    :catch_5
    move-exception v0

    :goto_7
    move-object v6, v0

    .line 129
    :try_start_8
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    .line 130
    :cond_1f
    :goto_8
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-lez v6, :cond_26

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    if-nez v6, :cond_26

    .line 131
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->t5:Z
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_13

    if-eqz v6, :cond_20

    .line 132
    :try_start_9
    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->N5:Landroid/os/CountDownTimer;

    invoke-virtual {v6}, Landroid/os/CountDownTimer;->cancel()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7
    .catch Ljava/lang/Error; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_a

    :catch_6
    move-exception v0

    goto :goto_9

    :catch_7
    move-exception v0

    :goto_9
    move-object v6, v0

    .line 133
    :try_start_a
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    .line 134
    :cond_20
    :goto_a
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o0()Z

    move-result v6

    if-eqz v6, :cond_21

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-ne v6, v10, :cond_21

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/f1/a;->a:Z

    if-eqz v6, :cond_21

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/f1/a;->b:Z

    if-nez v6, :cond_21

    .line 135
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/f1/a;->b:Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_13

    .line 136
    :try_start_b
    new-instance v6, Ljava/util/Timer;

    invoke-direct {v6}, Ljava/util/Timer;-><init>()V

    .line 137
    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$a;

    invoke-direct {v7, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    .line 138
    sget v8, Lcom/e39/ak/e39ibus/app/f1/a;->s:I

    mul-int/lit16 v8, v8, 0x3e8

    int-to-long v8, v8

    invoke-virtual {v6, v7, v8, v9}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_9
    .catch Ljava/lang/Error; {:try_start_b .. :try_end_b} :catch_8

    goto :goto_c

    :catch_8
    move-exception v0

    goto :goto_b

    :catch_9
    move-exception v0

    :goto_b
    move-object v6, v0

    .line 139
    :try_start_c
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    .line 140
    :cond_21
    :goto_c
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->b0()Z

    move-result v6

    if-eqz v6, :cond_26

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->a1:Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_13

    if-nez v6, :cond_26

    .line 141
    :try_start_d
    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->l2:Ljava/lang/String;

    const-wide v7, 0x2d5eea0938230125L    # 3.794017819795687E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_22

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->m2:I

    if-eqz v6, :cond_22

    const-wide v6, 0x2d5eea0838230125L    # 3.7940159471251453E-90

    .line 142
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7, v5}, Lcom/e39/ak/e39ibus/app/o1;->j(Ljava/lang/String;IZ)[I

    move-result-object v6

    invoke-static {v6, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 143
    invoke-static {v7, v5}, Lcom/e39/ak/e39ibus/app/o1;->z1(IZ)I

    move-result v6

    invoke-static {v6, v5}, Lcom/e39/ak/e39ibus/app/o1;->l1(IZ)V

    .line 144
    :cond_22
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-nez v6, :cond_23

    .line 145
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->W2()V

    .line 146
    :cond_23
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-nez v6, :cond_24

    .line 147
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->V2()V

    .line 148
    :cond_24
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->r0()Z

    move-result v6

    if-eqz v6, :cond_25

    .line 149
    new-instance v6, Ljava/util/Timer;

    invoke-direct {v6}, Ljava/util/Timer;-><init>()V

    .line 150
    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$b;

    invoke-direct {v7, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$b;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    .line 151
    sget v8, Lcom/e39/ak/e39ibus/app/f1/a;->s:I

    mul-int/lit16 v8, v8, 0x3e8

    int-to-long v8, v8

    invoke-virtual {v6, v7, v8, v9}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 152
    :cond_25
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->a1:Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_b
    .catch Ljava/lang/Error; {:try_start_d .. :try_end_d} :catch_a

    goto :goto_e

    :catch_a
    move-exception v0

    goto :goto_d

    :catch_b
    move-exception v0

    :goto_d
    move-object v6, v0

    .line 153
    :try_start_e
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    .line 154
    :cond_26
    :goto_e
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sget v7, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    if-lt v6, v7, :cond_28

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    if-nez v6, :cond_27

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-nez v6, :cond_27

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    if-nez v6, :cond_27

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    if-eqz v6, :cond_28

    :cond_27
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v6, :cond_28

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-nez v6, :cond_28

    .line 155
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f()V

    .line 156
    :cond_28
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sget v7, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    if-ge v6, v7, :cond_29

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-eqz v6, :cond_29

    .line 157
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e()V

    .line 158
    :cond_29
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sput v6, Lcom/e39/ak/e39ibus/app/o1;->a3:I

    .line 159
    aget v6, v2, v10

    const/16 v7, 0x13

    if-ne v6, v7, :cond_32

    .line 160
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/e39/ak/e39ibus/app/o1;->L0([ILandroid/content/Context;)V

    .line 161
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->L3:Z
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_13

    if-eqz v6, :cond_2a

    .line 162
    :try_start_f
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$c;

    invoke-direct {v7, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$c;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_c

    .line 163
    :catch_c
    :cond_2a
    :try_start_10
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->R0:Z

    if-eqz v6, :cond_2b

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->n1:Z

    if-eqz v6, :cond_2b

    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    sget v7, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-eq v6, v7, :cond_2b

    .line 164
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$d;

    invoke-direct {v7, v1, v3}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$d;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 165
    :cond_2b
    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    sget v7, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-eq v6, v7, :cond_2c

    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_13

    if-nez v6, :cond_2d

    .line 166
    :cond_2c
    :try_start_11
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$e;

    invoke-direct {v7, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$e;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_e
    .catch Ljava/lang/Error; {:try_start_11 .. :try_end_11} :catch_d

    goto :goto_10

    :catch_d
    move-exception v0

    goto :goto_f

    :catch_e
    move-exception v0

    :goto_f
    move-object v6, v0

    .line 167
    :try_start_12
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    .line 168
    :cond_2d
    :goto_10
    sget-char v6, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    const/16 v7, 0x52

    if-ne v6, v7, :cond_30

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->J3:Z

    if-eqz v6, :cond_30

    .line 169
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-nez v6, :cond_2f

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-nez v6, :cond_2e

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    if-eqz v6, :cond_2f

    .line 170
    :cond_2e
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 171
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 172
    new-instance v6, Lcom/e39/ak/e39ibus/app/j2/e$m;

    invoke-direct {v6}, Lcom/e39/ak/e39ibus/app/j2/e$m;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 173
    :cond_2f
    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    sget v8, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-eq v6, v8, :cond_30

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    if-eqz v6, :cond_30

    sget-wide v8, Lcom/e39/ak/e39ibus/app/o1;->S3:J

    const-wide/16 v12, 0x2710

    add-long/2addr v8, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    cmp-long v6, v8, v12

    if-gez v6, :cond_30

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->P0:Z

    if-nez v6, :cond_30

    .line 174
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sput-wide v8, Lcom/e39/ak/e39ibus/app/o1;->S3:J

    .line 175
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v8, Lcom/e39/ak/e39ibus/app/MainActivity$b0$f;

    invoke-direct {v8, v1, v3}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$f;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v6, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 176
    :cond_30
    sget-char v6, Lcom/e39/ak/e39ibus/app/o1;->I3:C

    if-ne v6, v7, :cond_31

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->J3:Z

    if-eqz v6, :cond_31

    sget-char v6, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    if-eq v6, v7, :cond_31

    .line 177
    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    sget v7, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v6, v7, :cond_31

    if-eqz v3, :cond_31

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->R3:Z

    if-eqz v6, :cond_31

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    if-eqz v6, :cond_31

    .line 178
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$g;

    invoke-direct {v7, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$g;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 179
    :cond_31
    sget-char v6, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    sput-char v6, Lcom/e39/ak/e39ibus/app/o1;->I3:C

    .line 180
    :cond_32
    aget v6, v2, v10

    const/16 v7, 0x15

    if-ne v6, v7, :cond_34

    .line 181
    sget-object v6, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v6, :cond_33

    .line 182
    sget-object v6, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5eea0b38230125L    # 3.794021565136771E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v8}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v6

    .line 183
    sget-object v7, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v7}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v7

    if-nez v7, :cond_34

    if-eqz v6, :cond_34

    .line 184
    array-length v6, v2

    const/16 v7, 0x8

    if-le v6, v7, :cond_34

    .line 185
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$h;

    invoke-direct {v7, v1, v2}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$h;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;[I)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_11

    .line 186
    :cond_33
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->U([I)V

    .line 187
    :cond_34
    :goto_11
    aget v6, v2, v5

    const/4 v7, 0x5

    if-ne v6, v7, :cond_37

    const/4 v4, 0x2

    aget v6, v2, v4

    const/16 v7, 0xbf

    if-ne v6, v7, :cond_37

    aget v6, v2, v10

    const/16 v7, 0x18

    if-ne v6, v7, :cond_37

    .line 188
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->H0([I)[I

    move-result-object v6

    .line 189
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1;->P5:Z

    if-eqz v7, :cond_35

    const/4 v7, 0x0

    .line 190
    aget v8, v6, v7

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/MainActivity;->b0(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/g3/a;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/e39/ak/e39ibus/app/o1;->r(ILcom/e39/ak/e39ibus/app/g3/a;)V

    :cond_35
    const/4 v7, 0x0

    .line 191
    aget v6, v6, v7

    sput v6, Lcom/e39/ak/e39ibus/app/o1;->K4:I

    .line 192
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    if-nez v6, :cond_37

    .line 193
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v6, :cond_36

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v6, :cond_36

    goto :goto_12

    .line 194
    :cond_36
    sget-object v6, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v7, 0x2d5eeaee38230125L    # 3.794446661349777E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_37

    .line 195
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->K4:I

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/o1;->v(I)V

    .line 196
    :cond_37
    :goto_12
    aget v5, v2, v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_39

    const/4 v4, 0x2

    aget v5, v2, v4

    const/16 v6, 0xbf

    if-ne v5, v6, :cond_39

    aget v5, v2, v10

    const/16 v6, 0x19

    if-ne v5, v6, :cond_39

    .line 197
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->E0([I)I

    move-result v5

    sput v5, Lcom/e39/ak/e39ibus/app/o1;->b1:I

    .line 198
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    if-nez v5, :cond_39

    .line 199
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v5, :cond_38

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v5, :cond_38

    goto :goto_13

    .line 200
    :cond_38
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e0()Z

    move-result v5

    if-eqz v5, :cond_39

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v6, 0x2d5eeae438230125L    # 3.794427934644358E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_39

    .line 201
    sget v5, Lcom/e39/ak/e39ibus/app/o1;->b1:I

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->d(I)V

    .line 202
    :cond_39
    :goto_13
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    if-nez v5, :cond_3a

    if-eqz v3, :cond_3a

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-nez v5, :cond_3a

    .line 203
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v5}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    .line 204
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    const v6, 0x7f0904b1

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/j2/a;

    .line 205
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v6

    if-eqz v6, :cond_3b

    .line 206
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->V1([I)V

    goto :goto_14

    .line 207
    :cond_3a
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->a([I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v7}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/e39/ak/e39ibus/app/MainActivity;->q0(Landroid/content/Context;)Z

    move-result v7

    invoke-virtual {v5, v6, v2, v7}, Lcom/e39/ak/e39ibus/app/MainActivity;->C0(Ljava/lang/String;[IZ)V

    .line 208
    :cond_3b
    :goto_14
    sget v5, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    const/4 v4, 0x2

    if-lt v5, v4, :cond_3c

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->S:I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_13

    if-lt v5, v11, :cond_0

    .line 209
    :cond_3c
    :try_start_13
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    if-eqz v5, :cond_3d

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    if-eqz v5, :cond_3d

    .line 210
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/MainActivity;->b0(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/g3/a;

    move-result-object v5

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/MainActivity;->b0(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/g3/a;

    move-result-object v6

    invoke-virtual {v6}, Lcom/e39/ak/e39ibus/app/g3/a;->d()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    const/4 v5, 0x0

    .line 211
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->w:Z
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_f

    goto :goto_15

    :catch_f
    move-exception v0

    move-object v5, v0

    .line 212
    :try_start_14
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 213
    :cond_3d
    :goto_15
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v5, :cond_3e

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v5, :cond_3e

    const/4 v5, 0x0

    .line 214
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 215
    :cond_3e
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    sget v6, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v5, v6, :cond_0

    if-eqz v3, :cond_0

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    if-eqz v5, :cond_0

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->P0:Z

    if-nez v5, :cond_0

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    if-eqz v5, :cond_0

    .line 216
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v6, Lcom/e39/ak/e39ibus/app/MainActivity$b0$i;

    invoke-direct {v6, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$i;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 217
    :sswitch_4
    aget v5, v2, v10

    const/16 v6, 0x39

    if-ne v5, v6, :cond_0

    .line 218
    new-instance v5, Landroid/content/Intent;

    const-wide v6, 0x2d5eebf938230125L    # 3.794946664384458E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 219
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v7, 0x5

    aget v7, v2, v7

    invoke-virtual {v6, v7}, Lcom/e39/ak/e39ibus/app/x0;->d(I)V

    const-wide v6, 0x2d5eebd138230125L    # 3.794871757562783E-90

    .line 220
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    sget-boolean v7, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-wide v6, 0x2d5eebc738230125L    # 3.7948530308573642E-90

    .line 221
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget-boolean v7, v7, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 222
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v7, 0x7

    aget v7, v2, v7

    invoke-virtual {v6, v7}, Lcom/e39/ak/e39ibus/app/x0;->b(I)V

    const-wide v6, 0x2d5eebba38230125L    # 3.79482868614032E-90

    .line 223
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/x0;->g:[Z

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Z)Landroid/content/Intent;

    .line 224
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    const/16 v7, 0x9

    aget v7, v2, v7

    aget v8, v2, v15

    invoke-virtual {v6, v7, v8}, Lcom/e39/ak/e39ibus/app/x0;->c(II)Ljava/lang/String;

    const-wide v6, 0x2d5eebad38230125L    # 3.7948043414232754E-90

    .line 225
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/x0;->e:I

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v6, 0x2d5eeba038230125L    # 3.794779996706231E-90

    .line 226
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/x0;->f:I

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 227
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v6}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v6

    invoke-virtual {v6, v5}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_0

    .line 228
    :sswitch_5
    aget v6, v2, v10

    const/4 v4, 0x2

    if-ne v6, v4, :cond_3f

    .line 229
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/f1/a;->u:Z

    const/4 v6, 0x4

    .line 230
    aget v7, v2, v6

    if-ne v7, v5, :cond_3f

    .line 231
    invoke-static {}, Lcom/e39/ak/e39ibus/app/f1/a;->a()V

    :cond_3f
    const/4 v4, 0x2

    .line 232
    aget v6, v2, v4

    if-ne v6, v14, :cond_43

    aget v6, v2, v10

    if-ne v6, v13, :cond_43

    .line 233
    aget v6, v2, v5

    if-ne v6, v10, :cond_40

    .line 234
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/b1/f;->g:Z

    .line 235
    :cond_40
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->q0()Z

    move-result v6

    if-eqz v6, :cond_41

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->I1:Z

    if-eqz v6, :cond_41

    array-length v6, v2

    if-le v6, v12, :cond_41

    .line 236
    new-instance v6, Landroid/content/Intent;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->e0:Ljava/lang/String;

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 237
    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->f0:Ljava/lang/String;

    invoke-virtual {v6, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 238
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v7

    invoke-virtual {v7, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const/4 v6, 0x0

    .line 239
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->I1:Z

    .line 240
    :cond_41
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o0()Z

    move-result v6

    if-eqz v6, :cond_42

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->u:Z

    if-eqz v6, :cond_42

    array-length v6, v2

    if-ge v6, v12, :cond_42

    .line 241
    new-instance v6, Landroid/content/Intent;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->e0:Ljava/lang/String;

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 242
    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->g0:Ljava/lang/String;

    invoke-virtual {v6, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 243
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v7

    invoke-virtual {v7, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const/4 v6, 0x0

    .line 244
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->u:Z

    .line 245
    :cond_42
    aget v5, v2, v5

    const/4 v6, 0x7

    if-ne v5, v6, :cond_43

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/f1/a;->i:Z

    if-eqz v5, :cond_43

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->m0()Z

    move-result v5

    if-eqz v5, :cond_43

    .line 246
    sget-object v5, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5eeab738230125L    # 3.7943436644699737E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v7}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    .line 247
    sget-object v6, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    if-nez v6, :cond_43

    if-eqz v5, :cond_43

    .line 248
    sget-object v5, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    const v6, 0x7f0904b1

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/f1/b/a;

    .line 249
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v6

    if-eqz v6, :cond_43

    const/4 v6, 0x4

    .line 250
    aget v7, v2, v6

    invoke-virtual {v5, v7}, Lcom/e39/ak/e39ibus/app/f1/b/a;->b2(I)V

    .line 251
    :cond_43
    aget v5, v2, v10

    const/16 v6, 0x35

    if-ne v5, v6, :cond_0

    if-nez v3, :cond_0

    .line 252
    sget-object v5, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5eea9a38230125L    # 3.7942893570242593E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v7}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    .line 253
    sget-object v6, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    if-nez v6, :cond_0

    if-eqz v5, :cond_0

    .line 254
    sget-object v5, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    const v6, 0x7f0904b1

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/f1/b/a;

    .line 255
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 256
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/f1/b/a;->W1([I)V

    goto/16 :goto_0

    .line 257
    :sswitch_6
    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->d0:Ljava/lang/String;

    const-wide v6, 0x2d5eeb6738230125L    # 3.794673254485344E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    aget v5, v2, v10

    const/16 v6, 0x23

    if-ne v5, v6, :cond_0

    .line 258
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    if-nez v5, :cond_0

    if-eqz v3, :cond_0

    .line 259
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    const v6, 0x7f0904b1

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/j2/a;

    .line 260
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 261
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Z1([I)V

    goto/16 :goto_0

    :sswitch_7
    const/4 v4, 0x2

    .line 262
    aget v6, v2, v4

    if-ne v6, v14, :cond_46

    aget v6, v2, v10

    if-ne v6, v13, :cond_46

    .line 263
    aget v6, v2, v5

    if-ne v6, v10, :cond_44

    .line 264
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/m2;->a:Z

    .line 265
    :cond_44
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->J1:Z

    if-eqz v6, :cond_45

    array-length v6, v2

    if-le v6, v12, :cond_45

    .line 266
    new-instance v6, Landroid/content/Intent;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->n0:Ljava/lang/String;

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 267
    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->p0:Ljava/lang/String;

    invoke-virtual {v6, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 268
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v7

    invoke-virtual {v7, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const/4 v6, 0x0

    .line 269
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->J1:Z

    .line 270
    :cond_45
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->G1:Z

    if-eqz v6, :cond_46

    array-length v6, v2

    if-ge v6, v12, :cond_46

    .line 271
    new-instance v6, Landroid/content/Intent;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->n0:Ljava/lang/String;

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 272
    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->o0:Ljava/lang/String;

    invoke-virtual {v6, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 273
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v7

    invoke-virtual {v7, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const/4 v6, 0x0

    .line 274
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->G1:Z

    .line 275
    :cond_46
    aget v6, v2, v10

    const/4 v7, 0x7

    if-eq v6, v7, :cond_47

    aget v6, v2, v10

    const/16 v7, 0x5a

    if-ne v6, v7, :cond_4a

    .line 276
    :cond_47
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-nez v6, :cond_49

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-nez v6, :cond_48

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    if-eqz v6, :cond_49

    .line 277
    :cond_48
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 278
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 279
    new-instance v6, Lcom/e39/ak/e39ibus/app/j2/e$m;

    invoke-direct {v6}, Lcom/e39/ak/e39ibus/app/j2/e$m;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 280
    :cond_49
    sget-wide v6, Lcom/e39/ak/e39ibus/app/o1;->S3:J

    const-wide/16 v8, 0x2710

    add-long/2addr v6, v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    cmp-long v11, v6, v8

    if-gez v11, :cond_4a

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    if-eqz v6, :cond_4a

    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    sget v7, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-eq v6, v7, :cond_4a

    .line 281
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$j;

    invoke-direct {v7, v1, v3}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$j;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 282
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->x1:Z

    .line 283
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lcom/e39/ak/e39ibus/app/o1;->S3:J

    .line 284
    :cond_4a
    sget-object v6, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    sget v7, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v6, v7, :cond_4b

    if-eqz v3, :cond_4b

    .line 285
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;

    invoke-direct {v7, v1, v2}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$l;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;[I)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_13

    .line 286
    :cond_4b
    :try_start_15
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    if-eqz v6, :cond_4c

    const/4 v4, 0x2

    .line 287
    aget v6, v2, v4

    if-ne v6, v14, :cond_4c

    aget v6, v2, v10

    if-ne v6, v13, :cond_4c

    array-length v6, v2

    const/16 v7, 0xd

    if-le v6, v7, :cond_4c

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f0()Z

    move-result v6

    if-eqz v6, :cond_4c

    .line 288
    new-instance v6, Landroid/content/Intent;

    const-wide v7, 0x2d5eeadc38230125L    # 3.794412953280023E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v7, 0x2d5eeab838230125L    # 3.7943455371405156E-90

    .line 289
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 290
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v7

    invoke-virtual {v7, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 291
    :cond_4c
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v6, :cond_0

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v6, :cond_0

    .line 292
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/j2/e;->c2([I)[Ljava/lang/String;

    move-result-object v6

    .line 293
    aget-object v5, v6, v5

    const/4 v7, 0x0

    aget-object v8, v6, v7

    const/4 v4, 0x2

    aget-object v7, v6, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget-object v6, v6, v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v5, v8, v7, v6}, Lcom/e39/ak/e39ibus/app/o1;->p(Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_10

    goto/16 :goto_0

    :catch_10
    move-exception v0

    move-object v5, v0

    .line 294
    :try_start_16
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_0

    .line 295
    :sswitch_8
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->t0()Z

    move-result v5

    if-eqz v5, :cond_4d

    const/4 v4, 0x2

    aget v5, v2, v4

    const/16 v6, 0x6a

    if-ne v5, v6, :cond_4d

    aget v5, v2, v10

    const/16 v6, 0x32

    if-ne v5, v6, :cond_4d

    const/4 v5, 0x4

    .line 296
    aget v6, v2, v5

    .line 297
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;

    invoke-direct {v7, v1, v6}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;I)V

    invoke-virtual {v5, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 298
    :cond_4d
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->A5:Z

    if-eqz v5, :cond_0

    .line 299
    new-instance v5, Lcom/e39/ak/e39ibus/app/y1;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/e39/ak/e39ibus/app/y1;-><init>(Landroid/content/Context;)V

    .line 300
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/y1;->b([I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {v5, v6, v7}, Lcom/e39/ak/e39ibus/app/y1;->c(Ljava/lang/String;Lcom/e39/ak/e39ibus/app/x0;)V

    goto/16 :goto_0

    :sswitch_9
    const/4 v4, 0x2

    .line 301
    aget v5, v2, v4

    const/16 v6, 0xbf

    if-ne v5, v6, :cond_0

    aget v5, v2, v10

    const/16 v6, 0x74

    if-ne v5, v6, :cond_0

    .line 302
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->h([I)V

    goto/16 :goto_0

    .line 303
    :sswitch_a
    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v5, :cond_4e

    .line 304
    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5ee97938230125L    # 3.793748155237657E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v7}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    .line 305
    sget-object v6, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    const/4 v4, 0x2

    if-ne v6, v4, :cond_0

    if-eqz v5, :cond_0

    .line 306
    array-length v5, v2

    const/16 v6, 0x8

    if-le v5, v6, :cond_0

    .line 307
    sget-object v5, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    const v6, 0x7f0904b1

    invoke-static {v6, v4}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/r1/a;

    .line 308
    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 309
    invoke-virtual {v5, v2}, Lcom/e39/ak/e39ibus/app/r1/a;->X1([I)V

    goto/16 :goto_0

    .line 310
    :cond_4e
    array-length v5, v2

    const/16 v6, 0x8

    if-le v5, v6, :cond_0

    .line 311
    sget-object v5, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-static {v2, v5}, Lcom/e39/ak/e39ibus/app/r1/a;->Y1([ILandroid/content/SharedPreferences;)V

    goto/16 :goto_0

    .line 312
    :sswitch_b
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/x0;->n()V

    .line 313
    aget v5, v2, v10

    const/16 v6, 0x39

    if-ne v5, v6, :cond_0

    .line 314
    new-instance v5, Landroid/content/Intent;

    const-wide v6, 0x2d5eeb5c38230125L    # 3.7946526551093834E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 315
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v7, 0x5

    aget v7, v2, v7

    invoke-virtual {v6, v7}, Lcom/e39/ak/e39ibus/app/x0;->d(I)V

    const-wide v6, 0x2d5eeb3438230125L    # 3.7945777482877083E-90

    .line 316
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    sget-boolean v7, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-wide v6, 0x2d5eeb2a38230125L    # 3.7945590215822896E-90

    .line 317
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget-boolean v7, v7, Lcom/e39/ak/e39ibus/app/x0;->c:Z

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 318
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v7, 0x7

    aget v7, v2, v7

    invoke-virtual {v6, v7}, Lcom/e39/ak/e39ibus/app/x0;->b(I)V

    const-wide v6, 0x2d5eeb1938230125L    # 3.7945271861830777E-90

    .line 319
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/x0;->g:[Z

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Z)Landroid/content/Intent;

    .line 320
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    const/16 v7, 0x9

    aget v7, v2, v7

    aget v8, v2, v15

    invoke-virtual {v6, v7, v8}, Lcom/e39/ak/e39ibus/app/x0;->c(II)Ljava/lang/String;

    const-wide v6, 0x2d5eeb1038230125L    # 3.7945103321482008E-90

    .line 321
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/x0;->e:I

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v6, 0x2d5eeb0738230125L    # 3.794493478113324E-90

    .line 322
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/x0;->f:I

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 323
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v6}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v6

    invoke-virtual {v6, v5}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_0

    .line 324
    :sswitch_c
    aget v5, v2, v10

    const/16 v6, 0x7c

    if-ne v5, v6, :cond_0

    .line 325
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->k1([I)V

    .line 326
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_13

    if-nez v5, :cond_4f

    if-eqz v3, :cond_4f

    const-wide/16 v5, 0x14

    .line 327
    :try_start_17
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_17 .. :try_end_17} :catch_11
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_13

    goto :goto_16

    :catch_11
    move-exception v0

    move-object v5, v0

    .line 328
    :try_start_18
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 329
    :goto_16
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v6, Lcom/e39/ak/e39ibus/app/MainActivity$b0$o;

    invoke-direct {v6, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$o;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 330
    :cond_4f
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    sget v6, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v5, v6, :cond_0

    if-eqz v3, :cond_0

    .line 331
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v6, Lcom/e39/ak/e39ibus/app/MainActivity$b0$p;

    invoke-direct {v6, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$p;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    :sswitch_d
    const/4 v4, 0x2

    .line 332
    aget v6, v2, v4

    if-ne v6, v14, :cond_52

    aget v6, v2, v10

    if-ne v6, v13, :cond_52

    .line 333
    aget v6, v2, v5

    if-ne v6, v10, :cond_50

    .line 334
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/b1/b;->a:Z

    .line 335
    :cond_50
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    if-eqz v6, :cond_51

    array-length v6, v2

    if-le v6, v12, :cond_51

    .line 336
    new-instance v6, Landroid/content/Intent;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->k0:Ljava/lang/String;

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 337
    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->m0:Ljava/lang/String;

    invoke-virtual {v6, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 338
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v7

    invoke-virtual {v7, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 339
    :cond_51
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->K1:Z

    if-eqz v6, :cond_52

    array-length v6, v2

    if-ge v6, v12, :cond_52

    .line 340
    new-instance v6, Landroid/content/Intent;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->k0:Ljava/lang/String;

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 341
    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->l0:Ljava/lang/String;

    invoke-virtual {v6, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 342
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v7}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v7

    invoke-virtual {v7, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    const/4 v6, 0x0

    .line 343
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->K1:Z

    :cond_52
    const/4 v4, 0x2

    .line 344
    aget v6, v2, v4

    const/16 v7, 0xbf

    if-ne v6, v7, :cond_0

    .line 345
    aget v6, v2, v10

    const/16 v7, 0x72

    if-ne v6, v7, :cond_53

    const/4 v6, 0x4

    .line 346
    aget v7, v2, v6

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/o1;->q(I)V

    .line 347
    :cond_53
    aget v6, v2, v10

    const/16 v7, 0x76

    if-ne v6, v7, :cond_54

    const/4 v6, 0x4

    .line 348
    aget v7, v2, v6

    const/4 v4, 0x2

    if-ne v7, v4, :cond_54

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-eqz v6, :cond_54

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->s2:Ljava/lang/String;

    const-wide v7, 0x2d5eeb6538230125L    # 3.7946695091442603E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_54

    .line 349
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->s1()V

    .line 350
    :cond_54
    aget v6, v2, v10

    const/16 v7, 0x7a

    if-ne v6, v7, :cond_0

    .line 351
    sput v10, Lcom/e39/ak/e39ibus/app/o1;->w1:I

    .line 352
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->K0([I)V

    .line 353
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->g5:Z

    if-nez v6, :cond_56

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->R4:Z

    if-nez v6, :cond_56

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    if-nez v6, :cond_56

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    if-nez v6, :cond_56

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->a1:Z

    if-nez v6, :cond_56

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-eqz v6, :cond_56

    .line 354
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->U4:Z

    if-eqz v6, :cond_55

    .line 355
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->T4:Z

    .line 356
    new-instance v5, Lcom/e39/ak/e39ibus/app/o1$o;

    invoke-direct {v5}, Lcom/e39/ak/e39ibus/app/o1$o;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 357
    :cond_55
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/e39/ak/e39ibus/app/MainActivity$b0$k;

    invoke-direct {v6, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$k;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-direct {v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 358
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 359
    :cond_56
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_13

    if-nez v5, :cond_57

    if-eqz v3, :cond_57

    const-wide/16 v5, 0x14

    .line 360
    :try_start_19
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_19} :catch_12
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_13

    goto :goto_17

    :catch_12
    move-exception v0

    move-object v5, v0

    .line 361
    :try_start_1a
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 362
    :goto_17
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v6, Lcom/e39/ak/e39ibus/app/MainActivity$b0$m;

    invoke-direct {v6, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$m;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 363
    :cond_57
    sget-object v5, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v5}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v5

    sget v6, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne v5, v6, :cond_0

    if-eqz v3, :cond_0

    .line 364
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v6, Lcom/e39/ak/e39ibus/app/MainActivity$b0$n;

    invoke-direct {v6, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0$n;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 365
    :goto_18
    aget v6, v2, v5

    const/16 v7, 0x80

    if-eq v6, v7, :cond_58

    aget v6, v2, v5

    const/16 v5, 0x5b

    if-ne v6, v5, :cond_5a

    :cond_58
    const/4 v4, 0x2

    aget v5, v2, v4

    const/16 v6, 0xc0

    if-eq v5, v6, :cond_59

    aget v4, v2, v4

    const/16 v5, 0xe7

    if-ne v4, v5, :cond_5a

    .line 366
    :cond_59
    new-instance v4, Landroid/content/Intent;

    const-wide v5, 0x2d5ee9f038230125L    # 3.7939710030321402E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v5, 0x2d5ee9eb38230125L    # 3.793961639679431E-90

    .line 367
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 368
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v5}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v5

    invoke-virtual {v5, v4}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 369
    aget v4, v2, v10

    const/16 v5, 0x21

    if-ne v4, v5, :cond_5a

    const/4 v4, 0x0

    .line 370
    aget v4, v2, v4

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/b2;->b(I)V

    .line 371
    :cond_5a
    sget-object v4, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v4}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v4

    sget v5, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    if-ne v4, v5, :cond_5c

    if-eqz v3, :cond_5c

    .line 372
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->a([I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ee9df38230125L    # 3.7939391676329283E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5b

    aget v3, v2, v10

    const/16 v4, 0x2a

    if-ne v3, v4, :cond_5c

    const/4 v3, 0x4

    aget v3, v2, v3

    if-nez v3, :cond_5c

    .line 373
    :cond_5b
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    sget v4, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    const v5, 0x7f0904b1

    invoke-static {v5, v4}, Lcom/e39/ak/e39ibus/app/MainActivity;->a0(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/j2/b;

    .line 374
    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v4

    if-eqz v4, :cond_5c

    .line 375
    invoke-virtual {v3, v2}, Lcom/e39/ak/e39ibus/app/j2/b;->U1([I)V

    .line 376
    :cond_5c
    aget v3, v2, v10
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_13

    const/16 v4, 0x2a

    if-ne v3, v4, :cond_5d

    .line 377
    :try_start_1b
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v3}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v3

    const v4, 0x7f090178

    invoke-virtual {v3, v4}, Landroidx/fragment/app/n;->g0(I)Landroidx/fragment/app/Fragment;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/a2;

    if-eqz v3, :cond_5d

    .line 378
    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v4

    if-eqz v4, :cond_5d

    .line 379
    invoke-virtual {v3, v2}, Lcom/e39/ak/e39ibus/app/a2;->T1([I)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_14

    goto :goto_19

    :catch_13
    move-exception v0

    move-object v2, v0

    .line 380
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :catch_14
    :cond_5d
    :goto_19
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_d
        0x8 -> :sswitch_c
        0x18 -> :sswitch_b
        0x30 -> :sswitch_a
        0x44 -> :sswitch_9
        0x50 -> :sswitch_8
        0x60 -> :sswitch_7
        0x68 -> :sswitch_6
        0x6a -> :sswitch_5
        0x76 -> :sswitch_4
        0x80 -> :sswitch_3
        0xaa -> :sswitch_2
        0xc8 -> :sswitch_1
        0xd0 -> :sswitch_0
    .end sparse-switch
.end method

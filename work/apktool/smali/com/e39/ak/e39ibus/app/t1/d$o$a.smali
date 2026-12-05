.class Lcom/e39/ak/e39ibus/app/t1/d$o$a;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d$o;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d$o;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d$o;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1
    sput v1, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    .line 2
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->C0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 3
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iput v1, v2, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    const/4 v3, 0x1

    .line 4
    iput-boolean v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->D0:Z

    .line 5
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 6
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v4, Lcom/e39/ak/e39ibus/app/t1/d$o$a$a;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/t1/d$o$a$a;-><init>(Lcom/e39/ak/e39ibus/app/t1/d$o$a;)V

    invoke-virtual {v2, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    const-wide v4, 0x2d5edf0338230125L    # 3.7887331435265106E-90

    .line 7
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5edff338230125L    # 3.789182584456561E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    :goto_0
    const-wide/16 v4, 0x64

    const/4 v6, 0x3

    const/16 v7, 0x50

    const v8, 0xffff

    if-ge v2, v7, :cond_5

    .line 8
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iput v2, v9, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    .line 9
    sput v1, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    const-wide v9, 0x2d5edff238230125L    # 3.789180711786019E-90

    .line 10
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v11, 0x2d5edfeb38230125L    # 3.789167603092226E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v9, 0x10

    .line 11
    invoke-static {v9, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->B(II)V

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const/4 v12, 0x0

    .line 13
    :cond_1
    :goto_1
    sget v13, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    if-nez v13, :cond_2

    if-ge v12, v6, :cond_2

    add-long v13, v10, v4

    .line 14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    cmp-long v17, v13, v15

    if-gez v17, :cond_1

    const-wide v10, 0x2d5edfe638230125L    # 3.7891582397395166E-90

    .line 15
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v13, 0x2d5edfdf38230125L    # 3.7891451310457235E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    invoke-static {v9, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->B(II)V

    .line 17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_2
    const-wide v12, 0x2d5edfcc38230125L    # 3.789109550305428E-90

    .line 18
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v13, 0x2d5edfc538230125L    # 3.7890964416116347E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v13, v13, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v13, 0x2d5edfc138230125L    # 3.789088950929467E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sub-long/2addr v13, v10

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    sget v9, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    if-nez v9, :cond_3

    .line 20
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v9, v2, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v10, 0x7f1203b7

    invoke-virtual {v2, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    if-ne v9, v8, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 21
    :cond_5
    :goto_2
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iput v1, v2, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    .line 22
    sget v9, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    if-ne v9, v8, :cond_b

    .line 23
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 24
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v9, Lcom/e39/ak/e39ibus/app/t1/d$o$a$b;

    invoke-direct {v9, v0}, Lcom/e39/ak/e39ibus/app/t1/d$o$a$b;-><init>(Lcom/e39/ak/e39ibus/app/t1/d$o$a;)V

    invoke-virtual {v2, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 25
    :cond_6
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iput-boolean v1, v2, Lcom/e39/ak/e39ibus/app/t1/d;->D0:Z

    .line 26
    sput v1, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v7, :cond_b

    .line 27
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iput v2, v9, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    .line 28
    sput v1, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    const/16 v9, 0x20

    .line 29
    invoke-static {v9, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->B(II)V

    .line 30
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const/4 v12, 0x0

    .line 31
    :cond_7
    :goto_4
    sget v13, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    if-nez v13, :cond_8

    if-ge v12, v6, :cond_8

    add-long v13, v10, v4

    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    cmp-long v17, v13, v15

    if-gez v17, :cond_7

    const-wide v10, 0x2d5edfbe38230125L    # 3.7890833329178416E-90

    .line 33
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v13, 0x2d5edfb738230125L    # 3.7890702242240484E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    invoke-static {v9, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->B(II)V

    .line 35
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_8
    if-nez v13, :cond_9

    .line 36
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v5, 0x7f1203b8

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_5

    :cond_9
    if-ne v13, v8, :cond_a

    .line 37
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v5, 0x7f1203b9

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_5

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 38
    :cond_b
    :goto_5
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iput-boolean v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->D0:Z

    .line 39
    iput v1, v2, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    .line 40
    sput v1, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    return-void
.end method

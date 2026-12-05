.class Lcom/e39/ak/e39ibus/app/j2/a$d1$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$d1;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/a$d1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$d1;Landroid/content/Intent;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 1
    :try_start_0
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_53

    .line 2
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e0c9a38230125L    # 3.6878617447883125E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4d

    .line 3
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e137638230125L    # 3.6911501542598483E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->e3:Landroid/widget/TextView;

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e134d38230125L    # 3.6910733747676313E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e132838230125L    # 3.691004085957582E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 6
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->G1:Z

    if-eqz v2, :cond_1

    .line 7
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->j4:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v7, 0x2d5e130338230125L    # 3.6909347971475324E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e13da38230125L    # 3.691337421314036E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_0

    .line 8
    :cond_1
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->j4:Landroid/widget/TextView;

    const-wide v5, 0x2d5e13d438230125L    # 3.6913261852907847E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 9
    :cond_2
    :goto_0
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e13d738230125L    # 3.6913318033024103E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    const-wide v4, 0x4031e66666666666L    # 17.9

    const v8, 0x16f901

    const v9, 0xbdb4

    const/16 v10, 0x31

    const v12, 0x7f1201dc

    const-wide v13, 0x40374ccccccccccdL    # 23.3

    const/4 v15, 0x2

    const/4 v11, 0x1

    if-eqz v2, :cond_b

    .line 10
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v16, 0x2d5e13ad38230125L    # 3.6912531511396515E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7

    if-eqz v2, :cond_a

    .line 11
    :try_start_1
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e13a738230125L    # 3.6912419151164003E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e127d38230125L    # 3.690683859294921E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    const-wide v16, 0x2d5e127f38230125L    # 3.6906876046360047E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    .line 12
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v6, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-virtual {v6, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    const-wide v16, 0x2d5e127938230125L    # 3.6906763686127534E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v6, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    if-eq v7, v10, :cond_5

    if-eq v7, v9, :cond_4

    if-eq v7, v8, :cond_3

    goto :goto_1

    :cond_3
    const-wide v16, 0x2d5e127138230125L    # 3.6906613872484184E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v6, 0x2

    goto :goto_2

    :cond_4
    const-wide v16, 0x2d5e127538230125L    # 3.690668877930586E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v6, 0x1

    goto :goto_2

    :cond_5
    const-wide v16, 0x2d5e127b38230125L    # 3.690680113953837E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_7

    if-eqz v6, :cond_6

    const/4 v6, 0x0

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v6, -0x1

    :goto_2
    if-eqz v6, :cond_9

    if-eq v6, v11, :cond_8

    if-eq v6, v15, :cond_7

    goto :goto_3

    :cond_7
    float-to-double v6, v2

    .line 13
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v4

    double-to-float v2, v6

    :goto_3
    float-to-double v6, v2

    .line 14
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    :goto_4
    mul-double v6, v6, v13

    :goto_5
    double-to-float v2, v6

    goto :goto_6

    :cond_8
    float-to-double v6, v2

    .line 15
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v16, 0x403a800000000000L    # 26.5

    mul-double v6, v6, v16

    goto :goto_5

    :cond_9
    float-to-double v6, v2

    .line 16
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_4

    .line 17
    :goto_6
    :try_start_2
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v6, Lcom/e39/ak/e39ibus/app/j2/a;->W2:Landroid/widget/TextView;

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v7, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_7

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v2, v0

    const-wide v6, 0x2d5e126c38230125L    # 3.690652023895709E-90

    .line 18
    :try_start_3
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    .line 19
    :cond_a
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v2, Lcom/e39/ak/e39ibus/app/j2/a;->W2:Landroid/widget/TextView;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v16, 0x2d5e125d38230125L    # 3.690623933837581E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 20
    :goto_7
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v6, v2, Lcom/e39/ak/e39ibus/app/j2/a;->D4:Z

    if-eqz v6, :cond_b

    .line 21
    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const v12, 0x7f1201ae

    invoke-virtual {v7, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v16, 0x2d5e123b38230125L    # 3.690560263039157E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    :cond_b
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e123238230125L    # 3.69054340900428E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 23
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v6, 0x2d5e120838230125L    # 3.6904647568415213E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_7

    if-eqz v2, :cond_13

    .line 24
    :try_start_4
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e120238230125L    # 3.69045352081827E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e12d838230125L    # 3.6908542723142317E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    const-wide v16, 0x2d5e12da38230125L    # 3.6908580176553155E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    .line 25
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v7, v6, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v12, 0x7f1201dc

    invoke-virtual {v6, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    const-wide v16, 0x2d5e12d438230125L    # 3.6908467816320642E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v6, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    if-eq v7, v10, :cond_e

    if-eq v7, v9, :cond_d

    if-eq v7, v8, :cond_c

    goto :goto_8

    :cond_c
    const-wide v16, 0x2d5e12cc38230125L    # 3.690831800267729E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    const/4 v6, 0x2

    goto :goto_9

    :cond_d
    const-wide v16, 0x2d5e12d038230125L    # 3.6908392909498967E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    const/4 v6, 0x1

    goto :goto_9

    :cond_e
    const-wide v16, 0x2d5e12d638230125L    # 3.690850526973148E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_7

    if-eqz v6, :cond_f

    const/4 v6, 0x0

    goto :goto_9

    :cond_f
    :goto_8
    const/4 v6, -0x1

    :goto_9
    if-eqz v6, :cond_12

    if-eq v6, v11, :cond_11

    if-eq v6, v15, :cond_10

    goto :goto_a

    :cond_10
    float-to-double v6, v2

    .line 26
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v4

    double-to-float v2, v6

    :goto_a
    float-to-double v4, v2

    .line 27
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    :goto_b
    mul-double v4, v4, v13

    :goto_c
    double-to-float v2, v4

    goto :goto_d

    :cond_11
    float-to-double v4, v2

    .line 28
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v6, 0x403a800000000000L    # 26.5

    mul-double v4, v4, v6

    goto :goto_c

    :cond_12
    float-to-double v4, v2

    .line 29
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_b

    .line 30
    :goto_d
    :try_start_5
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->Y2:Landroid/widget/TextView;

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_7

    goto :goto_e

    :catch_1
    move-exception v0

    move-object v2, v0

    const-wide v4, 0x2d5e12cb38230125L    # 3.6908299275971873E-90

    .line 31
    :try_start_6
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e

    .line 32
    :cond_13
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->Y2:Landroid/widget/TextView;

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e12b838230125L    # 3.6907943468568917E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 33
    :goto_e
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->D4:Z

    if-eqz v4, :cond_14

    .line 34
    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const v6, 0x7f1201b2

    invoke-virtual {v5, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e129638230125L    # 3.690730676058468E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    :cond_14
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e128938230125L    # 3.6907063313414235E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 36
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->b3:Landroid/widget/TextView;

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e116538230125L    # 3.6901595115431954E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 37
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->D4:Z

    if-eqz v4, :cond_15

    .line 38
    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const v6, 0x7f12016d

    invoke-virtual {v5, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e114138230125L    # 3.690092095403688E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 39
    :cond_15
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e113838230125L    # 3.690075241368811E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 40
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->S2:Landroid/widget/TextView;

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e111638230125L    # 3.690011570570387E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 41
    :cond_16
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e11ec38230125L    # 3.690412322066349E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 42
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e11c438230125L    # 3.6903374152446737E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 43
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    if-eqz v4, :cond_17

    .line 44
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto/16 :goto_13

    .line 45
    :cond_17
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7

    if-eqz v4, :cond_20

    .line 46
    :try_start_7
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e119c38230125L    # 3.6902625084229986E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 47
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v5, 0x2d5e107438230125L    # 3.689708197942603E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 48
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v5, 0x2d5e106838230125L    # 3.6896857258961006E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e105438230125L    # 3.689648272485263E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e105038230125L    # 3.6896407818030955E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e105238230125L    # 3.6896445271441793E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    goto :goto_f

    .line 49
    :cond_18
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v5, 0x2d5e104c38230125L    # 3.689633291120928E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e103838230125L    # 3.6895958377100905E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e103438230125L    # 3.689588347027923E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e103638230125L    # 3.6895920923690067E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    :goto_f
    const-wide v5, 0x2d5e103038230125L    # 3.6895808563457555E-90

    .line 50
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e102438230125L    # 3.689558384299253E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v7, 0x7f1201dc

    invoke-virtual {v5, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    const-wide v12, 0x2d5e101a38230125L    # 3.689539657593834E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    if-eq v6, v10, :cond_1b

    if-eq v6, v9, :cond_1a

    if-eq v6, v8, :cond_19

    goto :goto_10

    :cond_19
    const-wide v6, 0x2d5e101238230125L    # 3.689524676229499E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    const/4 v5, 0x2

    goto :goto_11

    :cond_1a
    const-wide v6, 0x2d5e101638230125L    # 3.6895321669116667E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    const/4 v5, 0x1

    goto :goto_11

    :cond_1b
    const-wide v6, 0x2d5e101438230125L    # 3.689528421570583E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    if-eqz v5, :cond_1c

    const/4 v5, 0x0

    goto :goto_11

    :cond_1c
    :goto_10
    const/4 v5, -0x1

    :goto_11
    const-wide v6, 0x3f97dbf487fcb924L    # 0.0233

    if-eqz v5, :cond_1f

    if-eq v5, v11, :cond_1e

    if-eq v5, v15, :cond_1d

    float-to-double v4, v4

    int-to-double v8, v2

    .line 52
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_12

    :cond_1d
    float-to-double v4, v4

    const-wide v6, 0x3f925460aa64c2f8L    # 0.0179

    int-to-double v8, v2

    .line 53
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_12

    :cond_1e
    float-to-double v4, v4

    const-wide v6, 0x3f9b22d0e5604189L    # 0.0265

    int-to-double v8, v2

    .line 54
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_12

    :cond_1f
    float-to-double v4, v4

    int-to-double v8, v2

    .line 55
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    :goto_12
    mul-double v4, v4, v8

    double-to-float v2, v4

    const-wide v4, 0x2d5e100938230125L    # 3.6895078221946223E-90

    .line 56
    :try_start_8
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_13

    :catch_2
    move-exception v0

    move-object v2, v0

    const-wide v4, 0x2d5e100338230125L    # 3.689496586171371E-90

    .line 58
    :try_start_9
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    .line 59
    :cond_20
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 60
    :cond_21
    :goto_13
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e10f038230125L    # 3.689940409089796E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 61
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e10ce38230125L    # 3.689876738291372E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 62
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v6, 0x7f1203da

    invoke-virtual {v4, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    .line 63
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->j3:Landroid/widget/TextView;

    invoke-virtual {v4, v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 64
    :cond_22
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e10a438230125L    # 3.689798086128613E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 65
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e108038230125L    # 3.6897306699891056E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 66
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v6, 0x7f12037f

    invoke-virtual {v4, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_23

    .line 67
    sput-object v2, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    .line 68
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->D3:Landroid/widget/ProgressBar;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    mul-int/lit8 v6, v6, 0x64

    sget v7, Lcom/e39/ak/e39ibus/app/j2/a;->E0:I

    div-int/2addr v6, v7

    invoke-virtual {v4, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 69
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 70
    :cond_23
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    new-instance v5, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;

    invoke-direct {v5, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 71
    :cond_24
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e175c38230125L    # 3.6930190794606414E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 72
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e0()Z

    move-result v2

    if-eqz v2, :cond_37

    .line 73
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->h3:Landroid/widget/TextView;

    if-eqz v2, :cond_37

    .line 74
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e173438230125L    # 3.6929441726389663E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 75
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, -0x80

    if-ne v2, v5, :cond_25

    const-wide v4, 0x2d5e170c38230125L    # 3.6928692658172913E-90

    .line 76
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    .line 77
    :cond_25
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->h4:Z

    if-eqz v6, :cond_27

    .line 78
    iput-boolean v3, v5, Lcom/e39/ak/e39ibus/app/j2/a;->h4:Z

    if-lez v2, :cond_26

    .line 79
    iput v2, v5, Lcom/e39/ak/e39ibus/app/j2/a;->l4:I

    goto :goto_14

    .line 80
    :cond_26
    iput v3, v5, Lcom/e39/ak/e39ibus/app/j2/a;->l4:I

    :cond_27
    :goto_14
    if-lez v2, :cond_28

    .line 81
    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->G3:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v6, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto :goto_15

    .line 82
    :cond_28
    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->G3:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v6, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 83
    :goto_15
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    if-eqz v5, :cond_32

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->d0()Z

    move-result v5

    if-eqz v5, :cond_32

    .line 84
    sget v5, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    const-wide v6, 0x4064e00000000000L    # 167.0

    const/16 v8, 0x4b

    if-lez v5, :cond_2c

    .line 85
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v9, 0x2d5e170838230125L    # 3.6928617751351238E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 86
    sget v2, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    int-to-double v8, v2

    cmpl-double v2, v8, v6

    if-lez v2, :cond_29

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    if-nez v2, :cond_29

    .line 87
    :try_start_a
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q4:Landroid/os/CountDownTimer;

    invoke-virtual {v2}, Landroid/os/CountDownTimer;->onFinish()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    goto/16 :goto_17

    .line 88
    :cond_29
    :try_start_b
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z

    if-nez v2, :cond_32

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v5, :cond_32

    iget-boolean v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v5, :cond_32

    .line 89
    iget-object v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->N2(Landroid/widget/TextView;)V

    .line 90
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    sget v8, Lcom/e39/ak/e39ibus/app/o1;->c1:I
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_7

    mul-int/lit8 v8, v8, 0x64

    int-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v8, v6

    double-to-int v6, v8

    :try_start_c
    invoke-virtual {v2, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto/16 :goto_17

    .line 91
    :cond_2a
    sget v2, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    if-le v2, v8, :cond_2b

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_7

    if-nez v2, :cond_2b

    .line 92
    :try_start_d
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q4:Landroid/os/CountDownTimer;

    invoke-virtual {v2}, Landroid/os/CountDownTimer;->onFinish()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3

    goto/16 :goto_17

    .line 93
    :cond_2b
    :try_start_e
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z

    if-nez v2, :cond_32

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v5, :cond_32

    iget-boolean v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v5, :cond_32

    .line 94
    iget-object v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->N2(Landroid/widget/TextView;)V

    .line 95
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v2, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    mul-int/lit8 v6, v6, 0x64

    div-int/2addr v6, v8

    invoke-virtual {v2, v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto/16 :goto_17

    .line 96
    :cond_2c
    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v9, 0x2d5e170538230125L    # 3.692856157123498E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 97
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v8, v5, Lcom/e39/ak/e39ibus/app/j2/a;->l4:I

    int-to-double v8, v8

    cmpg-double v10, v8, v6

    if-gez v10, :cond_2e

    int-to-double v6, v2

    const-wide/high16 v8, 0x4066000000000000L    # 176.0

    cmpg-double v10, v6, v8

    if-gtz v10, :cond_2d

    .line 98
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->Y0:Z

    if-nez v6, :cond_2d

    iget-boolean v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v6, :cond_2d

    iget-boolean v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v6, :cond_2d

    .line 99
    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->N2(Landroid/widget/TextView;)V

    .line 100
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    iget v7, v5, Lcom/e39/ak/e39ibus/app/j2/a;->l4:I
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_7

    sub-int v10, v2, v7

    mul-int/lit8 v10, v10, 0x64

    int-to-double v12, v10

    move-object v14, v4

    int-to-double v3, v7

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v8, v3

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v12, v8

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double/2addr v12, v3

    double-to-int v3, v12

    :try_start_f
    invoke-virtual {v5, v6, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto :goto_16

    :cond_2d
    move-object v14, v4

    .line 101
    :goto_16
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/k1;->a(I)Z

    move-result v2

    if-eqz v2, :cond_33

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->Y0:Z

    if-nez v2, :cond_33

    .line 102
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q4:Landroid/os/CountDownTimer;

    invoke-virtual {v2}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 103
    sput-boolean v11, Lcom/e39/ak/e39ibus/app/j2/a;->Y0:Z
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_7

    goto :goto_18

    :cond_2e
    move-object v14, v4

    .line 104
    :try_start_10
    iget-object v2, v5, Lcom/e39/ak/e39ibus/app/j2/a;->q4:Landroid/os/CountDownTimer;

    invoke-virtual {v2}, Landroid/os/CountDownTimer;->onFinish()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_4

    goto :goto_18

    :cond_2f
    move-object v14, v4

    .line 105
    :try_start_11
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->l4:I

    if-ge v4, v8, :cond_31

    const/16 v4, 0x50

    if-gt v2, v4, :cond_30

    .line 106
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/j2/a;->Y0:Z

    if-nez v5, :cond_30

    iget-boolean v5, v3, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v5, :cond_30

    iget-boolean v5, v3, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v5, :cond_30

    .line 107
    iget-object v5, v3, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->N2(Landroid/widget/TextView;)V

    .line 108
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v3, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    iget v6, v3, Lcom/e39/ak/e39ibus/app/j2/a;->l4:I

    sub-int v7, v2, v6

    mul-int/lit8 v7, v7, 0x64

    sub-int/2addr v4, v6

    div-int/2addr v7, v4

    div-int/2addr v7, v15

    invoke-virtual {v3, v5, v7}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 109
    :cond_30
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/k1;->a(I)Z

    move-result v2

    if-eqz v2, :cond_33

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->Y0:Z

    if-nez v2, :cond_33

    .line 110
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q4:Landroid/os/CountDownTimer;

    invoke-virtual {v2}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 111
    sput-boolean v11, Lcom/e39/ak/e39ibus/app/j2/a;->Y0:Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_7

    goto :goto_18

    .line 112
    :cond_31
    :try_start_12
    iget-object v2, v3, Lcom/e39/ak/e39ibus/app/j2/a;->q4:Landroid/os/CountDownTimer;

    invoke-virtual {v2}, Landroid/os/CountDownTimer;->onFinish()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4

    goto :goto_18

    :catch_3
    :cond_32
    :goto_17
    move-object v14, v4

    .line 113
    :catch_4
    :cond_33
    :goto_18
    :try_start_13
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v3, :cond_34

    iget-boolean v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v3, :cond_34

    .line 114
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;

    invoke-direct {v3, v1}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 115
    :cond_34
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->a0:Z

    if-eqz v2, :cond_35

    .line 116
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->e3:Landroid/widget/TextView;

    sget-object v4, Lcom/e39/ak/e39ibus/app/o1;->B:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 117
    :cond_35
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->W:Z
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_7

    if-eqz v2, :cond_36

    .line 118
    :try_start_14
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_36

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 119
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$c;

    invoke-direct {v3, v1}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$c;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_5

    goto :goto_19

    :catch_5
    move-exception v0

    move-object v2, v0

    .line 120
    :try_start_15
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 121
    :cond_36
    :goto_19
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->h3:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v14}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 122
    :cond_37
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e170638230125L    # 3.69285802979404E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 123
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->g0()Z

    move-result v2

    if-eqz v2, :cond_39

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v4, 0x7f1204b4

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_39

    .line 124
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e17dd38230125L    # 3.6932606539605435E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 125
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 126
    sget v4, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    if-eqz v4, :cond_38

    .line 127
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v6, v5, Lcom/e39/ak/e39ibus/app/j2/a;->E3:Landroid/widget/ProgressBar;

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v4

    invoke-virtual {v5, v6, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 128
    :cond_38
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->P2:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 129
    :cond_39
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e17b838230125L    # 3.693191365150494E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 130
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e179638230125L    # 3.6931276943520703E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 131
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v5, 0x7f120373

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3e

    .line 132
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    if-eqz v4, :cond_3d

    .line 133
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/q2;->p:Z
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_7

    if-eqz v3, :cond_3a

    int-to-double v2, v2

    const-wide v4, 0x3ff5c28f5c28f5c3L    # 1.36

    .line 134
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    double-to-int v2, v2

    .line 135
    :cond_3a
    :try_start_16
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    const-wide v4, 0x2d5e166c38230125L    # 3.692569638530591E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_3b

    mul-int/lit16 v2, v2, 0x254e

    .line 136
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    div-int/2addr v2, v3

    goto :goto_1a

    :cond_3b
    mul-int/lit16 v2, v2, 0x254e

    .line 137
    div-int/lit16 v2, v2, 0x7d0

    .line 138
    :goto_1a
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v5, 0x7f120290

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_7

    if-nez v3, :cond_3c

    int-to-double v2, v2

    const-wide v4, 0x3ff5b16d2aa5c5f8L    # 1.355817

    .line 139
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    double-to-int v2, v2

    .line 140
    :cond_3c
    :try_start_17
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 141
    sget v3, Lcom/e39/ak/e39ibus/app/q2;->a:I

    if-eqz v3, :cond_3e

    .line 142
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v3

    invoke-virtual {v4, v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto :goto_1b

    .line 143
    :cond_3d
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/j2/a;->k0:Z

    if-nez v4, :cond_3e

    .line 144
    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 145
    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    if-eqz v3, :cond_3e

    .line 146
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v3

    invoke-virtual {v4, v5, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 147
    :cond_3e
    :goto_1b
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e166f38230125L    # 3.6925752565422166E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 148
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$d;

    invoke-direct {v3, v1}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$d;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 149
    :cond_3f
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e166038230125L    # 3.6925471664840884E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 150
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e163c38230125L    # 3.692479750344581E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/16 v4, -0x1f4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 151
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->i0:Z

    if-eqz v3, :cond_40

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v5, v3, Lcom/e39/ak/e39ibus/app/j2/a;->v4:Z

    if-nez v5, :cond_40

    const v5, 0x7f12045e

    .line 152
    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v15}, Lcom/e39/ak/e39ibus/app/j2/a;->d2(Lcom/e39/ak/e39ibus/app/j2/a;Ljava/lang/String;I)V

    :cond_40
    if-eq v2, v4, :cond_41

    .line 153
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->a2:Z

    if-nez v4, :cond_41

    .line 154
    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    if-eqz v4, :cond_41

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->o3:Landroid/widget/TextView;

    if-eqz v4, :cond_41

    .line 155
    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->F3:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 156
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 157
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/j2/a;->J2()V

    .line 158
    :cond_41
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->a2:Z

    if-eqz v3, :cond_42

    iget-boolean v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->b2:Z

    if-nez v3, :cond_42

    .line 159
    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->F3:Landroid/widget/ProgressBar;

    sget v4, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 160
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    sget v4, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    const-wide v2, 0x2d5e161838230125L    # 3.6924123342050733E-90

    .line 161
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/e39/ak/e39ibus/app/o1;->V:Ljava/lang/String;

    .line 162
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/j2/a;->J2()V

    .line 163
    :cond_42
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e161738230125L    # 3.6924104615345314E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_48

    .line 164
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e16ef38230125L    # 3.692814958371577E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x6e

    if-ge v2, v3, :cond_44

    .line 165
    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_43

    sget-wide v5, Lcom/e39/ak/e39ibus/app/o1;->M0:J

    const-wide/16 v7, 0x2710

    add-long/2addr v5, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    cmp-long v3, v5, v12

    if-gez v3, :cond_43

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v5, v3, Lcom/e39/ak/e39ibus/app/j2/a;->w4:Z

    if-nez v5, :cond_43

    iget-wide v5, v3, Lcom/e39/ak/e39ibus/app/j2/a;->d2:J

    add-long/2addr v5, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v3, v5, v7

    if-gez v3, :cond_43

    .line 166
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const v5, 0x7f12045f

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->d2(Lcom/e39/ak/e39ibus/app/j2/a;Ljava/lang/String;I)V

    .line 167
    :cond_43
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v3

    if-eqz v3, :cond_46

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    if-eqz v3, :cond_46

    .line 168
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    new-instance v4, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$e;

    invoke-direct {v4, v1}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$e;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1c

    .line 169
    :cond_44
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v3

    if-eqz v3, :cond_45

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    if-eqz v3, :cond_45

    .line 170
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    new-instance v4, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$f;

    invoke-direct {v4, v1}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$f;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 171
    :cond_45
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->w4:Z

    :cond_46
    :goto_1c
    const-wide v3, 0x2d5e16c738230125L    # 3.6927400515499018E-90

    .line 172
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    .line 173
    sget-object v4, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v5, 0x2d5e16c138230125L    # 3.6927288155266505E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_47

    .line 174
    sget-object v4, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v5, 0x2d5e16c038230125L    # 3.6927269428561086E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_47

    const-wide v3, 0x2d5e16bd38230125L    # 3.692721324844483E-90

    .line 175
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    .line 176
    :cond_47
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 177
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v11

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuffer;->insert(ILjava/lang/String;)Ljava/lang/StringBuffer;

    .line 178
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/e39/ak/e39ibus/app/o1;->I:Ljava/lang/String;

    .line 179
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->j2:Ljava/util/ArrayList;

    const v5, 0x7f120454

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    .line 180
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->M2:Landroid/widget/TextView;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 181
    :cond_48
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e16bf38230125L    # 3.6927250701855667E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 182
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->b2:Z

    if-eqz v2, :cond_4d

    .line 183
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e16b338230125L    # 3.692702598139064E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 184
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e16a738230125L    # 3.6926801260925617E-90

    .line 185
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    .line 186
    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v6, 0x2d5e16a138230125L    # 3.6926688900693104E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    .line 187
    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v6, 0x2d5e16a038230125L    # 3.6926670173987686E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    const-wide v4, 0x2d5e169d38230125L    # 3.692661399387143E-90

    .line 188
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    .line 189
    :cond_49
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    if-ge v2, v5, :cond_4a

    .line 190
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    sub-int/2addr v2, v11

    const-wide v5, 0x2d5e169f38230125L    # 3.6926651447282267E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    :cond_4a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    sub-int/2addr v2, v11

    invoke-virtual {v3, v2, v4}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e169938230125L    # 3.6926539087049754E-90

    .line 192
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e169438230125L    # 3.692644545352266E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4c

    const-wide v4, 0x2d5e168538230125L    # 3.692616455294138E-90

    .line 194
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e168138230125L    # 3.6926089646119704E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const/16 v4, 0x14

    if-ge v2, v4, :cond_4b

    const-wide v4, 0x2d5e157638230125L    # 3.6921089615772892E-90

    .line 196
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1d

    .line 197
    :cond_4b
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_1d
    const-wide v4, 0x2d5e157238230125L    # 3.6921014708951217E-90

    .line 198
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    :cond_4c
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 200
    :cond_4d
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e156e38230125L    # 3.6920939802129542E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 201
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->L1:Z

    if-nez v2, :cond_4e

    .line 202
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->F2:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5e154138230125L    # 3.6920097100385698E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 203
    :cond_4e
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e151838230125L    # 3.691932930546353E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 204
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e15f638230125L    # 3.6923486634066495E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 205
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->v3:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5e15d038230125L    # 3.692277501926058E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 206
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->w3:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5e15b238230125L    # 3.692221321809802E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 207
    :cond_4f
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e158c38230125L    # 3.6921501603292105E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_50

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e158538230125L    # 3.6921370516354174E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 208
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e147c38230125L    # 3.69164079394182E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    .line 209
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e147538230125L    # 3.691627685248027E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->A4:I

    .line 210
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    invoke-direct {v3, v1}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 211
    :cond_50
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e146c38230125L    # 3.69161083121315E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 212
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->M1:Landroid/os/CountDownTimer;

    if-eqz v2, :cond_51

    .line 213
    invoke-virtual {v2}, Landroid/os/CountDownTimer;->cancel()V

    .line 214
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$h;

    invoke-direct {v3, v1}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$h;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 215
    :cond_51
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e146a38230125L    # 3.6916070858720662E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_7

    if-eqz v2, :cond_53

    .line 216
    :try_start_18
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e144238230125L    # 3.691532179050391E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_53

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e143138230125L    # 3.6915003436511793E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_53

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e142b38230125L    # 3.691489107627928E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_53

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e141938230125L    # 3.691455399558174E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_53

    .line 217
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5e140c38230125L    # 3.69143105484113E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_53

    .line 218
    new-instance v2, Lcom/e39/ak/e39ibus/app/x0;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/x0;-><init>()V

    .line 219
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5e140238230125L    # 3.691412328135711E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e14f438230125L    # 3.6918655144068453E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/x0;->c(II)Ljava/lang/String;

    move-result-object v2

    .line 220
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5e14eb38230125L    # 3.6918486603719684E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_52

    .line 221
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e14de38230125L    # 3.691824315654924E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 222
    :cond_52
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->v3:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 223
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->w3:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_6

    goto :goto_1e

    :catch_6
    move-exception v0

    move-object v2, v0

    const-wide v3, 0x2d5e14d538230125L    # 3.691807461620047E-90

    .line 224
    :try_start_19
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5e14ce38230125L    # 3.691794352926254E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_7

    goto :goto_1e

    :catch_7
    move-exception v0

    move-object v2, v0

    .line 225
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_53
    :goto_1e
    return-void
.end method

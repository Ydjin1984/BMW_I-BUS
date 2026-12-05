.class public Lcom/e39/ak/e39ibus/app/b1/c$g;
.super Ljava/lang/Thread;
.source "CodingDataLCM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/b1/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "g"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b1/c;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/b1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 1
    invoke-super/range {p0 .. p0}, Ljava/lang/Thread;->run()V

    .line 2
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v3, "LCM_LAST_CODING_DATA"

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/b1/c;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "/"

    .line 3
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 4
    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_28

    aget-object v6, v2, v5

    .line 5
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/b1/c;->a:Z

    .line 6
    :goto_1
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "3F00D009"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "00"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v0

    const-string v7, "Write Coding"

    .line 8
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", CI: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v9, v9, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", backup: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v9, v9, Lcom/e39/ak/e39ibus/app/b1/c;->B:Z

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v8, v7, Lcom/e39/ak/e39ibus/app/b1/c;->B:Z

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/16 v11, 0xa

    if-nez v8, :cond_24

    .line 10
    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    const-string v8, "LCM"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    const/16 v8, 0x20

    const/4 v12, 0x4

    const/16 v13, 0x8

    const/16 v14, 0x1d

    const/16 v15, 0x10

    if-eqz v7, :cond_10

    .line 11
    aget v7, v0, v12

    if-nez v7, :cond_24

    .line 12
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    iget v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v16, 0x5

    const/16 v17, 0x18

    packed-switch v4, :pswitch_data_0

    packed-switch v4, :pswitch_data_1

    goto/16 :goto_1c

    .line 13
    :pswitch_0
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    if-eqz v4, :cond_0

    .line 14
    aget v4, v0, v16

    or-int/2addr v4, v15

    aput v4, v0, v16

    goto :goto_2

    .line 15
    :cond_0
    aget v4, v0, v16

    and-int/lit8 v4, v4, -0x11

    aput v4, v0, v16

    .line 16
    :goto_2
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    if-eqz v4, :cond_1

    .line 17
    aget v4, v0, v11

    or-int/2addr v4, v10

    aput v4, v0, v11

    goto :goto_3

    .line 18
    :cond_1
    aget v4, v0, v11

    and-int/lit8 v4, v4, -0x2

    aput v4, v0, v11

    :goto_3
    const/16 v4, 0x13

    .line 19
    iget v15, v7, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    aput v15, v0, v4

    .line 20
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    if-eqz v4, :cond_2

    .line 21
    aget v4, v0, v17

    or-int/2addr v4, v12

    aput v4, v0, v17

    goto :goto_4

    .line 22
    :cond_2
    aget v4, v0, v17

    and-int/lit8 v4, v4, -0x5

    aput v4, v0, v17

    .line 23
    :goto_4
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    if-eqz v4, :cond_3

    .line 24
    aget v4, v0, v17

    or-int/2addr v4, v13

    aput v4, v0, v17

    goto :goto_5

    .line 25
    :cond_3
    aget v4, v0, v17

    and-int/lit8 v4, v4, -0x9

    aput v4, v0, v17

    .line 26
    :goto_5
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    if-eqz v4, :cond_4

    .line 27
    aget v4, v0, v17

    or-int/2addr v4, v8

    aput v4, v0, v17

    goto :goto_6

    .line 28
    :cond_4
    aget v4, v0, v17

    and-int/lit8 v4, v4, -0x21

    aput v4, v0, v17

    :goto_6
    const/16 v4, 0x15

    .line 29
    iget v13, v7, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    aput v13, v0, v4

    const/16 v4, 0x16

    .line 30
    iget v13, v7, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    aput v13, v0, v4

    .line 31
    invoke-static {}, Lcom/e39/ak/e39ibus/app/b1/c$e;->b()I

    move-result v4

    iput v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    const/16 v4, 0x1f

    .line 32
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v13, v7, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    aput v13, v0, v4

    .line 33
    iget v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    aput v4, v0, v8

    .line 34
    invoke-static {}, Lcom/e39/ak/e39ibus/app/b1/c$e;->a()I

    move-result v4

    iput v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->y:I

    const/16 v4, 0x21

    .line 35
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v8, v7, Lcom/e39/ak/e39ibus/app/b1/c;->y:I

    aput v8, v0, v4

    .line 36
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->t:Z

    const/16 v8, 0x19

    if-eqz v4, :cond_5

    .line 37
    aget v4, v0, v8

    or-int/2addr v4, v12

    aput v4, v0, v8

    goto :goto_7

    .line 38
    :cond_5
    aget v4, v0, v8

    and-int/lit8 v4, v4, -0x5

    aput v4, v0, v8

    .line 39
    :goto_7
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->u:Z

    const/16 v8, 0x1b

    if-eqz v4, :cond_6

    .line 40
    aget v4, v0, v8

    or-int/lit16 v4, v4, 0x80

    aput v4, v0, v8

    goto :goto_8

    .line 41
    :cond_6
    aget v4, v0, v8

    and-int/lit16 v4, v4, -0x81

    aput v4, v0, v8

    .line 42
    :goto_8
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->v:Z

    if-eqz v4, :cond_7

    .line 43
    aget v4, v0, v14

    or-int/2addr v4, v9

    aput v4, v0, v14

    goto/16 :goto_1c

    .line 44
    :cond_7
    aget v4, v0, v14

    and-int/lit8 v4, v4, -0x3

    aput v4, v0, v14

    goto/16 :goto_1c

    .line 45
    :pswitch_1
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    if-eqz v4, :cond_8

    .line 46
    aget v4, v0, v16

    or-int/2addr v4, v15

    aput v4, v0, v16

    goto :goto_9

    .line 47
    :cond_8
    aget v4, v0, v16

    and-int/lit8 v4, v4, -0x11

    aput v4, v0, v16

    .line 48
    :goto_9
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    if-eqz v4, :cond_9

    .line 49
    aget v4, v0, v11

    or-int/2addr v4, v10

    aput v4, v0, v11

    goto :goto_a

    .line 50
    :cond_9
    aget v4, v0, v11

    and-int/lit8 v4, v4, -0x2

    aput v4, v0, v11

    :goto_a
    const/16 v4, 0x13

    .line 51
    iget v14, v7, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    aput v14, v0, v4

    .line 52
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    if-eqz v4, :cond_a

    .line 53
    aget v4, v0, v17

    or-int/2addr v4, v12

    aput v4, v0, v17

    goto :goto_b

    .line 54
    :cond_a
    aget v4, v0, v17

    and-int/lit8 v4, v4, -0x5

    aput v4, v0, v17

    .line 55
    :goto_b
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    if-eqz v4, :cond_b

    .line 56
    aget v4, v0, v17

    or-int/2addr v4, v13

    aput v4, v0, v17

    goto :goto_c

    .line 57
    :cond_b
    aget v4, v0, v17

    and-int/lit8 v4, v4, -0x9

    aput v4, v0, v17

    .line 58
    :goto_c
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    if-eqz v4, :cond_c

    .line 59
    aget v4, v0, v17

    or-int/2addr v4, v8

    aput v4, v0, v17

    goto :goto_d

    .line 60
    :cond_c
    aget v4, v0, v17

    and-int/lit8 v4, v4, -0x21

    aput v4, v0, v17

    :goto_d
    const/16 v4, 0x15

    .line 61
    iget v12, v7, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    aput v12, v0, v4

    const/16 v4, 0x16

    .line 62
    iget v12, v7, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    aput v12, v0, v4

    .line 63
    invoke-static {}, Lcom/e39/ak/e39ibus/app/b1/c$e;->b()I

    move-result v4

    iput v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    const/16 v4, 0x1f

    .line 64
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v12, v7, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    aput v12, v0, v4

    .line 65
    iget v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    aput v4, v0, v8

    .line 66
    invoke-static {}, Lcom/e39/ak/e39ibus/app/b1/c$e;->a()I

    move-result v4

    iput v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->y:I

    const/16 v4, 0x21

    .line 67
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/b1/c;->y:I

    aput v7, v0, v4

    goto/16 :goto_1c

    .line 68
    :pswitch_2
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    if-eqz v4, :cond_d

    .line 69
    aget v4, v0, v11

    or-int/2addr v4, v10

    aput v4, v0, v11

    goto :goto_e

    .line 70
    :cond_d
    aget v4, v0, v11

    and-int/lit8 v4, v4, -0x2

    aput v4, v0, v11

    .line 71
    :goto_e
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    if-eqz v4, :cond_e

    .line 72
    aget v4, v0, v15

    or-int/2addr v4, v9

    aput v4, v0, v15

    goto/16 :goto_1c

    .line 73
    :cond_e
    aget v4, v0, v15

    and-int/lit8 v4, v4, -0x3

    aput v4, v0, v15

    goto/16 :goto_1c

    .line 74
    :pswitch_3
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    if-eqz v4, :cond_f

    .line 75
    aget v4, v0, v11

    or-int/2addr v4, v10

    aput v4, v0, v11

    goto/16 :goto_1c

    .line 76
    :cond_f
    aget v4, v0, v11

    and-int/lit8 v4, v4, -0x2

    aput v4, v0, v11

    goto/16 :goto_1c

    .line 77
    :cond_10
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v8, 0x24

    if-le v7, v8, :cond_1b

    const/16 v8, 0x31

    if-ge v7, v8, :cond_1b

    .line 78
    aget v8, v0, v12

    if-nez v8, :cond_24

    const/16 v8, 0x30

    const/4 v12, 0x7

    const/4 v13, 0x6

    if-eq v7, v8, :cond_15

    packed-switch v7, :pswitch_data_2

    goto/16 :goto_1c

    .line 79
    :pswitch_4
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    if-eqz v7, :cond_11

    .line 80
    aget v7, v0, v13

    and-int/lit8 v7, v7, -0x11

    aput v7, v0, v13

    goto :goto_f

    .line 81
    :cond_11
    aget v7, v0, v13

    or-int/2addr v7, v15

    aput v7, v0, v13

    .line 82
    :goto_f
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    if-eqz v7, :cond_12

    .line 83
    aget v7, v0, v12

    and-int/lit16 v7, v7, -0x81

    aput v7, v0, v12

    goto :goto_10

    .line 84
    :cond_12
    aget v7, v0, v12

    or-int/lit16 v7, v7, 0x80

    aput v7, v0, v12

    .line 85
    :goto_10
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    if-eqz v7, :cond_13

    .line 86
    aget v7, v0, v11

    or-int/2addr v7, v10

    aput v7, v0, v11

    goto :goto_11

    .line 87
    :cond_13
    aget v7, v0, v11

    and-int/lit8 v7, v7, -0x2

    aput v7, v0, v11

    .line 88
    :goto_11
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    if-eqz v7, :cond_14

    .line 89
    aget v7, v0, v11

    or-int/2addr v7, v9

    aput v7, v0, v11

    goto :goto_12

    .line 90
    :cond_14
    aget v7, v0, v11

    and-int/lit8 v7, v7, -0x3

    aput v7, v0, v11

    .line 91
    :goto_12
    invoke-static {}, Lcom/e39/ak/e39ibus/app/b1/c$e;->b()I

    move-result v7

    iput v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    const/16 v4, 0x14

    .line 92
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v8, v7, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    aput v8, v0, v4

    .line 93
    iget v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    aput v4, v0, v15

    goto/16 :goto_1c

    .line 94
    :cond_15
    :pswitch_5
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    if-eqz v7, :cond_16

    .line 95
    aget v7, v0, v13

    and-int/lit8 v7, v7, -0x11

    aput v7, v0, v13

    goto :goto_13

    .line 96
    :cond_16
    aget v7, v0, v13

    or-int/2addr v7, v15

    aput v7, v0, v13

    .line 97
    :goto_13
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    if-eqz v7, :cond_17

    .line 98
    aget v7, v0, v12

    and-int/lit16 v7, v7, -0x81

    aput v7, v0, v12

    goto :goto_14

    .line 99
    :cond_17
    aget v7, v0, v12

    or-int/lit16 v7, v7, 0x80

    aput v7, v0, v12

    .line 100
    :goto_14
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    if-eqz v7, :cond_18

    .line 101
    aget v7, v0, v11

    or-int/2addr v7, v10

    aput v7, v0, v11

    goto :goto_15

    .line 102
    :cond_18
    aget v7, v0, v11

    and-int/lit8 v7, v7, -0x2

    aput v7, v0, v11

    .line 103
    :goto_15
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    if-eqz v7, :cond_19

    .line 104
    aget v7, v0, v11

    or-int/2addr v7, v9

    aput v7, v0, v11

    goto :goto_16

    .line 105
    :cond_19
    aget v7, v0, v11

    and-int/lit8 v7, v7, -0x3

    aput v7, v0, v11

    .line 106
    :goto_16
    invoke-static {}, Lcom/e39/ak/e39ibus/app/b1/c$e;->b()I

    move-result v7

    iput v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    const/16 v4, 0x14

    .line 107
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v8, v7, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    aput v8, v0, v4

    .line 108
    iget v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    aput v4, v0, v15

    .line 109
    iget-boolean v4, v7, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    if-eqz v4, :cond_1a

    .line 110
    aget v4, v0, v11

    or-int/lit16 v4, v4, 0x80

    aput v4, v0, v11

    goto/16 :goto_1c

    .line 111
    :cond_1a
    aget v4, v0, v11

    and-int/lit16 v4, v4, -0x81

    aput v4, v0, v11

    goto/16 :goto_1c

    :cond_1b
    const/16 v8, 0x31

    if-lt v7, v8, :cond_24

    .line 112
    aget v7, v0, v12

    if-ne v7, v9, :cond_24

    .line 113
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    if-eqz v7, :cond_1c

    .line 114
    aget v7, v0, v13

    or-int/2addr v7, v15

    aput v7, v0, v13

    goto :goto_17

    .line 115
    :cond_1c
    aget v7, v0, v13

    and-int/lit8 v7, v7, -0x11

    aput v7, v0, v13

    .line 116
    :goto_17
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    const/16 v8, 0x9

    if-eqz v7, :cond_1d

    .line 117
    aget v7, v0, v8

    or-int/2addr v7, v10

    aput v7, v0, v8

    .line 118
    aget v7, v0, v14

    or-int/2addr v7, v13

    aput v7, v0, v14

    goto :goto_18

    .line 119
    :cond_1d
    aget v7, v0, v8

    and-int/lit8 v7, v7, -0x2

    aput v7, v0, v8

    .line 120
    aget v7, v0, v14

    and-int/lit8 v7, v7, -0x9

    aput v7, v0, v14

    .line 121
    :goto_18
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    if-eqz v7, :cond_1e

    .line 122
    aget v7, v0, v14

    or-int/2addr v7, v15

    aput v7, v0, v14

    goto :goto_19

    .line 123
    :cond_1e
    aget v7, v0, v14

    and-int/lit8 v7, v7, -0x11

    aput v7, v0, v14

    .line 124
    :goto_19
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    if-eqz v7, :cond_1f

    .line 125
    aget v7, v0, v11

    or-int/2addr v7, v15

    aput v7, v0, v11

    .line 126
    aget v7, v0, v11

    const/16 v8, 0x20

    or-int/2addr v7, v8

    aput v7, v0, v11

    goto :goto_1a

    .line 127
    :cond_1f
    aget v7, v0, v11

    and-int/lit8 v7, v7, -0x11

    aput v7, v0, v11

    .line 128
    aget v7, v0, v11

    and-int/lit8 v7, v7, -0x21

    aput v7, v0, v11

    .line 129
    :goto_1a
    iget-boolean v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    if-eqz v7, :cond_20

    .line 130
    aget v7, v0, v11

    or-int/2addr v7, v13

    aput v7, v0, v11

    goto :goto_1b

    .line 131
    :cond_20
    aget v7, v0, v11

    and-int/lit8 v7, v7, -0x9

    aput v7, v0, v11

    :goto_1b
    const/16 v7, 0xc

    .line 132
    iget v8, v4, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    aput v8, v0, v7

    .line 133
    sget v7, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    if-eqz v7, :cond_21

    .line 134
    sput v15, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    .line 135
    :cond_21
    sget v7, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    if-eqz v7, :cond_22

    const/16 v7, 0x40

    .line 136
    sput v7, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    .line 137
    :cond_22
    sget v7, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    if-eqz v7, :cond_23

    .line 138
    sput v12, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    .line 139
    :cond_23
    invoke-static {}, Lcom/e39/ak/e39ibus/app/b1/c$e;->b()I

    move-result v7

    iput v7, v4, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    const/16 v4, 0x11

    .line 140
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v8, v7, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    aput v8, v0, v4

    const/16 v4, 0x12

    .line 141
    iget v7, v7, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    aput v7, v0, v4

    .line 142
    :cond_24
    :goto_1c
    array-length v4, v0

    sub-int/2addr v4, v9

    aput v4, v0, v10

    .line 143
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v4, 0x0

    :try_start_2
    invoke-static {v0, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V
    :try_end_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_2

    const-wide/16 v7, 0x96

    .line 144
    :try_start_3
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1d

    :catch_0
    move-exception v0

    move-object v4, v0

    .line 145
    :try_start_4
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 146
    :goto_1d
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v4, v0, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    add-int/2addr v4, v10

    iput v4, v0, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    if-ne v4, v11, :cond_25

    .line 147
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const v6, 0x7f12046b

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    .line 148
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;
    :try_end_4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_1

    const/4 v4, 0x0

    :try_start_5
    iput v4, v0, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    .line 149
    iput-boolean v4, v0, Lcom/e39/ak/e39ibus/app/b1/c;->B:Z
    :try_end_5
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_1e

    .line 150
    :cond_25
    :try_start_6
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/b1/c;->a:Z

    if-eqz v0, :cond_27

    .line 151
    :goto_1e
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/b1/c;->a:Z

    if-eqz v0, :cond_26

    .line 152
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const v6, 0x7f12046c

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    .line 153
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c$g;->b:Lcom/e39/ak/e39ibus/app/b1/c;
    :try_end_6
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_6 .. :try_end_6} :catch_1

    const/4 v4, 0x0

    :try_start_7
    iput-boolean v4, v0, Lcom/e39/ak/e39ibus/app/b1/c;->B:Z
    :try_end_7
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_20

    :cond_26
    const/4 v4, 0x0

    goto :goto_20

    :cond_27
    const/4 v4, 0x0

    goto/16 :goto_1

    :catch_1
    move-exception v0

    const/4 v4, 0x0

    goto :goto_1f

    :catch_2
    move-exception v0

    .line 154
    :goto_1f
    invoke-virtual {v0}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    :goto_20
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_28
    return-void

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x20
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x25
        :pswitch_4
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

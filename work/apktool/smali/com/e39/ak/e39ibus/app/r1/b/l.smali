.class public Lcom/e39/ak/e39ibus/app/r1/b/l;
.super Landroid/os/AsyncTask;
.source "ReadFaultsAllECUs.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Landroid/app/ProgressDialog;

.field private b:Landroid/content/Context;

.field c:Lcom/e39/ak/e39ibus/app/e1;

.field d:Lcom/e39/ak/e39ibus/app/r1/b/h;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/e39/ak/e39ibus/app/r1/b/h;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    .line 3
    new-instance p1, Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    .line 4
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->c:Lcom/e39/ak/e39ibus/app/e1;

    .line 5
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->d:Lcom/e39/ak/e39ibus/app/r1/b/h;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Ljava/lang/String;
    .locals 34

    move-object/from16 v0, p0

    const/4 v1, 0x6

    new-array v1, v1, [I

    .line 1
    fill-array-data v1, :array_0

    const/4 v2, 0x0

    .line 2
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    .line 3
    aget-object v3, p1, v2

    .line 4
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->d:Lcom/e39/ak/e39ibus/app/r1/b/h;

    aget-object v5, p1, v2

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 5
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, -0x1

    sparse-switch v5, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v5, "LCM/LSZ"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v9, 0x4

    goto :goto_0

    :sswitch_1
    const-string v5, "IHKA"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    const/4 v9, 0x3

    goto :goto_0

    :sswitch_2
    const-string v5, "PDC"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v9, 0x2

    goto :goto_0

    :sswitch_3
    const-string v5, "DSP"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    const/4 v9, 0x1

    goto :goto_0

    :sswitch_4
    const-string v5, "GM"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_0

    :cond_4
    const/4 v9, 0x0

    :goto_0
    packed-switch v9, :pswitch_data_0

    :goto_1
    const/4 v4, 0x1

    const/4 v9, 0x1

    goto :goto_4

    .line 6
    :pswitch_0
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    const/16 v4, 0xc

    const/4 v4, 0x1

    const/16 v9, 0xc

    goto :goto_4

    .line 7
    :pswitch_1
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->h0:Z

    const/16 v4, 0xa

    const/4 v4, 0x1

    const/16 v9, 0xa

    goto :goto_4

    .line 8
    :pswitch_2
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    const/4 v4, 0x1

    const/4 v9, 0x2

    goto :goto_4

    .line 9
    :pswitch_3
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    goto :goto_1

    .line 10
    :pswitch_4
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    const-string v9, "ZKE5"

    .line 11
    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, "BC1"

    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    const/4 v4, 0x1

    goto :goto_3

    :cond_6
    :goto_2
    const/4 v4, 0x0

    :goto_3
    const/4 v9, 0x5

    .line 12
    :goto_4
    sget-boolean v10, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v10, :cond_7

    const/4 v4, 0x1

    const/4 v9, 0x1

    .line 13
    :cond_7
    sget-object v10, Lcom/e39/ak/e39ibus/app/r1/b/g;->a:[Lcom/e39/ak/e39ibus/app/r1/b/g;

    .line 14
    aget-object v11, p1, v2

    iget-object v12, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    const v13, 0x7f12000a

    invoke-virtual {v12, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, ""

    if-nez v11, :cond_9

    .line 15
    array-length v11, v10

    const/4 v14, 0x0

    :goto_5
    if-ge v14, v11, :cond_d

    aget-object v15, v10, v14

    .line 16
    aget-object v5, p1, v2

    iget-object v13, v15, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 17
    iget v5, v15, Lcom/e39/ak/e39ibus/app/r1/b/g;->d:I

    aput v5, v1, v7

    .line 18
    iget-object v5, v15, Lcom/e39/ak/e39ibus/app/r1/b/g;->c:Ljava/lang/String;

    goto :goto_9

    :cond_8
    add-int/lit8 v14, v14, 0x1

    const v13, 0x7f12000a

    goto :goto_5

    .line 19
    :cond_9
    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-static {v5}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v9, "AvailableECUs"

    .line 20
    invoke-interface {v5, v9, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_c

    .line 21
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    const-string v9, ";"

    .line 22
    invoke-virtual {v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 23
    array-length v9, v5

    if-lez v9, :cond_c

    .line 24
    array-length v9, v5

    new-array v10, v9, [Lcom/e39/ak/e39ibus/app/r1/b/g;

    const/4 v9, 0x0

    .line 25
    :goto_6
    array-length v11, v5

    if-ge v9, v11, :cond_c

    .line 26
    sget-object v11, Lcom/e39/ak/e39ibus/app/r1/b/g;->a:[Lcom/e39/ak/e39ibus/app/r1/b/g;

    array-length v13, v11

    const/4 v14, 0x0

    :goto_7
    if-ge v14, v13, :cond_b

    aget-object v15, v11, v14

    .line 27
    aget-object v7, v5, v9

    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 28
    aput-object v15, v10, v9

    goto :goto_8

    :cond_a
    add-int/lit8 v14, v14, 0x1

    const/4 v2, 0x0

    const/4 v7, 0x2

    goto :goto_7

    :cond_b
    :goto_8
    add-int/lit8 v9, v9, 0x1

    const/4 v2, 0x0

    const/4 v7, 0x2

    goto :goto_6

    .line 29
    :cond_c
    array-length v9, v10

    :cond_d
    move-object v5, v12

    .line 30
    :goto_9
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    sub-int v7, v9, v4

    add-int/2addr v7, v8

    invoke-virtual {v2, v7}, Landroid/app/ProgressDialog;->setMax(I)V

    const/4 v2, 0x0

    const/4 v7, 0x0

    :goto_a
    const-string v11, "ibus_job_args"

    const-string v13, "ibus_job_name"

    const-string v14, "ibus_job_sgbd"

    const-string v15, "ibus_app_job"

    const-string v8, "custom_action"

    const-string v6, "de.holeschak.bmw_deep_obd.Action.Command"

    if-gt v4, v9, :cond_23

    .line 31
    invoke-virtual/range {p0 .. p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v19

    if-eqz v19, :cond_e

    goto/16 :goto_15

    :cond_e
    const/16 v18, 0x4

    aput v4, v1, v18

    move/from16 v19, v2

    .line 32
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v2

    const-wide/16 v20, 0x0

    const/16 v17, 0x1

    .line 33
    sput-boolean v17, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    move-object/from16 v22, v1

    const/16 v16, 0x0

    .line 34
    aget-object v1, p1, v16

    move-object/from16 v23, v3

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    move-object/from16 v24, v5

    const v5, 0x7f12000a

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x2

    new-array v3, v1, [Ljava/lang/String;

    .line 35
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v16

    add-int/lit8 v5, v4, -0x1

    aget-object v5, v10, v5

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    const/4 v1, 0x1

    aput-object v5, v3, v1

    invoke-virtual {v0, v3}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    goto :goto_b

    :cond_f
    const/4 v1, 0x1

    new-array v3, v1, [Ljava/lang/String;

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    aput-object v1, v3, v5

    invoke-virtual {v0, v3}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    :goto_b
    move-object/from16 v5, v24

    const/4 v1, 0x0

    move-wide/from16 v32, v20

    move-object/from16 v20, v2

    move-wide/from16 v2, v32

    move-object/from16 v21, v23

    const/16 v23, 0x5

    .line 37
    :goto_c
    sget-boolean v24, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    if-eqz v24, :cond_21

    .line 38
    invoke-virtual/range {p0 .. p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v24

    if-eqz v24, :cond_10

    goto/16 :goto_13

    :cond_10
    const-wide/16 v24, 0x3e8

    add-long v24, v2, v24

    .line 39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v26

    cmp-long v28, v24, v26

    if-gtz v28, :cond_1a

    .line 40
    sget-boolean v24, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v24, :cond_15

    const/16 v17, 0x1

    .line 41
    sput-boolean v17, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    const/4 v2, 0x0

    .line 42
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    .line 43
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    .line 44
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    .line 45
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    if-nez v1, :cond_12

    .line 46
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 47
    invoke-virtual {v3, v8, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-object/from16 v24, v5

    .line 48
    aget-object v5, p1, v2

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    move/from16 v25, v7

    const v7, 0x7f12000a

    invoke-virtual {v2, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    add-int/lit8 v2, v4, -0x1

    .line 49
    aget-object v5, v10, v2

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/b/g;->c:Ljava/lang/String;

    .line 50
    aget-object v2, v10, v2

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    const/16 v23, 0x7

    goto :goto_d

    :cond_11
    move-object/from16 v2, v21

    move-object/from16 v5, v24

    :goto_d
    const/4 v7, 0x1

    .line 51
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/h1;->e:Z

    .line 52
    sput-object v5, Lcom/e39/ak/e39ibus/app/h1;->f:Ljava/lang/String;

    const-string v7, "fs_lesen"

    .line 53
    sput-object v7, Lcom/e39/ak/e39ibus/app/h1;->g:Ljava/lang/String;

    .line 54
    invoke-virtual {v3, v14, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 55
    invoke-virtual {v3, v13, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v7, "0"

    .line 56
    invoke-virtual {v3, v11, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-virtual {v7, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    move-object v3, v2

    goto :goto_e

    :cond_12
    move-object/from16 v24, v5

    move/from16 v25, v7

    move-object/from16 v3, v21

    .line 58
    :goto_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v26

    .line 59
    :cond_13
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/h1;->e:Z

    if-eqz v2, :cond_14

    const-wide/16 v28, 0x1770

    add-long v28, v26, v28

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v30

    cmp-long v2, v28, v30

    if-gtz v2, :cond_13

    .line 61
    :cond_14
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/h1;->e:Z

    move-object/from16 v24, v5

    move-object/from16 v5, v20

    if-nez v2, :cond_19

    const/16 v19, 0x1

    goto :goto_f

    :cond_15
    move-object/from16 v24, v5

    move/from16 v25, v7

    const/4 v5, 0x1

    if-ne v4, v9, :cond_16

    .line 62
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    .line 63
    :cond_16
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " <= "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " count "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-object/from16 v5, v20

    const/4 v2, 0x0

    .line 64
    invoke-static {v5, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 65
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v26

    .line 66
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->l0:Z

    .line 67
    :cond_17
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->l0:Z

    if-nez v2, :cond_18

    const-wide/16 v2, 0x12c

    add-long v2, v26, v2

    .line 68
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v28

    cmp-long v7, v2, v28

    if-gtz v7, :cond_17

    :cond_18
    move-object/from16 v3, v21

    :cond_19
    :goto_f
    add-int/lit8 v1, v1, 0x1

    move-object v7, v3

    move/from16 v2, v23

    move-wide/from16 v20, v26

    goto :goto_10

    :cond_1a
    move-object/from16 v24, v5

    move/from16 v25, v7

    move-object/from16 v5, v20

    move-object/from16 v7, v21

    move-wide/from16 v20, v2

    move/from16 v2, v23

    :goto_10
    if-ne v1, v2, :cond_20

    .line 69
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->g0()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 70
    new-instance v1, Landroid/content/Intent;

    const-string v2, "IBUS_FAULTS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 71
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    const v3, 0x7f120331

    if-eqz v2, :cond_1c

    if-eqz v19, :cond_1b

    .line 72
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_11

    .line 73
    :cond_1b
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    const v3, 0x7f12032a

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_11

    .line 74
    :cond_1c
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v2, :cond_1d

    .line 75
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_11

    .line 76
    :cond_1d
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    const v3, 0x7f120335

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 77
    :goto_11
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "FAULT_ERROR"

    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 78
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-static {v3}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    invoke-virtual {v3, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_12

    .line 79
    :cond_1e
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    const v2, 0x7f120334

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_12
    const/4 v1, 0x0

    .line 80
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    .line 81
    aget-object v3, p1, v1

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    const v5, 0x7f12000a

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 82
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->c:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    move/from16 v2, v19

    move-object/from16 v5, v24

    const v3, 0x7f12000a

    const/16 v25, 0x1

    goto :goto_14

    :cond_1f
    move/from16 v2, v19

    move-object/from16 v5, v24

    const v3, 0x7f12000a

    goto :goto_14

    :cond_20
    move/from16 v23, v2

    move-wide/from16 v2, v20

    move-object/from16 v20, v5

    move-object/from16 v21, v7

    move-object/from16 v5, v24

    move/from16 v7, v25

    goto/16 :goto_c

    :cond_21
    :goto_13
    move-object/from16 v24, v5

    move/from16 v25, v7

    const v3, 0x7f12000a

    move/from16 v2, v19

    move-object/from16 v7, v21

    move-object/from16 v5, v24

    :goto_14
    if-eqz v25, :cond_22

    goto :goto_15

    :cond_22
    add-int/lit8 v4, v4, 0x1

    move-object v3, v7

    move-object/from16 v1, v22

    move/from16 v7, v25

    const/4 v8, 0x1

    goto/16 :goto_a

    :cond_23
    :goto_15
    const/4 v1, 0x0

    .line 83
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    .line 84
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    .line 85
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    .line 86
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    .line 87
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v1, :cond_24

    .line 88
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1, v8, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "unknown"

    .line 90
    invoke-virtual {v1, v14, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 91
    invoke-virtual {v1, v13, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 92
    invoke-virtual {v1, v11, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 93
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_24
    return-object v12

    nop

    :sswitch_data_0
    .sparse-switch
        0x8e6 -> :sswitch_4
        0x109a1 -> :sswitch_3
        0x134cf -> :sswitch_2
        0x2246b5 -> :sswitch_1
        0x2b01dfda -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x3f
        0x4
        0x0
        0x4
        0x0
        0x0
    .end array-data
.end method

.method protected b(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->getProgress()I

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method protected varargs c([Ljava/lang/String;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 2
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    const v4, 0x7f12038d

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, v1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "..."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/b/l;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/b/l;->b(Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v3, 0x7f120390

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/l$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/r1/b/l$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/b/l;)V

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->b:Landroid/content/Context;

    const/high16 v2, 0x1040000

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/l$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/b/l$b;-><init>(Lcom/e39/ak/e39ibus/app/r1/b/l;)V

    const/4 v3, -0x2

    invoke-virtual {v0, v3, v1, v2}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/l;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/b/l;->c([Ljava/lang/String;)V

    return-void
.end method

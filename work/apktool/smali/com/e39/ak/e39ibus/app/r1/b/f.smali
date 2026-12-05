.class public Lcom/e39/ak/e39ibus/app/r1/b/f;
.super Landroid/os/AsyncTask;
.source "DeleteFaultsAllECUs.java"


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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    .line 3
    new-instance p1, Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    .line 4
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->c:Lcom/e39/ak/e39ibus/app/e1;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Ljava/lang/String;
    .locals 29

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

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, -0x1

    sparse-switch v4, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v4, "LCM/LSZ"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v8, 0x4

    goto :goto_0

    :sswitch_1
    const-string v4, "IHKA"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v8, 0x3

    goto :goto_0

    :sswitch_2
    const-string v4, "PDC"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v8, 0x2

    goto :goto_0

    :sswitch_3
    const-string v4, "DSP"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    const/4 v8, 0x1

    goto :goto_0

    :sswitch_4
    const-string v4, "GM"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    :cond_4
    const/4 v8, 0x0

    :goto_0
    packed-switch v8, :pswitch_data_0

    goto :goto_1

    .line 4
    :pswitch_0
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    const/16 v3, 0xc

    goto :goto_2

    .line 5
    :pswitch_1
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    goto :goto_1

    .line 6
    :pswitch_2
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    const/4 v3, 0x2

    goto :goto_2

    .line 7
    :pswitch_3
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    goto :goto_1

    .line 8
    :pswitch_4
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    :goto_1
    const/4 v3, 0x1

    .line 9
    :goto_2
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v4, :cond_5

    const/4 v3, 0x1

    .line 10
    :cond_5
    sget-object v4, Lcom/e39/ak/e39ibus/app/r1/b/g;->a:[Lcom/e39/ak/e39ibus/app/r1/b/g;

    .line 11
    aget-object v8, p1, v2

    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    const v10, 0x7f12000a

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, ""

    if-nez v8, :cond_7

    .line 12
    array-length v8, v4

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v8, :cond_b

    aget-object v12, v4, v11

    .line 13
    aget-object v13, p1, v2

    iget-object v14, v12, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 14
    iget v8, v12, Lcom/e39/ak/e39ibus/app/r1/b/g;->d:I

    aput v8, v1, v6

    .line 15
    iget-object v8, v12, Lcom/e39/ak/e39ibus/app/r1/b/g;->c:Ljava/lang/String;

    goto :goto_7

    :cond_6
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 16
    :cond_7
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    invoke-static {v3}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v8, "AvailableECUs"

    .line 17
    invoke-interface {v3, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 18
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a

    const-string v8, ";"

    .line 19
    invoke-virtual {v3, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 20
    array-length v8, v3

    if-lez v8, :cond_a

    .line 21
    array-length v4, v3

    new-array v4, v4, [Lcom/e39/ak/e39ibus/app/r1/b/g;

    const/4 v8, 0x0

    .line 22
    :goto_4
    array-length v11, v3

    if-ge v8, v11, :cond_a

    .line 23
    sget-object v11, Lcom/e39/ak/e39ibus/app/r1/b/g;->a:[Lcom/e39/ak/e39ibus/app/r1/b/g;

    array-length v12, v11

    const/4 v13, 0x0

    :goto_5
    if-ge v13, v12, :cond_9

    aget-object v14, v11, v13

    .line 24
    aget-object v15, v3, v8

    iget-object v6, v14, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {v15, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 25
    aput-object v14, v4, v8

    goto :goto_6

    :cond_8
    add-int/lit8 v13, v13, 0x1

    const/4 v6, 0x2

    goto :goto_5

    :cond_9
    :goto_6
    add-int/lit8 v8, v8, 0x1

    const/4 v6, 0x2

    goto :goto_4

    .line 26
    :cond_a
    array-length v3, v4

    :cond_b
    move-object v8, v9

    .line 27
    :goto_7
    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    add-int/lit8 v11, v3, -0x1

    add-int/2addr v11, v7

    invoke-virtual {v6, v11}, Landroid/app/ProgressDialog;->setMax(I)V

    const/4 v6, 0x1

    const/4 v11, 0x0

    :goto_8
    const-string v12, "ibus_job_args"

    const-string v13, "ibus_job_name"

    const-string v14, "ibus_job_sgbd"

    const-string v15, "ibus_app_job"

    const-string v10, "custom_action"

    const-string v2, "de.holeschak.bmw_deep_obd.Action.Command"

    if-gt v6, v3, :cond_1e

    .line 28
    invoke-virtual/range {p0 .. p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v17

    if-eqz v17, :cond_c

    goto/16 :goto_12

    :cond_c
    aput v6, v1, v5

    .line 29
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v5

    const-wide/16 v18, 0x0

    .line 30
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    const/16 v20, 0x5

    const/16 v16, 0x0

    .line 31
    aget-object v7, p1, v16

    move-object/from16 v21, v1

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    move-object/from16 v22, v8

    const v8, 0x7f12000a

    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v1, 0x2

    new-array v7, v1, [Ljava/lang/String;

    .line 32
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v16

    add-int/lit8 v8, v6, -0x1

    aget-object v8, v4, v8

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    const/4 v1, 0x1

    aput-object v8, v7, v1

    invoke-virtual {v0, v7}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    goto :goto_9

    :cond_d
    const/4 v1, 0x1

    new-array v7, v1, [Ljava/lang/String;

    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x0

    aput-object v1, v7, v8

    invoke-virtual {v0, v7}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    :goto_9
    move-wide/from16 v7, v18

    move-object/from16 v18, v22

    const/4 v1, 0x0

    .line 34
    :goto_a
    sget-boolean v19, Lcom/e39/ak/e39ibus/app/r1/c;->d0:Z

    if-eqz v19, :cond_1b

    .line 35
    invoke-virtual/range {p0 .. p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v19

    if-eqz v19, :cond_e

    goto/16 :goto_10

    :cond_e
    const-wide/16 v22, 0x3e8

    add-long v22, v7, v22

    .line 36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v24

    cmp-long v19, v22, v24

    if-gtz v19, :cond_17

    .line 37
    sget-boolean v19, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v19, :cond_12

    const/16 v19, 0x1

    .line 38
    sput-boolean v19, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    const/4 v7, 0x0

    .line 39
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    .line 40
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    .line 41
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    .line 42
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    if-nez v1, :cond_10

    .line 43
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 44
    invoke-virtual {v8, v10, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move/from16 v19, v11

    .line 45
    aget-object v11, p1, v7

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    move-object/from16 v22, v9

    const v9, 0x7f12000a

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f

    add-int/lit8 v7, v6, -0x1

    .line 46
    aget-object v7, v4, v7

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/r1/b/g;->c:Ljava/lang/String;

    const/16 v20, 0x7

    goto :goto_b

    :cond_f
    move-object/from16 v7, v18

    :goto_b
    const/4 v9, 0x1

    .line 47
    sput-boolean v9, Lcom/e39/ak/e39ibus/app/h1;->e:Z

    .line 48
    sput-object v7, Lcom/e39/ak/e39ibus/app/h1;->f:Ljava/lang/String;

    const-string v9, "fs_loeschen"

    .line 49
    sput-object v9, Lcom/e39/ak/e39ibus/app/h1;->g:Ljava/lang/String;

    .line 50
    invoke-virtual {v8, v14, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 51
    invoke-virtual {v8, v13, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v9, "0"

    .line 52
    invoke-virtual {v8, v12, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 53
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    invoke-virtual {v9, v8}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    move-object v8, v7

    goto :goto_c

    :cond_10
    move-object/from16 v22, v9

    move/from16 v19, v11

    move-object/from16 v8, v18

    .line 54
    :goto_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    .line 55
    :cond_11
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/h1;->e:Z

    if-eqz v7, :cond_16

    const-wide/16 v25, 0x1770

    add-long v25, v23, v25

    .line 56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v27

    cmp-long v7, v25, v27

    if-gtz v7, :cond_11

    goto :goto_d

    :cond_12
    move-object/from16 v22, v9

    move/from16 v19, v11

    const/4 v9, 0x1

    if-ne v6, v3, :cond_13

    .line 57
    sput-boolean v9, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    .line 58
    :cond_13
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " <= "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " count "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v7, 0x0

    .line 59
    invoke-static {v5, v7}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    .line 61
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->l0:Z

    .line 62
    :cond_14
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/r1/c;->l0:Z

    if-nez v7, :cond_15

    const-wide/16 v7, 0x12c

    add-long v7, v23, v7

    .line 63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v25

    cmp-long v9, v7, v25

    if-gtz v9, :cond_14

    :cond_15
    move-object/from16 v8, v18

    :cond_16
    :goto_d
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v18, v8

    move/from16 v9, v20

    move-wide/from16 v7, v23

    goto :goto_e

    :cond_17
    move-object/from16 v22, v9

    move/from16 v19, v11

    move/from16 v9, v20

    :goto_e
    if-ne v1, v9, :cond_1a

    .line 64
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->g0()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 65
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v1, :cond_18

    .line 66
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    const v5, 0x7f120331

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_f

    .line 67
    :cond_18
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    const v5, 0x7f120335

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_f

    .line 68
    :cond_19
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    const v5, 0x7f120334

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_f
    const/4 v5, 0x0

    .line 69
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    .line 70
    aget-object v7, p1, v5

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    const v11, 0x7f12000a

    invoke-virtual {v5, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1c

    .line 71
    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->c:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v5, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    move-object/from16 v8, v18

    const/16 v19, 0x1

    goto :goto_11

    :cond_1a
    move/from16 v20, v9

    move/from16 v11, v19

    move-object/from16 v9, v22

    goto/16 :goto_a

    :cond_1b
    :goto_10
    move-object/from16 v22, v9

    move/from16 v19, v11

    const v11, 0x7f12000a

    :cond_1c
    move-object/from16 v8, v18

    :goto_11
    if-eqz v19, :cond_1d

    goto :goto_13

    :cond_1d
    add-int/lit8 v6, v6, 0x1

    move/from16 v11, v19

    move-object/from16 v1, v21

    move-object/from16 v9, v22

    const/4 v2, 0x0

    const/4 v5, 0x4

    const/4 v7, 0x1

    const v10, 0x7f12000a

    goto/16 :goto_8

    :cond_1e
    :goto_12
    move-object/from16 v22, v9

    :goto_13
    const/4 v1, 0x0

    .line 72
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->g0:Z

    .line 73
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->k0:Z

    .line 74
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->j0:Z

    .line 75
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->i0:Z

    .line 76
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v1, :cond_1f

    .line 77
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 78
    invoke-virtual {v1, v10, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "unknown"

    .line 79
    invoke-virtual {v1, v14, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    invoke-virtual {v1, v13, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    invoke-virtual {v1, v12, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_1f
    return-object v22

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
        0x5
        0x0
        0x0
    .end array-data
.end method

.method protected b(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->getProgress()I

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method protected varargs c([Ljava/lang/String;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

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
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    const v4, 0x7f1200e0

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

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/b/f;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/b/f;->b(Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v3, 0x7f1200e0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/f$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/r1/b/f$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/b/f;)V

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->b:Landroid/content/Context;

    const/high16 v2, 0x1040000

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/f$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/r1/b/f$b;-><init>(Lcom/e39/ak/e39ibus/app/r1/b/f;)V

    const/4 v3, -0x2

    invoke-virtual {v0, v3, v1, v2}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/b/f;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/r1/b/f;->c([Ljava/lang/String;)V

    return-void
.end method

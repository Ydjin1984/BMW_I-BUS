.class public Lcom/e39/ak/e39ibus/app/t1/b;
.super Landroid/os/AsyncTask;
.source "V7FirmwareUpdate.java"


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


# static fields
.field public static a:Ljava/lang/String; = ""

.field public static b:[B

.field public static c:Z

.field public static d:Z

.field public static e:B


# instance fields
.field private f:Landroid/content/Context;

.field private g:Landroid/app/ProgressDialog;

.field h:Z

.field i:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x5

    new-array v0, v0, [B

    .line 1
    fill-array-data v0, :array_0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/b;->b:[B

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/b;->c:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    const/4 v0, -0x1

    .line 4
    sput-byte v0, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    return-void

    nop

    :array_0
    .array-data 1
        -0x56t
        0x3t
        -0x55t
        -0x1t
        -0x3t
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->h:Z

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->i:Z

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    .line 5
    new-instance p1, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    .line 6
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->h:Z

    .line 7
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/t1/b;->i:Z

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 1
    aget-object p1, p1, v0

    .line 2
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/t1/b;->d(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 3
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 4
    :goto_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected b(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->getProgress()I

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 3
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->h:Z

    if-eqz v0, :cond_0

    .line 4
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    const-string v0, "Wrong file!"

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_1

    .line 5
    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 6
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    const v1, 0x7f120124

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "Telegram Errors"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "Checksum Errors"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 9
    :cond_1
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    const v1, 0x7f120122

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 10
    :goto_0
    :try_start_0
    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->i:Z

    if-eqz p1, :cond_2

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 12
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method protected varargs c([Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setProgress(I)V

    return-void
.end method

.method public d(Ljava/lang/String;)Z
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    .line 1
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    const/16 v3, 0x87

    new-array v3, v3, [I

    const/16 v4, 0xab

    const/4 v5, 0x0

    aput v4, v3, v5

    const/16 v4, 0xaa

    const/4 v6, 0x2

    aput v4, v3, v6

    const/16 v4, 0xf0

    const/4 v7, 0x3

    aput v4, v3, v7

    .line 2
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 v8, -0xa

    .line 3
    sput-byte v8, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-string v11, "V7 command"

    const-string v12, "set DTR"

    .line 5
    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 7
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    .line 9
    :goto_0
    sget-byte v13, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    const/4 v14, -0x1

    if-eq v13, v14, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    const-wide/16 v17, 0x1f4

    add-long v17, v11, v17

    cmp-long v13, v15, v17

    if-gez v13, :cond_0

    goto :goto_0

    .line 10
    :cond_0
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "elapsed time "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    sub-long/2addr v15, v11

    invoke-static/range {v15 .. v16}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "V7Flash"

    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    sget-byte v11, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    if-eq v11, v14, :cond_1

    .line 12
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    const-string v1, "no bootloader message"

    .line 13
    invoke-static {v12, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    .line 14
    :cond_1
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 15
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 16
    iget-object v11, v0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    invoke-virtual {v11, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    const/4 v1, 0x0

    const/4 v11, 0x0

    .line 17
    :goto_1
    invoke-virtual {v4}, Ljava/io/FileInputStream;->read()I

    move-result v13

    const/16 v14, 0x80

    if-ltz v13, :cond_3

    if-lt v1, v14, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x3

    goto/16 :goto_7

    :cond_3
    :goto_2
    add-int/lit8 v15, v1, 0x5

    .line 18
    aput v15, v3, v2

    const/4 v15, 0x4

    shr-int/lit8 v16, v11, 0x8

    .line 19
    aput v16, v3, v15

    and-int/lit16 v15, v11, 0xff

    const/16 v16, 0x5

    .line 20
    aput v15, v3, v16

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_3
    add-int/lit8 v2, v1, 0x6

    if-ge v15, v2, :cond_4

    .line 21
    aget v2, v3, v15

    xor-int v2, v16, v2

    int-to-byte v2, v2

    add-int/lit8 v15, v15, 0x1

    move/from16 v16, v2

    const/4 v2, 0x1

    goto :goto_3

    .line 22
    :cond_4
    aput v16, v3, v2

    if-ge v1, v14, :cond_5

    add-int/lit8 v1, v1, 0x7

    .line 23
    invoke-static {v3, v5, v1}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v3

    .line 24
    :cond_5
    sput-byte v8, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    .line 25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 26
    invoke-static {v3, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v18, 0x12c

    .line 27
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    const-wide/16 v22, 0x3e8

    add-long v22, v1, v22

    const-string v8, ", compl time "

    cmp-long v24, v20, v22

    if-gez v24, :cond_a

    .line 28
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    add-long v22, v1, v18

    cmp-long v24, v20, v22

    if-lez v24, :cond_6

    .line 29
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "no response, send again, elapsed time "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    sub-long v22, v22, v1

    invoke-static/range {v22 .. v23}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    sub-long v14, v22, v9

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    invoke-static {v3, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v6, 0x12c

    add-long v18, v18, v6

    goto :goto_5

    :cond_6
    const-wide/16 v6, 0x12c

    .line 31
    :goto_5
    sget-byte v14, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    if-eqz v14, :cond_a

    const/4 v15, 0x3

    if-ne v14, v15, :cond_7

    .line 32
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "continuation error: new address was smaller or equal than previous address, elapsed time "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v1

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v9

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_7
    const/4 v15, 0x2

    if-ne v14, v15, :cond_8

    .line 33
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "address too high (firmware too big for MC), elapsed time "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v18, v18, v1

    invoke-static/range {v18 .. v19}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v14, v18, v9

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_8
    const/16 v15, -0xa

    if-eq v14, v15, :cond_9

    .line 34
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "flash error, send again, elapsed time "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v18, v18, v1

    invoke-static/range {v18 .. v19}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v14, v18, v9

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_9
    const/4 v6, 0x2

    const/4 v7, 0x3

    const/16 v8, -0xa

    goto/16 :goto_4

    .line 35
    :cond_a
    :goto_6
    sget-byte v6, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    if-nez v6, :cond_b

    .line 36
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "flash ok, elapsed time"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v1

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v9

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    :cond_b
    sget-byte v1, Lcom/e39/ak/e39ibus/app/t1/b;->e:B

    const/4 v2, 0x3

    if-eqz v1, :cond_c

    if-eq v1, v2, :cond_c

    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flash aborted, flash time "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v9

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    return v5

    :cond_c
    add-int/lit16 v11, v11, 0x80

    const/4 v1, 0x1

    new-array v6, v1, [Ljava/lang/String;

    .line 40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v5

    invoke-virtual {v0, v6}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    const/4 v1, 0x0

    :goto_7
    add-int/lit8 v6, v1, 0x1

    add-int/lit8 v1, v1, 0x6

    int-to-byte v7, v13

    .line 41
    aput v7, v3, v1

    if-gez v13, :cond_d

    .line 42
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 43
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flash success, flash time "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v9

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    return v1

    :cond_d
    move v1, v6

    const/4 v2, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/16 v8, -0xa

    goto/16 :goto_1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/t1/b;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/t1/b;->b(Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120123

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/b;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12011f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/b;->g:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/t1/b;->c([Ljava/lang/String;)V

    return-void
.end method

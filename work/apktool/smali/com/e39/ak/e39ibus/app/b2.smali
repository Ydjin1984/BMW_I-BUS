.class public Lcom/e39/ak/e39ibus/app/b2;
.super Ljava/lang/Object;
.source "MIDRequests.java"


# static fields
.field public static a:Ljava/util/Timer; = null

.field static b:Z = false

.field static c:Z = false

.field static d:I = 0x0

.field static e:Z = false

.field static f:Ljava/util/TimerTask; = null

.field static g:Z = false

.field static h:Z = false

.field static i:Ljava/lang/String; = "00:00"

.field static j:Ljava/lang/String; = "00:00"

.field static k:Z = false

.field static l:I

.field static m:J

.field static n:Landroid/os/CountDownTimer;


# instance fields
.field o:I

.field p:Z

.field q:[Ljava/lang/String;

.field r:Ljava/lang/String;

.field s:I

.field t:Z

.field u:Z

.field v:Z

.field w:Z

.field x:Z

.field y:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/b2$a;

    const-wide/16 v1, 0x64

    invoke-direct {v0, v1, v2, v1, v2}, Lcom/e39/ak/e39ibus/app/b2$a;-><init>(JJ)V

    sput-object v0, Lcom/e39/ak/e39ibus/app/b2;->n:Landroid/os/CountDownTimer;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b2;->o:I

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->p:Z

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    .line 4
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b2;->q:[Ljava/lang/String;

    const-string v1, ""

    .line 5
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b2;->r:Ljava/lang/String;

    .line 6
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b2;->s:I

    return-void
.end method

.method static b(I)V
    .locals 5

    const/4 v0, 0x6

    new-array v0, v0, [I

    const/16 v1, 0xc0

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x4

    aput v3, v0, v1

    const/4 v4, 0x2

    aput p0, v0, v4

    const/4 p0, 0x3

    const/16 v4, 0x22

    aput v4, v0, p0

    aput v2, v0, v3

    const/4 p0, 0x5

    aput v2, v0, p0

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p0

    invoke-static {p0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/e39/ak/e39ibus/app/b2;->m:J

    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    const/4 v1, 0x0

    .line 2
    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xc0
        0x4
        0xbf
        0x2
        0x1
        0x78
    .end array-data
.end method

.method public c([ILjava/lang/String;)Ljava/lang/String;
    .locals 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    array-length v2, p1

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ge v1, v2, :cond_1

    .line 2
    aget v2, p1, v1

    if-ne v2, v3, :cond_0

    add-int/2addr v1, v4

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0xd

    const/4 v2, 0x0

    .line 3
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Consumption1"

    .line 4
    invoke-static {p2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "[^\\d.+-]"

    const-string v8, ""

    const/16 v9, 0x10

    if-eqz v6, :cond_3

    add-int/lit8 v6, v1, 0x3

    move v10, v1

    :goto_2
    if-gt v10, v6, :cond_2

    .line 5
    :try_start_0
    aget v11, p1, v10

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v11

    int-to-char v11, v11

    .line 6
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v11

    .line 7
    invoke-virtual {v11}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 8
    :cond_2
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/e39/ak/e39ibus/app/o1;->C:Ljava/lang/String;

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->t:Z

    :cond_3
    const-string v6, "Consumption2"

    .line 10
    invoke-static {p2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    add-int/lit8 v6, v1, 0x3

    move v10, v1

    :goto_4
    if-gt v10, v6, :cond_4

    .line 11
    :try_start_1
    aget v11, p1, v10

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v11

    int-to-char v11, v11

    .line 12
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    move-exception v11

    .line 13
    invoke-virtual {v11}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 14
    :cond_4
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/e39/ak/e39ibus/app/o1;->D:Ljava/lang/String;

    .line 15
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->u:Z

    :cond_5
    const-string v6, "Range"

    .line 16
    invoke-static {p2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    add-int/lit8 v6, v1, 0x2

    move v10, v1

    :goto_6
    if-gt v10, v6, :cond_6

    .line 17
    :try_start_2
    aget v11, p1, v10

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v11

    int-to-char v11, v11

    .line 18
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_7

    :catch_2
    move-exception v11

    .line 19
    invoke-virtual {v11}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    :goto_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 20
    :cond_6
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/e39/ak/e39ibus/app/o1;->F:Ljava/lang/String;

    .line 21
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->v:Z

    :cond_7
    const-string v6, "AVGSpeed"

    .line 22
    invoke-static {p2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    add-int/lit8 v6, v1, 0x3

    move v10, v1

    :goto_8
    if-gt v10, v6, :cond_8

    .line 23
    :try_start_3
    aget v11, p1, v10

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v11

    int-to-char v11, v11

    .line 24
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_9

    :catch_3
    move-exception v11

    .line 25
    invoke-virtual {v11}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    :goto_9
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    .line 26
    :cond_8
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/e39/ak/e39ibus/app/o1;->E:Ljava/lang/String;

    .line 27
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->w:Z

    :cond_9
    const-string v0, "Timer1"

    .line 28
    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "Timer2"

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    :cond_a
    if-nez v2, :cond_b

    const/16 v1, 0xe

    .line 29
    :cond_b
    aget p2, p1, v3

    const/16 v0, 0x24

    if-ne p2, v0, :cond_c

    .line 30
    array-length p2, p1

    add-int/lit8 v1, p2, -0x8

    .line 31
    :cond_c
    array-length p2, p1

    sub-int/2addr p2, v4

    :goto_a
    if-gt v1, p2, :cond_d

    .line 32
    :try_start_4
    aget v0, p1, v1

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    int-to-char v0, v0

    .line 33
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_b

    :catch_4
    move-exception v0

    .line 34
    invoke-virtual {v0}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    :goto_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 35
    :cond_d
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "[^\\d.+:-]"

    invoke-virtual {p1, p2, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 36
    sget-object p2, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-string v0, "en"

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_e

    const-string p2, "."

    const-string v0, ","

    .line 37
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_e
    return-object p1
.end method

.method d(I)V
    .locals 11

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->e:Z

    const/16 v1, 0x8

    const/4 v2, 0x2

    const/4 v3, 0x4

    if-nez v0, :cond_0

    new-array v0, v1, [I

    .line 2
    fill-array-data v0, :array_0

    goto :goto_0

    :cond_0
    new-array v0, v1, [I

    .line 3
    fill-array-data v0, :array_1

    .line 4
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->b:Z

    if-eqz v1, :cond_1

    aput v2, v0, v3

    .line 5
    :cond_1
    :goto_0
    iget v1, p0, Lcom/e39/ak/e39ibus/app/b2;->o:I

    const/4 v4, 0x7

    const/16 v5, 0x80

    const/16 v6, 0xb

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-ne v1, v9, :cond_5

    .line 6
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    if-nez v1, :cond_4

    if-eq p1, v6, :cond_3

    .line 7
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v1, v9, :cond_2

    if-eq v1, v8, :cond_2

    goto :goto_1

    .line 8
    :cond_2
    aput v4, v0, v3

    goto/16 :goto_8

    .line 9
    :cond_3
    :goto_1
    aput v5, v0, v2

    .line 10
    aput v2, v0, v3

    goto/16 :goto_8

    .line 11
    :cond_4
    aput v5, v0, v2

    .line 12
    aput v8, v0, v3

    goto/16 :goto_8

    :cond_5
    if-ne v1, v2, :cond_a

    .line 13
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    if-nez v1, :cond_8

    if-eq p1, v6, :cond_7

    .line 14
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v1, v9, :cond_6

    if-eq v1, v8, :cond_6

    goto :goto_2

    .line 15
    :cond_6
    aput v4, v0, v3

    goto/16 :goto_8

    .line 16
    :cond_7
    :goto_2
    aput v5, v0, v2

    .line 17
    aput v2, v0, v3

    goto/16 :goto_8

    .line 18
    :cond_8
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v1, v9, :cond_9

    if-eq v1, v8, :cond_9

    .line 19
    aput v3, v0, v3

    goto :goto_3

    .line 20
    :cond_9
    aput v8, v0, v3

    .line 21
    :goto_3
    aput v5, v0, v2

    goto/16 :goto_8

    :cond_a
    const/16 v5, 0xf

    const/4 v10, 0x5

    if-ne v1, v5, :cond_11

    .line 22
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    const/16 v5, 0x9

    if-nez v1, :cond_10

    if-ne p1, v6, :cond_d

    .line 23
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v1, v9, :cond_c

    if-ne v1, v8, :cond_b

    goto :goto_4

    .line 24
    :cond_b
    aput v7, v0, v10

    .line 25
    aput v2, v0, v3

    goto :goto_8

    .line 26
    :cond_c
    :goto_4
    aput v5, v0, v3

    goto :goto_8

    .line 27
    :cond_d
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v1, v9, :cond_f

    if-ne v1, v8, :cond_e

    goto :goto_5

    .line 28
    :cond_e
    aput v2, v0, v3

    goto :goto_8

    .line 29
    :cond_f
    :goto_5
    aput v4, v0, v3

    goto :goto_8

    .line 30
    :cond_10
    aput v7, v0, v10

    .line 31
    aput v5, v0, v3

    goto :goto_8

    :cond_11
    const/16 v5, 0x10

    if-ne v1, v5, :cond_18

    .line 32
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    const/16 v5, 0xc

    if-nez v1, :cond_17

    if-ne p1, v6, :cond_14

    .line 33
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v1, v9, :cond_13

    if-ne v1, v8, :cond_12

    goto :goto_6

    .line 34
    :cond_12
    aput v7, v0, v10

    .line 35
    aput v2, v0, v3

    goto :goto_8

    .line 36
    :cond_13
    :goto_6
    aput v5, v0, v3

    goto :goto_8

    .line 37
    :cond_14
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eq v1, v9, :cond_16

    if-ne v1, v8, :cond_15

    goto :goto_7

    .line 38
    :cond_15
    aput v2, v0, v3

    goto :goto_8

    .line 39
    :cond_16
    :goto_7
    aput v4, v0, v3

    goto :goto_8

    .line 40
    :cond_17
    aput v5, v0, v3

    .line 41
    aput v7, v0, v10

    :cond_18
    :goto_8
    if-ne p1, v6, :cond_19

    .line 42
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    xor-int/2addr v1, v9

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    :cond_19
    const/4 v1, 0x6

    .line 43
    aput p1, v0, v1

    .line 44
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v7}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v2, 0x12c

    .line 45
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_9

    :catch_0
    move-exception p1

    .line 46
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 47
    :goto_9
    aget p1, v0, v1

    add-int/lit8 p1, p1, 0x40

    aput p1, v0, v1

    aput p1, v0, v1

    .line 48
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v7}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void

    nop

    :array_0
    .array-data 4
        0xc0
        0x6
        0x5b
        0x31
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0xc0
        0x6
        0x80
        0x31
        0x1
        0x20
        0x0
        0x0
    .end array-data
.end method

.method public e(IZ)[I
    .locals 4

    const/16 v0, 0xb

    if-ne p1, v0, :cond_0

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    .line 2
    :cond_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->e:Z

    const/16 v1, 0x8

    if-nez v0, :cond_1

    new-array v0, v1, [I

    .line 3
    fill-array-data v0, :array_0

    goto :goto_0

    :cond_1
    new-array v0, v1, [I

    .line 4
    fill-array-data v0, :array_1

    .line 5
    :goto_0
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/b2;->c:Z

    const/4 v3, 0x4

    if-eqz v2, :cond_2

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    if-eqz v2, :cond_2

    .line 6
    aput v1, v0, v3

    .line 7
    :cond_2
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->g:Z

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    if-eqz v1, :cond_3

    const/16 v1, 0x9

    .line 8
    aput v1, v0, v3

    .line 9
    :cond_3
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->h:Z

    if-eqz v1, :cond_4

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    if-eqz v1, :cond_4

    const/16 v1, 0xc

    .line 10
    aput v1, v0, v3

    :cond_4
    const/4 v1, 0x6

    .line 11
    aput p1, v0, v1

    if-eqz p2, :cond_5

    .line 12
    aget p1, v0, v1

    add-int/lit8 p1, p1, 0x40

    aput p1, v0, v1

    aput p1, v0, v1

    .line 13
    :cond_5
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    return-object p1

    :array_0
    .array-data 4
        0xc0
        0x6
        0x5b
        0x31
        0x7
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0xc0
        0x6
        0x80
        0x31
        0x1
        0x20
        0x0
        0x0
    .end array-data
.end method

.method public f()V
    .locals 2

    const/16 v0, 0xb

    const/4 v1, 0x0

    .line 1
    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public g()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->w:Z

    const/4 v0, 0x6

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public h()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->t:Z

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v1

    invoke-static {v1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public i()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->u:Z

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method public j()V
    .locals 2

    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 1
    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method k()[I
    .locals 1

    const/4 v0, 0x0

    .line 1
    sput v0, Lcom/e39/ak/e39ibus/app/b2;->d:I

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->b:Z

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 3
    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 4
        0xc0
        0x6
        0xff
        0x20
        0x10
        0xe0
        0xc0
        0x29
    .end array-data
.end method

.method l()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->v:Z

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

.method m()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->x:Z

    const/4 v0, 0x4

    .line 2
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    return-void
.end method

.method n()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->y:Z

    const/4 v0, 0x5

    .line 2
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/b2;->d(I)V

    return-void
.end method

.method o()[I
    .locals 2

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    const/4 v1, 0x1

    .line 2
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->b:Z

    .line 3
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    return-object v0

    nop

    :array_0
    .array-data 4
        0xc0
        0x6
        0xff
        0x20
        0x8
        0xe0
        0xc0
        0x0
    .end array-data
.end method

.method public p(Ljava/lang/String;)V
    .locals 7

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->k()[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v2, 0x190

    .line 2
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x1

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->c:Z

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->j()V

    .line 6
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v4

    .line 7
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 8
    :goto_1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->f()V

    .line 9
    :try_start_2
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v4

    .line 10
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 11
    :goto_2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    .line 12
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x64

    const/16 v6, 0x9

    if-le v4, v5, :cond_1

    .line 13
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_0

    .line 14
    :try_start_3
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v4

    .line 15
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 16
    :goto_3
    invoke-virtual {p0, v6, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v4

    invoke-static {v4, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 17
    :try_start_4
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v2

    .line 18
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 19
    :goto_4
    invoke-virtual {p0, v6, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v2

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_7

    .line 20
    :cond_0
    :try_start_5
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception v5

    .line 21
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_5
    sub-int/2addr v4, v0

    .line 22
    invoke-virtual {p0, v4, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v5

    invoke-static {v5, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 23
    :try_start_6
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_6

    :catch_6
    move-exception v2

    .line 24
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 25
    :goto_6
    invoke-virtual {p0, v4, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v2

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 26
    :cond_1
    :goto_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0xa

    const-wide/16 v4, 0x12c

    if-le v2, v3, :cond_3

    .line 27
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_2

    .line 28
    :try_start_7
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_8

    :catch_7
    move-exception v2

    .line 29
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 30
    :goto_8
    invoke-virtual {p0, v6, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v2

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 31
    :try_start_8
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_9

    :catch_8
    move-exception v2

    .line 32
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 33
    :goto_9
    invoke-virtual {p0, v6, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v2

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_c

    .line 34
    :cond_2
    :try_start_9
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_a

    :catch_9
    move-exception v3

    .line 35
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_a
    sub-int/2addr v2, v0

    .line 36
    invoke-virtual {p0, v2, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v3

    invoke-static {v3, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 37
    :try_start_a
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_a

    goto :goto_b

    :catch_a
    move-exception v3

    .line 38
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 39
    :goto_b
    invoke-virtual {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v2

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 40
    :cond_3
    :goto_c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_4

    .line 41
    :try_start_b
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_b

    goto :goto_d

    :catch_b
    move-exception p1

    .line 42
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 43
    :goto_d
    invoke-virtual {p0, v6, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object p1

    invoke-static {p1, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 44
    :try_start_c
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_c} :catch_c

    goto :goto_e

    :catch_c
    move-exception p1

    .line 45
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 46
    :goto_e
    invoke-virtual {p0, v6, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object p1

    invoke-static {p1, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_11

    .line 47
    :cond_4
    :try_start_d
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_d} :catch_d

    goto :goto_f

    :catch_d
    move-exception v2

    .line 48
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_f
    sub-int/2addr p1, v0

    .line 49
    invoke-virtual {p0, p1, v1}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object v2

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 50
    :try_start_e
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_e} :catch_e

    goto :goto_10

    :catch_e
    move-exception v2

    .line 51
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 52
    :goto_10
    invoke-virtual {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object p1

    invoke-static {p1, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 53
    :goto_11
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->f()V

    .line 54
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->k:Z

    .line 55
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/b2;->c:Z

    return-void
.end method

.method q()[I
    .locals 7

    .line 1
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    sput-object v0, Lcom/e39/ak/e39ibus/app/b2;->a:Ljava/util/Timer;

    .line 2
    new-instance v2, Lcom/e39/ak/e39ibus/app/b2$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b2$b;-><init>(Lcom/e39/ak/e39ibus/app/b2;)V

    sput-object v2, Lcom/e39/ak/e39ibus/app/b2;->f:Ljava/util/TimerTask;

    .line 3
    sget-object v1, Lcom/e39/ak/e39ibus/app/b2;->a:Ljava/util/Timer;

    const-wide/16 v3, 0x1f4

    const-wide/16 v5, 0x1388

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->k()[I

    move-result-object v0

    return-object v0
.end method

.method r()V
    .locals 5

    const/4 v0, 0x1

    .line 1
    sput v0, Lcom/e39/ak/e39ibus/app/b2;->d:I

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->a()V

    const-wide/16 v1, 0x12c

    .line 3
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 4
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 5
    :goto_0
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->o()[I

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 6
    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v3

    .line 7
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 8
    :goto_1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->o()[I

    move-result-object v3

    invoke-static {v3, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 9
    :try_start_2
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v1

    .line 10
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 11
    :goto_2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/b2;->b:Z

    return-void
.end method

.method public s()V
    .locals 3

    const/4 v0, 0x0

    .line 1
    sput v0, Lcom/e39/ak/e39ibus/app/b2;->d:I

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->a()V

    const-wide/16 v1, 0x12c

    .line 3
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 4
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 5
    :goto_0
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/b2;->p:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 6
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/b2;->p:Z

    .line 7
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b2;->q()[I

    move-result-object v1

    invoke-static {v1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_0
    return-void
.end method

.method public t()V
    .locals 1

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/b2;->a:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/b2;->a:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b2;->p:Z

    return-void
.end method

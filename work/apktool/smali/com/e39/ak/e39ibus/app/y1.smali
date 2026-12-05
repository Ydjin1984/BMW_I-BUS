.class public Lcom/e39/ak/e39ibus/app/y1;
.super Ljava/lang/Object;
.source "MFLControl.java"


# static fields
.field static a:J


# instance fields
.field b:Z

.field c:Lcom/e39/ak/e39ibus/app/e1;

.field d:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/y1;->b:Z

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1;

    invoke-direct {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/y1;->c:Lcom/e39/ak/e39ibus/app/e1;

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(ILandroid/content/Context;Z)Ljava/lang/String;
    .locals 8

    .line 1
    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 2
    invoke-static {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result p1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const v3, 0x7f1201c4

    .line 3
    invoke-virtual {p2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef5e038230125L    # 3.799693884208116E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p3, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    .line 4
    sget v3, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    const/4 v4, 0x7

    const/4 v5, 0x2

    const/16 v6, 0x57

    if-ne v3, v6, :cond_4

    if-eqz p1, :cond_4

    const/4 v7, 0x5

    if-ne p3, v7, :cond_1

    const/4 v0, 0x2

    goto :goto_1

    :cond_1
    if-ne p3, v5, :cond_2

    goto :goto_1

    :cond_2
    if-ne p3, v4, :cond_3

    const/4 v0, 0x3

    goto :goto_1

    :cond_3
    const/16 v0, 0xa

    if-ne p3, v0, :cond_4

    const/4 v0, 0x7

    goto :goto_1

    :cond_4
    move v0, p3

    :goto_1
    if-eqz p1, :cond_5

    mul-int/lit8 v0, v0, -0x1

    :cond_5
    add-int/2addr v3, v0

    .line 5
    sput v3, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    if-le v3, v6, :cond_6

    .line 6
    sput v6, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    .line 7
    :cond_6
    sget p3, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    if-gez p3, :cond_7

    .line 8
    sput v2, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    :cond_7
    if-eqz p1, :cond_8

    .line 9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const p3, 0x7f1200ca

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide p2, 0x2d5ef5e238230125L    # 3.7996976295491997E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 10
    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const p3, 0x7f1200cb

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide p2, 0x2d5ef5dc38230125L    # 3.7996863935259485E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method b([I)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x3

    .line 1
    aget v1, p1, v0

    const/16 v2, 0x11

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/16 v6, 0x3b

    if-ne v1, v6, :cond_9

    .line 2
    aget v0, p1, v5

    if-ne v0, v4, :cond_0

    const-wide v0, 0x2d5ef70438230125L    # 3.800240704006344E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 4
    :cond_0
    aget v0, p1, v5

    if-ne v0, v2, :cond_1

    const-wide v0, 0x2d5ef70338230125L    # 3.800238831335802E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 6
    :cond_1
    aget v0, p1, v5

    const/16 v1, 0x21

    if-ne v0, v1, :cond_2

    const-wide v0, 0x2d5ef7f738230125L    # 3.80069576294802E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 8
    :cond_2
    aget v0, p1, v5

    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    const-wide v0, 0x2d5ef7e838230125L    # 3.800667672889892E-90

    .line 9
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 10
    :cond_3
    aget v0, p1, v5

    const/16 v1, 0x18

    if-ne v0, v1, :cond_4

    const-wide v0, 0x2d5ef7e338230125L    # 3.8006583095371826E-90

    .line 11
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 12
    :cond_4
    aget v0, p1, v5

    const/16 v1, 0x28

    if-ne v0, v1, :cond_5

    const-wide v0, 0x2d5ef7d738230125L    # 3.80063583749068E-90

    .line 13
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 14
    :cond_5
    aget v0, p1, v5

    const/16 v1, 0x80

    if-ne v0, v1, :cond_6

    const-wide v0, 0x2d5ef7c838230125L    # 3.800607747432552E-90

    .line 15
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 16
    :cond_6
    aget v0, p1, v5

    const/16 v1, 0x40

    if-eq v0, v1, :cond_8

    aget p1, p1, v5

    if-ne p1, v3, :cond_7

    goto :goto_0

    :cond_7
    const-wide v0, 0x2d5ef7c338230125L    # 3.8005983840798425E-90

    .line 17
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    :goto_0
    const-wide v0, 0x2d5ef7c738230125L    # 3.80060587476201E-90

    .line 18
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 19
    :cond_9
    aget v1, p1, v0

    const/16 v6, 0x32

    if-ne v1, v6, :cond_e

    .line 20
    aget v0, p1, v5

    const-wide/16 v3, 0xc8

    if-ne v0, v2, :cond_b

    .line 21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v5, Lcom/e39/ak/e39ibus/app/y1;->a:J

    sub-long/2addr v0, v5

    cmp-long p1, v0, v3

    if-lez p1, :cond_a

    .line 22
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/e39/ak/e39ibus/app/y1;->a:J

    const-wide v0, 0x2d5ef7c238230125L    # 3.8005965114093006E-90

    .line 23
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a
    const-wide v0, 0x2d5ef7b438230125L    # 3.8005702940217143E-90

    .line 24
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 25
    :cond_b
    aget p1, p1, v5

    const/16 v0, 0x10

    if-ne p1, v0, :cond_d

    .line 26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v5, Lcom/e39/ak/e39ibus/app/y1;->a:J

    sub-long/2addr v0, v5

    cmp-long p1, v0, v3

    if-lez p1, :cond_c

    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/e39/ak/e39ibus/app/y1;->a:J

    const-wide v0, 0x2d5ef7b738230125L    # 3.80057591203334E-90

    .line 28
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c
    const-wide v0, 0x2d5ef7ab38230125L    # 3.8005534399868375E-90

    .line 29
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d
    const-wide v0, 0x2d5ef7aa38230125L    # 3.8005515673162956E-90

    .line 30
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 31
    :cond_e
    aget v1, p1, v3

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_10

    .line 32
    aget p1, p1, v0

    if-ne p1, v4, :cond_f

    const/4 p1, 0x6

    new-array p1, p1, [I

    .line 33
    fill-array-data p1, :array_0

    .line 34
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_f
    const-wide v0, 0x2d5ef7a538230125L    # 3.800542203963586E-90

    .line 35
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_10
    const-wide v0, 0x2d5ef7a438230125L    # 3.8005403312930443E-90

    .line 36
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :array_0
    .array-data 4
        0xc8
        0x4
        0xff
        0x2
        0x0
        0x0
    .end array-data
.end method

.method public c(Ljava/lang/String;Lcom/e39/ak/e39ibus/app/x0;)V
    .locals 24

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-wide v2, 0x2d5ef7a738230125L    # 3.80054594930467E-90

    .line 1
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 3
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 4
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v4, 0x7f12022a

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/y1;->b:Z

    const/16 v7, 0x57

    const/4 v8, 0x5

    const/16 v9, 0xa

    const/16 v10, 0x12b

    const v11, 0x7f12022e

    const/4 v6, 0x7

    const/4 v15, 0x2

    const/16 v16, 0x119

    const/16 v17, 0x111

    const/16 v18, 0x12d

    const/16 v19, 0x12e

    const/4 v5, 0x0

    if-eqz v3, :cond_7

    .line 5
    new-instance v3, Landroid/content/Intent;

    const-wide v20, 0x2d5ef7a338230125L    # 3.8005384586225024E-90

    invoke-static/range {v20 .. v21}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v3, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    iget-object v14, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v14

    const-wide v20, 0x2d5ef78b38230125L    # 3.8004935145294974E-90

    .line 7
    invoke-static/range {v20 .. v21}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    const-wide v20, 0x2d5ef78338230125L    # 3.8004785331651624E-90

    .line 8
    invoke-static/range {v20 .. v21}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v20

    .line 9
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v21

    sparse-switch v21, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-wide v22, 0x2d5ef64838230125L    # 3.799888641944471E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_1
    const-wide v22, 0x2d5ef66238230125L    # 3.79993733137856E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_2
    const-wide v22, 0x2d5ef62938230125L    # 3.799830589157673E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_3
    const-wide v22, 0x2d5ef65738230125L    # 3.7999167320025993E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_4
    const-wide v22, 0x2d5ef63738230125L    # 3.7998568065452593E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_5
    const-wide v22, 0x2d5ef67538230125L    # 3.7999729121188556E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_6
    const-wide v22, 0x2d5ef67338230125L    # 3.799969166777772E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_7
    const-wide v22, 0x2d5ef78238230125L    # 3.8004766604946205E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_8
    const-wide v22, 0x2d5ef67938230125L    # 3.799980402801023E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_9
    const-wide v22, 0x2d5ef66e38230125L    # 3.7999598034250625E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_a
    const-wide v22, 0x2d5ef63c38230125L    # 3.7998661698979686E-90

    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_3

    .line 10
    :pswitch_1
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v10, 0x7f1202a0

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v0, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 11
    sget-boolean v10, Lcom/e39/ak/e39ibus/app/f1/a;->t:Z

    if-eqz v10, :cond_5

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    const-wide v10, 0x2d5ef61e38230125L    # 3.7998099897817123E-90

    .line 12
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v20

    .line 13
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v10, 0x7f1201c4

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v10, 0x2d5ef61938230125L    # 3.799800626429003E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v0, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 14
    sget v2, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    if-ne v2, v7, :cond_4

    if-ne v0, v8, :cond_1

    const/4 v6, 0x2

    goto :goto_2

    :cond_1
    if-ne v0, v15, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    if-ne v0, v6, :cond_3

    const/4 v6, 0x3

    goto :goto_2

    :cond_3
    if-ne v0, v9, :cond_4

    goto :goto_2

    :cond_4
    move v6, v0

    .line 15
    :goto_2
    invoke-static {v6, v4}, Lcom/e39/ak/e39ibus/app/f1/a;->b(IZ)[I

    move-result-object v0

    invoke-static {v0, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 16
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->c:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/e1;->a()V

    .line 17
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->c:Lcom/e39/ak/e39ibus/app/e1;

    const/16 v2, 0x32

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v1, v2, v5, v4}, Lcom/e39/ak/e39ibus/app/y1;->a(ILandroid/content/Context;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 18
    :pswitch_2
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v6, 0x7f1202a2

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 19
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/f1/a;->t:Z

    if-eqz v6, :cond_5

    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-wide v6, 0x2d5ef61d38230125L    # 3.7998081171111705E-90

    .line 20
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v20

    .line 21
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v6, 0x7f1201c4

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x2d5ef61c38230125L    # 3.7998062444406286E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 22
    invoke-static {v0, v5}, Lcom/e39/ak/e39ibus/app/f1/a;->b(IZ)[I

    move-result-object v0

    invoke-static {v0, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 23
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->c:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/e1;->a()V

    .line 24
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->c:Lcom/e39/ak/e39ibus/app/e1;

    const/16 v2, 0x33

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v1, v2, v5, v4}, Lcom/e39/ak/e39ibus/app/y1;->a(ILandroid/content/Context;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 25
    :pswitch_3
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v4, 0x7f12022d

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    goto :goto_3

    .line 26
    :pswitch_4
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    goto :goto_3

    .line 27
    :pswitch_5
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v4, 0x7f120217

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    goto :goto_3

    .line 28
    :pswitch_6
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v4, 0x7f120216

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x12c

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    goto :goto_3

    :pswitch_7
    const/16 v0, 0x101

    .line 29
    invoke-virtual {v3, v13, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 30
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v0, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_3

    .line 31
    :pswitch_8
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v4, 0x7f120233

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x100

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    goto :goto_3

    .line 32
    :pswitch_9
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v4, 0x7f120254

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x13c

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    :goto_3
    move-object/from16 v0, v20

    .line 33
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_11

    .line 34
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v13, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 35
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v2, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_7

    :catch_0
    nop

    const-wide v2, 0x2d5ef61b38230125L    # 3.7998043717700867E-90

    .line 36
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 37
    new-instance v0, Landroid/content/Intent;

    const-wide v2, 0x2d5ef6f438230125L    # 3.800210741277674E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 38
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_7

    .line 39
    :cond_6
    invoke-virtual {v14, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_11

    const/high16 v2, 0x10000000

    .line 40
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 41
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_7

    .line 42
    :cond_7
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const-wide v12, 0x2d5ef6d138230125L    # 3.8001451978087083E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioManager;

    if-eqz v3, :cond_10

    const/4 v12, 0x3

    .line 43
    invoke-virtual {v3, v12}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v13

    .line 44
    invoke-virtual {v3, v5}, Landroid/media/AudioManager;->getStreamVolume(I)I

    const-wide v22, 0x2d5ef6cf38230125L    # 3.8001414524676245E-90

    .line 45
    invoke-static/range {v22 .. v23}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    .line 46
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_1

    goto/16 :goto_4

    :sswitch_b
    const-wide v8, 0x2d5ef6a138230125L    # 3.800055309622698E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v6, 0x6

    goto/16 :goto_5

    :sswitch_c
    const-wide v8, 0x2d5ef69538230125L    # 3.8000328375761957E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_5

    :sswitch_d
    const-wide v14, 0x2d5ef57538230125L    # 3.799493508460135E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v6, 0xa

    goto/16 :goto_5

    :sswitch_e
    const-wide v8, 0x2d5ef68e38230125L    # 3.8000197288824025E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v6, 0x8

    goto/16 :goto_5

    :sswitch_f
    const-wide v8, 0x2d5ef68338230125L    # 3.799999129506442E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v6, 0x9

    goto :goto_5

    :sswitch_10
    const-wide v8, 0x2d5ef6c138230125L    # 3.8001152350800383E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v6, 0x2

    goto :goto_5

    :sswitch_11
    const-wide v8, 0x2d5ef6bf38230125L    # 3.8001114897389545E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v6, 0x3

    goto :goto_5

    :sswitch_12
    const-wide v8, 0x2d5ef6ce38230125L    # 3.8001395797970827E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v6, 0x0

    goto :goto_5

    :sswitch_13
    const-wide v8, 0x2d5ef6c538230125L    # 3.8001227257622058E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v6, 0x1

    goto :goto_5

    :sswitch_14
    const-wide v14, 0x2d5ef6ad38230125L    # 3.8000777816692007E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v6, 0x5

    goto :goto_5

    :sswitch_15
    const-wide v8, 0x2d5ef6ba38230125L    # 3.800102126386245E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v6, 0x4

    goto :goto_5

    :cond_8
    :goto_4
    const/4 v6, -0x1

    :goto_5
    const/16 v0, 0x5a

    const/16 v8, 0x59

    packed-switch v6, :pswitch_data_1

    goto/16 :goto_6

    .line 47
    :pswitch_a
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v5, 0x7f1202a0

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 48
    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    sub-int/2addr v13, v4

    const/4 v0, 0x3

    .line 49
    invoke-virtual {v3, v0, v13, v4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const-wide v2, 0x2d5ef53238230125L    # 3.7993680395338294E-90

    .line 50
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_6

    .line 51
    :pswitch_b
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v5, 0x7f1202a2

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 52
    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    add-int/2addr v13, v4

    const/4 v0, 0x3

    .line 53
    invoke-virtual {v3, v0, v13, v4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const-wide v2, 0x2d5ef53338230125L    # 3.7993699122043713E-90

    .line 54
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_6

    .line 55
    :pswitch_c
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v6, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v7, 0x7f120217

    .line 56
    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 57
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-eqz v0, :cond_9

    .line 58
    invoke-virtual/range {p2 .. p2}, Lcom/e39/ak/e39ibus/app/x0;->m()V

    goto/16 :goto_6

    .line 59
    :cond_9
    new-instance v0, Landroid/view/KeyEvent;

    const/16 v2, 0x7e

    invoke-direct {v0, v5, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 60
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 61
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v4, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 62
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    goto/16 :goto_6

    .line 63
    :pswitch_d
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 64
    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 65
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-eqz v0, :cond_a

    .line 66
    invoke-virtual/range {p2 .. p2}, Lcom/e39/ak/e39ibus/app/x0;->f()V

    const-wide v2, 0x2d5ef53038230125L    # 3.7993642941927456E-90

    .line 67
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_6

    .line 68
    :cond_a
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v5, v8}, Landroid/view/KeyEvent;-><init>(II)V

    .line 69
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 70
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v4, v8}, Landroid/view/KeyEvent;-><init>(II)V

    .line 71
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    goto/16 :goto_6

    .line 72
    :pswitch_e
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v7, 0x7f120217

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 73
    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 74
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-eqz v2, :cond_b

    .line 75
    invoke-virtual/range {p2 .. p2}, Lcom/e39/ak/e39ibus/app/x0;->e()V

    const-wide v2, 0x2d5ef53138230125L    # 3.7993661668632875E-90

    .line 76
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_6

    .line 77
    :cond_b
    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v5, v0}, Landroid/view/KeyEvent;-><init>(II)V

    .line 78
    invoke-virtual {v3, v2}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 79
    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v4, v0}, Landroid/view/KeyEvent;-><init>(II)V

    .line 80
    invoke-virtual {v3, v2}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    goto/16 :goto_6

    .line 81
    :pswitch_f
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v6, 0x7f12022d

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 82
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 83
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-eqz v0, :cond_c

    .line 84
    invoke-virtual/range {p2 .. p2}, Lcom/e39/ak/e39ibus/app/x0;->j()V

    const-wide v2, 0x2d5ef53638230125L    # 3.799375530215997E-90

    .line 85
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_6

    .line 86
    :cond_c
    new-instance v0, Landroid/view/KeyEvent;

    const/16 v2, 0x58

    invoke-direct {v0, v5, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 87
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 88
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v4, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 89
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    goto/16 :goto_6

    .line 90
    :pswitch_10
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v6, 0x7f120216

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v6, 0x12c

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v0, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 91
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 92
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-eqz v0, :cond_d

    .line 93
    invoke-virtual/range {p2 .. p2}, Lcom/e39/ak/e39ibus/app/x0;->h()V

    const-wide v2, 0x2d5ef53738230125L    # 3.7993774028865388E-90

    .line 94
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    goto :goto_6

    .line 95
    :cond_d
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v5, v7}, Landroid/view/KeyEvent;-><init>(II)V

    .line 96
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 97
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v4, v7}, Landroid/view/KeyEvent;-><init>(II)V

    .line 98
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    goto :goto_6

    .line 99
    :pswitch_11
    new-instance v0, Landroid/view/KeyEvent;

    const/16 v2, 0x55

    invoke-direct {v0, v5, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 100
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 101
    new-instance v0, Landroid/view/KeyEvent;

    invoke-direct {v0, v4, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 102
    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    goto :goto_6

    .line 103
    :pswitch_12
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v3, 0x7f120233

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x100

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 104
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-wide v2, 0x2d5ef55238230125L    # 3.7994279649911694E-90

    .line 105
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    goto :goto_6

    .line 106
    :pswitch_13
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    const v3, 0x7f120254

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x13c

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 107
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-wide v2, 0x2d5ef56938230125L    # 3.7994710364136326E-90

    .line 108
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    .line 109
    :cond_e
    :goto_6
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 110
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v12}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5ef52d38230125L    # 3.79935867618112E-90

    .line 111
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const-wide v2, 0x2d5ef51638230125L    # 3.799315604758657E-90

    .line 112
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 113
    :cond_f
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/y1;->d:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    .line 114
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_7

    .line 115
    :cond_10
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-wide v2, 0x2d5ef5f038230125L    # 3.799723846936786E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_11
    :goto_7
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x1d465509 -> :sswitch_a
        -0x184f9137 -> :sswitch_9
        0x139d7 -> :sswitch_8
        0x1f725e -> :sswitch_7
        0x2482f3 -> :sswitch_6
        0x4862dd6 -> :sswitch_5
        0x273c9961 -> :sswitch_4
        0x425cd774 -> :sswitch_3
        0x4a7411e8 -> :sswitch_2
        0x4f27a368 -> :sswitch_1
        0x519b2ee6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x1d465509 -> :sswitch_15
        -0x184f9137 -> :sswitch_14
        0x139d7 -> :sswitch_13
        0x1f725e -> :sswitch_12
        0x2482f3 -> :sswitch_11
        0x4862dd6 -> :sswitch_10
        0x273c9961 -> :sswitch_f
        0x425cd774 -> :sswitch_e
        0x4a7411e8 -> :sswitch_d
        0x4f27a368 -> :sswitch_c
        0x519b2ee6 -> :sswitch_b
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch
.end method

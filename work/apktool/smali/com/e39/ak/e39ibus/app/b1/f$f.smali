.class public Lcom/e39/ak/e39ibus/app/b1/f$f;
.super Ljava/lang/Thread;
.source "DSPCoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/b1/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b1/f;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/b1/f;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 1
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    const/4 v1, 0x0

    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    .line 3
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v3, 0x2d5e89bb38230125L    # 3.7478490002562546E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/b1/f;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5e89a638230125L    # 3.747809674174875E-90

    .line 4
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 5
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_11

    aget-object v4, v0, v3

    .line 6
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e89a038230125L    # 3.747798438151624E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e899b38230125L    # 3.7477890747989145E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 7
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v5

    .line 8
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-boolean v7, v6, Lcom/e39/ak/e39ibus/app/b1/f;->w:Z

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-nez v7, :cond_e

    .line 9
    sget v7, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    const/4 v10, 0x4

    const/16 v11, 0x9

    if-ne v7, v9, :cond_7

    aget v12, v5, v10

    const/16 v13, 0x53

    if-ne v12, v13, :cond_7

    .line 10
    iget-boolean v7, v6, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    const/16 v12, 0x11

    if-eqz v7, :cond_1

    .line 11
    aput v9, v5, v12

    goto :goto_1

    .line 12
    :cond_1
    aput v1, v5, v12

    .line 13
    :goto_1
    aget v7, v5, v11

    and-int/lit8 v7, v7, -0x2

    and-int/lit8 v7, v7, -0x3

    and-int/lit8 v7, v7, -0x5

    and-int/lit8 v7, v7, -0x9

    .line 14
    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e899438230125L    # 3.7477759661051214E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v6, v12}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    or-int/lit8 v6, v7, 0x1

    .line 15
    aput v6, v5, v11

    goto/16 :goto_3

    .line 16
    :cond_2
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e898e38230125L    # 3.74776473008187E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v6, v12}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    or-int/lit8 v6, v7, 0x2

    or-int/2addr v6, v9

    .line 17
    aput v6, v5, v11

    goto/16 :goto_3

    .line 18
    :cond_3
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e887538230125L    # 3.7472385096596027E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v6, v12}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    or-int/lit8 v6, v7, 0x4

    .line 19
    aput v6, v5, v11

    goto/16 :goto_3

    .line 20
    :cond_4
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e886938230125L    # 3.7472160376131E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v6, v12}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    or-int/lit8 v6, v7, 0x2

    or-int/2addr v6, v10

    .line 21
    aput v6, v5, v11

    goto/16 :goto_3

    .line 22
    :cond_5
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e885638230125L    # 3.7471804568728045E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    or-int/lit8 v6, v7, 0x8

    .line 23
    aput v6, v5, v11

    goto/16 :goto_3

    .line 24
    :cond_6
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e884838230125L    # 3.7471542394852182E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    or-int/lit8 v6, v7, 0x2

    or-int/lit8 v6, v6, 0x8

    .line 25
    aput v6, v5, v11

    goto/16 :goto_3

    :cond_7
    if-ne v7, v8, :cond_e

    .line 26
    aget v7, v5, v10

    const/16 v10, 0x45

    if-ne v7, v10, :cond_e

    .line 27
    iget-boolean v7, v6, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    const/16 v10, 0x12

    if-eqz v7, :cond_8

    .line 28
    aput v9, v5, v10

    goto :goto_2

    .line 29
    :cond_8
    aput v1, v5, v10

    .line 30
    :goto_2
    aget v7, v5, v11

    and-int/lit8 v7, v7, -0x11

    and-int/lit8 v7, v7, -0x21

    and-int/lit8 v7, v7, -0x41

    and-int/lit16 v7, v7, -0x81

    .line 31
    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e883738230125L    # 3.7471224040860063E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    or-int/lit8 v6, v7, 0x10

    .line 32
    aput v6, v5, v11

    goto/16 :goto_3

    .line 33
    :cond_9
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e882938230125L    # 3.74709618669842E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    or-int/lit8 v6, v7, 0x20

    or-int/lit8 v6, v6, 0x10

    .line 34
    aput v6, v5, v11

    goto :goto_3

    .line 35
    :cond_a
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e881438230125L    # 3.7470568606170406E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    or-int/lit8 v6, v7, 0x40

    .line 36
    aput v6, v5, v11

    goto :goto_3

    .line 37
    :cond_b
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e880838230125L    # 3.747034388570538E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    or-int/lit8 v6, v7, 0x20

    or-int/lit8 v6, v6, 0x40

    .line 38
    aput v6, v5, v11

    goto :goto_3

    .line 39
    :cond_c
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e88f138230125L    # 3.7474707208067954E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    or-int/lit16 v6, v7, 0x80

    .line 40
    aput v6, v5, v11

    goto :goto_3

    .line 41
    :cond_d
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    const-wide v12, 0x2d5e88eb38230125L    # 3.747459484783544E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    or-int/lit8 v6, v7, 0x20

    or-int/lit16 v6, v6, 0x80

    .line 42
    aput v6, v5, v11

    .line 43
    :cond_e
    :goto_3
    array-length v6, v5

    sub-int/2addr v6, v8

    aput v6, v5, v9

    .line 44
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v5

    invoke-static {v5, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v5, 0x64

    .line 45
    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v5

    .line 46
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 47
    :goto_4
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget v6, v5, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    add-int/2addr v6, v9

    iput v6, v5, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    const/16 v7, 0xa

    if-ne v6, v7, :cond_f

    .line 48
    iget-object v4, v5, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const v6, 0x7f12046b

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    .line 49
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iput v1, v4, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    .line 50
    iput-boolean v1, v4, Lcom/e39/ak/e39ibus/app/b1/f;->w:Z

    goto :goto_5

    .line 51
    :cond_f
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/b1/f;->g:Z

    if-eqz v5, :cond_0

    .line 52
    :goto_5
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/b1/f;->g:Z

    if-eqz v4, :cond_10

    .line 53
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iput-boolean v1, v4, Lcom/e39/ak/e39ibus/app/b1/f;->w:Z

    .line 54
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/b1/f;->b(Lcom/e39/ak/e39ibus/app/b1/f;)[I

    move-result-object v4

    invoke-static {v4, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 55
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/b1/f;->c(Lcom/e39/ak/e39ibus/app/b1/f;)[I

    move-result-object v4

    invoke-static {v4, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 56
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/f$f;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const v6, 0x7f12046c

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_11
    return-void
.end method

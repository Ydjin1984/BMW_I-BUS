.class Lcom/e39/ak/e39ibus/app/o1$l;
.super Ljava/lang/Thread;
.source "IBUS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/o1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "l"
.end annotation


# instance fields
.field b:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/o1$l;->b:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/o1$l;->b:Z

    .line 2
    :cond_0
    :goto_0
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/o1$l;->b:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1a

    .line 3
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    if-eqz v1, :cond_19

    .line 4
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->m0:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->z2:Z

    if-nez v1, :cond_0

    .line 5
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    const/16 v3, 0x40

    const/16 v4, 0x20

    const/16 v5, 0x8

    const/16 v6, 0x10

    const/4 v7, 0x2

    if-nez v1, :cond_2

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->f3:Z

    if-eqz v1, :cond_1

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->g3:Z

    if-eqz v1, :cond_1

    goto :goto_1

    .line 6
    :cond_1
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 7
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->m3:I

    goto :goto_2

    .line 8
    :cond_2
    :goto_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v8, 0x2d5ea52f38230125L    # 3.7610101288245653E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 9
    sput v5, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 10
    sput v7, Lcom/e39/ak/e39ibus/app/o1;->m3:I

    goto :goto_2

    .line 11
    :cond_3
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v8, 0x2d5ea52b38230125L    # 3.7610026381423978E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 12
    sput v6, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 13
    sput v4, Lcom/e39/ak/e39ibus/app/o1;->m3:I

    goto :goto_2

    .line 14
    :cond_4
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz v1, :cond_5

    .line 15
    sput v7, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 16
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->m3:I

    goto :goto_2

    .line 17
    :cond_5
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 18
    sput v4, Lcom/e39/ak/e39ibus/app/o1;->m3:I

    .line 19
    :goto_2
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    const/16 v8, 0xc

    const/4 v9, 0x4

    if-nez v1, :cond_8

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->f3:Z

    if-eqz v1, :cond_6

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->g3:Z

    if-eqz v1, :cond_6

    goto :goto_3

    .line 20
    :cond_6
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->n3:I

    .line 21
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->o3:I

    .line 22
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-eqz v1, :cond_7

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea50938230125L    # 3.760938967343974E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea50538230125L    # 3.7609314766618064E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 23
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 24
    :cond_7
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea50038230125L    # 3.760922113309097E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-nez v1, :cond_c

    .line 25
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    goto :goto_4

    .line 26
    :cond_8
    :goto_3
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea52638230125L    # 3.7609932747896884E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 27
    sput v3, Lcom/e39/ak/e39ibus/app/o1;->n3:I

    .line 28
    sput v5, Lcom/e39/ak/e39ibus/app/o1;->o3:I

    .line 29
    sput v9, Lcom/e39/ak/e39ibus/app/o1;->q3:I

    const/16 v1, 0x81

    .line 30
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->p3:I

    goto :goto_4

    .line 31
    :cond_9
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea52238230125L    # 3.760985784107521E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 32
    sput v6, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 33
    sput v4, Lcom/e39/ak/e39ibus/app/o1;->m3:I

    goto :goto_4

    .line 34
    :cond_a
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz v1, :cond_b

    .line 35
    sput v8, Lcom/e39/ak/e39ibus/app/o1;->o3:I

    const/16 v1, 0x30

    .line 36
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->n3:I

    goto :goto_4

    .line 37
    :cond_b
    sput v5, Lcom/e39/ak/e39ibus/app/o1;->n3:I

    .line 38
    sput v6, Lcom/e39/ak/e39ibus/app/o1;->o3:I

    .line 39
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const-wide v10, 0x2d5ea51938230125L    # 3.760968930072644E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 40
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->o3:I

    add-int/2addr v1, v5

    sput v1, Lcom/e39/ak/e39ibus/app/o1;->o3:I

    .line 41
    sget v1, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    add-int/2addr v1, v7

    sput v1, Lcom/e39/ak/e39ibus/app/o1;->l3:I

    .line 42
    :cond_c
    :goto_4
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    if-eqz v1, :cond_11

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->f3:Z

    if-eqz v1, :cond_d

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->g3:Z

    if-nez v1, :cond_11

    .line 43
    :cond_d
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea5fc38230125L    # 3.76139402628565E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 44
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->r3:I

    goto :goto_5

    .line 45
    :cond_e
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea5f838230125L    # 3.7613865356034825E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 46
    sput v6, Lcom/e39/ak/e39ibus/app/o1;->r3:I

    goto :goto_5

    .line 47
    :cond_f
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz v1, :cond_10

    .line 48
    sput v8, Lcom/e39/ak/e39ibus/app/o1;->r3:I

    goto :goto_5

    :cond_10
    const/16 v1, 0x44

    .line 49
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->r3:I

    goto :goto_5

    .line 50
    :cond_11
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->r3:I

    .line 51
    :goto_5
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    if-nez v1, :cond_13

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->f3:Z

    if-eqz v1, :cond_12

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->g3:Z

    if-eqz v1, :cond_12

    goto :goto_6

    .line 52
    :cond_12
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->s3:I

    goto :goto_7

    .line 53
    :cond_13
    :goto_6
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz v1, :cond_14

    .line 54
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->s3:I

    goto :goto_7

    .line 55
    :cond_14
    sput v7, Lcom/e39/ak/e39ibus/app/o1;->s3:I

    .line 56
    :goto_7
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->f3:Z

    if-eqz v1, :cond_18

    .line 57
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->g3:Z

    if-eqz v1, :cond_17

    .line 58
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5ea5f738230125L    # 3.7613846629329406E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 59
    sput v9, Lcom/e39/ak/e39ibus/app/o1;->u3:I

    .line 60
    sput v7, Lcom/e39/ak/e39ibus/app/o1;->t3:I

    goto :goto_8

    .line 61
    :cond_15
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    if-eqz v1, :cond_16

    .line 62
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->u3:I

    const/16 v1, 0x80

    .line 63
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->t3:I

    goto :goto_8

    .line 64
    :cond_16
    sput v6, Lcom/e39/ak/e39ibus/app/o1;->u3:I

    .line 65
    sput v4, Lcom/e39/ak/e39ibus/app/o1;->t3:I

    goto :goto_8

    .line 66
    :cond_17
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->t3:I

    .line 67
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->u3:I

    goto :goto_8

    .line 68
    :cond_18
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->t3:I

    .line 69
    sput v2, Lcom/e39/ak/e39ibus/app/o1;->u3:I

    .line 70
    :goto_8
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->g()[I

    move-result-object v1

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v1, 0x7d0

    .line 71
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v1

    .line 72
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_0

    .line 73
    :cond_19
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/o1$l;->b:Z

    .line 74
    :cond_1a
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->k3:Z

    return-void
.end method

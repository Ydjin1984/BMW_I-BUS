.class public Lcom/e39/ak/e39ibus/app/p028/d;
.super Ljava/lang/Object;
.source "ActivationService.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:I

.field private h:Ljava/lang/String;

.field private i:Z

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x2d5e2baf38230125L    # 3.702762584290027E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->a:Ljava/lang/String;

    .line 3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->b:Ljava/util/ArrayList;

    const-wide v0, 0x2d5e2bae38230125L    # 3.702760711619485E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->e:Ljava/lang/String;

    const-wide v0, 0x2d5e2ba938230125L    # 3.7027513482667756E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->f:Ljava/lang/String;

    const-wide v0, 0x2d5e2ba838230125L    # 3.7027494755962337E-90

    .line 6
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->l:Ljava/lang/String;

    const-wide v0, 0x2d5e2bab38230125L    # 3.7027550936078593E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->m:Ljava/lang/String;

    const-wide v0, 0x2d5e2baa38230125L    # 3.7027532209373174E-90

    .line 8
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->n:Ljava/lang/String;

    const-wide v0, 0x2d5e2ba538230125L    # 3.702743857584608E-90

    .line 9
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->o:Ljava/lang/String;

    const-wide v0, 0x2d5e2ba438230125L    # 3.702741984914066E-90

    .line 10
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->p:Ljava/lang/String;

    const-wide v0, 0x2d5e2ba738230125L    # 3.702747602925692E-90

    .line 11
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->q:Ljava/lang/String;

    const-wide v0, 0x2d5e2ba638230125L    # 3.70274573025515E-90

    .line 12
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->r:Ljava/lang/String;

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->s:I

    .line 14
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->c:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/d;->d:Ljava/lang/String;

    .line 16
    iput p3, p0, Lcom/e39/ak/e39ibus/app/p028/d;->g:I

    .line 17
    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/p028/d;->h:Ljava/lang/String;

    .line 18
    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/p028/d;->q:Ljava/lang/String;

    .line 19
    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/p028/d;->j:Ljava/lang/String;

    .line 20
    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/p028/d;->k:Ljava/lang/String;

    .line 21
    iput-boolean p8, p0, Lcom/e39/ak/e39ibus/app/p028/d;->i:Z

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 13
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    move-object v12, p0

    const-wide v0, 0x2d5e2ba138230125L    # 3.7027363669024405E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 2
    sget v2, Lcom/e39/ak/e39ibus/app/p028/f;->r:I

    iget v7, v12, Lcom/e39/ak/e39ibus/app/p028/d;->g:I

    iget-object v8, v12, Lcom/e39/ak/e39ibus/app/p028/d;->h:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object/from16 v5, p3

    move-object v6, p2

    invoke-direct/range {v1 .. v11}, Lcom/e39/ak/e39ibus/app/p028/d;->f(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e2ba038230125L    # 3.7027344942318987E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move-object/from16 v2, p4

    invoke-virtual {p0, v2, v0, v1}, Lcom/e39/ak/e39ibus/app/p028/d;->i(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 4
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/p028/d;->d(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5e2b9f38230125L    # 3.7027326215613568E-90

    .line 6
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5e2b9438230125L    # 3.702712022185396E-90

    .line 7
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v2, 0x2d5e2b9338230125L    # 3.7027101495148543E-90

    .line 8
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->e:Ljava/lang/String;

    const-wide v2, 0x2d5e2b8838230125L    # 3.7026895501388936E-90

    .line 9
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->l:Ljava/lang/String;

    const-wide v2, 0x2d5e2a7c38230125L    # 3.7021876744336706E-90

    .line 10
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->n:Ljava/lang/String;

    const-wide v2, 0x2d5e2a7038230125L    # 3.702165202387168E-90

    .line 11
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v12, Lcom/e39/ak/e39ibus/app/p028/d;->n:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e2a6f38230125L    # 3.702163329716626E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e2a6438230125L    # 3.7021427303406656E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->n:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 14

    move-object v12, p0

    const-wide v0, 0x2d5e2a6338230125L    # 3.7021408576701237E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e2a5a38230125L    # 3.702124003635247E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x7

    const/4 v13, 0x0

    move-object/from16 v3, p4

    invoke-virtual {v3, v13, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4
    sget v2, Lcom/e39/ak/e39ibus/app/p028/f;->s:I

    iget v7, v12, Lcom/e39/ak/e39ibus/app/p028/d;->g:I

    iget-object v11, v12, Lcom/e39/ak/e39ibus/app/p028/d;->k:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object/from16 v5, p3

    move-object/from16 v6, p2

    move-object v10, p1

    invoke-direct/range {v1 .. v11}, Lcom/e39/ak/e39ibus/app/p028/d;->f(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e2a5538230125L    # 3.7021146402825374E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v13}, Lcom/e39/ak/e39ibus/app/p028/d;->i(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/p028/d;->d(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 7
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5e2a5038230125L    # 3.702105276929828E-90

    .line 8
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5e2a4938230125L    # 3.702092168236035E-90

    .line 9
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v2, 0x2d5e2a4438230125L    # 3.7020828048833255E-90

    .line 10
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->f:Ljava/lang/String;

    const-wide v2, 0x2d5e2a3d38230125L    # 3.7020696961895324E-90

    .line 11
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->m:Ljava/lang/String;

    const-wide v2, 0x2d5e2a3138230125L    # 3.70204722414303E-90

    .line 12
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->o:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private d(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-wide v1, 0x2d5e292c38230125L    # 3.7015584571316E-90

    .line 1
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5e292f38230125L    # 3.7015640751432256E-90

    .line 3
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e292438230125L    # 3.701543475767265E-90

    .line 4
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    const-wide v4, 0x2d5e292338230125L    # 3.701541603096723E-90

    .line 5
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 6
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 7
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->r:Ljava/lang/String;

    :cond_1
    :goto_1
    return v0
.end method

.method private e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 13

    move-object v12, p0

    const-wide v0, 0x2d5e2a1038230125L    # 3.701985426015148E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 2
    sget v2, Lcom/e39/ak/e39ibus/app/p028/f;->q:I

    iget-object v3, v12, Lcom/e39/ak/e39ibus/app/p028/d;->d:Ljava/lang/String;

    iget v7, v12, Lcom/e39/ak/e39ibus/app/p028/d;->g:I

    iget-object v8, v12, Lcom/e39/ak/e39ibus/app/p028/d;->h:Ljava/lang/String;

    iget-object v9, v12, Lcom/e39/ak/e39ibus/app/p028/d;->q:Ljava/lang/String;

    iget-object v10, v12, Lcom/e39/ak/e39ibus/app/p028/d;->j:Ljava/lang/String;

    iget-object v11, v12, Lcom/e39/ak/e39ibus/app/p028/d;->k:Ljava/lang/String;

    move-object v1, p0

    move-object v4, p1

    move-object/from16 v5, p3

    move-object v6, p2

    invoke-direct/range {v1 .. v11}, Lcom/e39/ak/e39ibus/app/p028/d;->f(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e2a1338230125L    # 3.7019910440267735E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move-object/from16 v2, p4

    invoke-virtual {p0, v2, v0, v1}, Lcom/e39/ak/e39ibus/app/p028/d;->i(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 4
    new-instance v2, Li/b/f/d;

    invoke-direct {v2}, Li/b/f/d;-><init>()V

    .line 5
    :try_start_0
    invoke-virtual {v2, v0}, Li/b/h/c;->m(Ljava/lang/String;)V

    .line 6
    new-instance v3, Li/b/i/e;

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    const/16 v5, 0x20

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v4

    invoke-direct {v3, v4}, Li/b/i/e;-><init>([B)V

    invoke-virtual {v2, v3}, Li/b/h/c;->r(Ljava/security/Key;)V

    .line 7
    invoke-virtual {v2}, Li/b/f/d;->w()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Li/b/j/h; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 8
    :goto_0
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/p028/d;->d(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 9
    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5e2a0e38230125L    # 3.701981680674064E-90

    .line 10
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5e2a0738230125L    # 3.701968571980271E-90

    .line 11
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-wide v3, 0x2d5e2a0238230125L    # 3.7019592086275616E-90

    .line 12
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const-wide v3, 0x2d5e2af838230125L    # 3.7024198855808633E-90

    .line 13
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v12, Lcom/e39/ak/e39ibus/app/p028/d;->a:Ljava/lang/String;

    .line 14
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 15
    iget-object v3, v12, Lcom/e39/ak/e39ibus/app/p028/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    const-wide v0, 0x2d5e2aec38230125L    # 3.702397413534361E-90

    .line 16
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide v0, 0x2d5e2ae038230125L    # 3.7023749414878583E-90

    .line 17
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->p:Ljava/lang/String;

    goto :goto_2

    :cond_1
    const-wide v3, 0x2d5e2ad438230125L    # 3.7023524694413558E-90

    .line 18
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide v0, 0x2d5e2ad338230125L    # 3.702350596770814E-90

    .line 19
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->a:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 20
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    .line 21
    :cond_2
    iput-object v0, v12, Lcom/e39/ak/e39ibus/app/p028/d;->r:Ljava/lang/String;

    :cond_3
    :goto_2
    return-void
.end method

.method private f(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    const-wide v0, 0x2d5e2ac738230125L    # 3.7023281247243114E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 2
    :try_start_0
    new-instance v1, Li/b/g/a;

    invoke-direct {v1}, Li/b/g/a;-><init>()V

    .line 3
    sget v2, Lcom/e39/ak/e39ibus/app/p028/f;->q:I

    if-ne p1, v2, :cond_0

    const-wide v2, 0x2d5e2ac638230125L    # 3.7023262520537695E-90

    .line 4
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p3}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide v2, 0x2d5e2ac238230125L    # 3.702318761371602E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p4}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide p3, 0x2d5e2ab538230125L    # 3.7022944166545576E-90

    .line 6
    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p7}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide p3, 0x2d5e2ab238230125L    # 3.702288798642932E-90

    .line 7
    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v1, p1, p3}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide p3, 0x2d5e2aaa38230125L    # 3.702273817278597E-90

    .line 8
    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p2}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide p1, 0x2d5e2a9f38230125L    # 3.7022532179026363E-90

    .line 9
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p8}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 10
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz p1, :cond_2

    const-wide p1, 0x2d5e2a8c38230125L    # 3.7022176371623406E-90

    .line 11
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p9}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide p1, 0x2d5e2a8638230125L    # 3.7022064011390894E-90

    .line 12
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p10}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 13
    :cond_0
    sget p3, Lcom/e39/ak/e39ibus/app/p028/f;->r:I

    if-ne p1, p3, :cond_1

    const-wide p3, 0x2d5e297a38230125L    # 3.7017045254338664E-90

    .line 14
    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p2}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide p1, 0x2d5e297238230125L    # 3.7016895440695314E-90

    .line 15
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 16
    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->i:Z

    if-eqz p1, :cond_2

    const-wide p1, 0x2d5e296938230125L    # 3.7016726900346545E-90

    .line 17
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide p2, 0x2d5e296638230125L    # 3.701667072023029E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->d:Ljava/lang/String;

    const-wide p2, 0x2d5e295d38230125L    # 3.701650217988152E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 19
    array-length p2, p1

    const/4 p3, 0x2

    if-le p2, p3, :cond_2

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/d;->d:Ljava/lang/String;

    const-wide p6, 0x2d5e295f38230125L    # 3.7016539633292357E-90

    invoke-static {p6, p7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-wide p6, 0x2d5e295a38230125L    # 3.7016445999765263E-90

    .line 20
    invoke-static {p6, p7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    aget-object p1, p1, p3

    invoke-virtual {v1, p2, p1}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 21
    :cond_1
    sget p2, Lcom/e39/ak/e39ibus/app/p028/f;->s:I

    if-ne p1, p2, :cond_2

    const-wide p1, 0x2d5e295138230125L    # 3.7016277459416494E-90

    .line 22
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p9}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide p1, 0x2d5e294c38230125L    # 3.70161838258894E-90

    .line 23
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p10}, Li/b/g/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    .line 24
    :cond_2
    :goto_0
    new-instance p1, Li/b/f/d;

    invoke-direct {p1}, Li/b/f/d;-><init>()V

    .line 25
    invoke-virtual {v1}, Li/b/g/a;->b()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Li/b/f/d;->C(Ljava/lang/String;)V

    .line 26
    new-instance p2, Li/b/i/e;

    invoke-virtual {p5}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    const/16 p4, 0x20

    invoke-static {p3, p4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p3

    invoke-direct {p2, p3}, Li/b/i/e;-><init>([B)V

    invoke-virtual {p1, p2}, Li/b/h/c;->r(Ljava/security/Key;)V

    const-wide p2, 0x2d5e294438230125L    # 3.701603401224605E-90

    .line 27
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    const-wide p3, 0x2d5e294038230125L    # 3.7015959105424375E-90

    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Li/b/h/c;->p(Ljava/lang/String;Ljava/lang/String;)V

    const-wide p2, 0x2d5e293c38230125L    # 3.70158841986027E-90

    .line 28
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lcom/e39/ak/e39ibus/app/p028/f;->g:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Li/b/h/c;->p(Ljava/lang/String;Ljava/lang/String;)V

    const-wide p2, 0x2d5e293638230125L    # 3.7015771838370187E-90

    .line 29
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Li/b/h/c;->l(Ljava/lang/String;)V

    .line 30
    invoke-virtual {p1}, Li/b/f/d;->t()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 31
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-object v0
.end method

.method public static g()Ljavax/net/ssl/TrustManagerFactory;
    .locals 7

    const-wide v0, 0x2d5e280e38230125L    # 3.701022873356623E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e307b38230125L    # 3.7050622237154516E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v1

    .line 3
    new-instance v2, Ljava/io/ByteArrayInputStream;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v1, v2}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v0

    .line 4
    invoke-static {}, Ljava/security/KeyStore;->getDefaultType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    .line 5
    invoke-virtual {v1, v2, v2}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    const-wide v3, 0x2d5e307138230125L    # 3.705043497010033E-90

    .line 6
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v0}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    .line 7
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v0

    .line 8
    invoke-virtual {v0, v2}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 9
    invoke-virtual {v0}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    check-cast v0, Ljavax/net/ssl/X509TrustManager;

    .line 10
    invoke-interface {v0}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v2, v3, :cond_0

    aget-object v5, v0, v2

    .line 11
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6, v5}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 12
    :cond_0
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v0

    .line 13
    invoke-virtual {v0, v1}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    return-object v0
.end method


# virtual methods
.method public c(Landroid/app/Activity;)Lcom/e39/ak/e39ibus/app/p028/b;
    .locals 11

    .line 1
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/d;->h(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->c:Ljava/lang/String;

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->c:Ljava/lang/String;

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->f:Ljava/lang/String;

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->d:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/e39/ak/e39ibus/app/p028/d;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->d:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->j:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->k:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->j:Ljava/lang/String;

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->c:Ljava/lang/String;

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->f:Ljava/lang/String;

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->e:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/e39/ak/e39ibus/app/p028/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->d:Ljava/lang/String;

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->c:Ljava/lang/String;

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->f:Ljava/lang/String;

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->e:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/e39/ak/e39ibus/app/p028/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->r:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 8
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/b;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/d;->b:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/d;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/d;->f:Ljava/lang/String;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/d;->m:Ljava/lang/String;

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/p028/d;->n:Ljava/lang/String;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/p028/d;->o:Ljava/lang/String;

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/p028/d;->l:Ljava/lang/String;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/p028/d;->p:Ljava/lang/String;

    sget v10, Lcom/e39/ak/e39ibus/app/p028/f;->t:I

    move-object v0, p1

    invoke-direct/range {v0 .. v10}, Lcom/e39/ak/e39ibus/app/p028/b;-><init>(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_1

    .line 9
    :cond_2
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/b;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->s:I

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/b;-><init>(I)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->r:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/b;->j(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 12
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/b;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->s:I

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/b;-><init>(I)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/d;->r:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/b;->j(Ljava/lang/String;)V

    goto :goto_1

    .line 14
    :cond_3
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/b;

    sget v0, Lcom/e39/ak/e39ibus/app/p028/f;->u:I

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/b;-><init>(I)V

    :goto_1
    return-object p1
.end method

.method public h(Landroid/app/Activity;)Z
    .locals 3

    const-wide v0, 0x2d5e2a1d38230125L    # 3.7020097707321923E-90

    const/4 v2, 0x1

    .line 1
    :try_start_0
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 2
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_0

    return v2

    .line 3
    :cond_0
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :catch_0
    :goto_0
    return v2
.end method

.method public i(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 8

    const-wide v0, 0x2d5e291938230125L    # 3.7015228763913043E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e291838230125L    # 3.7015210037207624E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-wide v3, 0x2d5e291038230125L    # 3.7015060223564274E-90

    .line 4
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 5
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/d;->g()Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v3

    .line 7
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x19

    if-gt v4, v5, :cond_1

    if-eqz p3, :cond_0

    .line 8
    new-instance v4, Lcom/e39/ak/e39ibus/app/p028/g;

    invoke-direct {v4, v3}, Lcom/e39/ak/e39ibus/app/p028/g;-><init>(Ljavax/net/ssl/TrustManagerFactory;)V

    .line 9
    invoke-static {v4}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_0

    :cond_0
    const-wide v4, 0x2d5e290638230125L    # 3.7014872956510087E-90

    .line 10
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v4

    .line 11
    invoke-virtual {v3}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v3

    invoke-virtual {v4, v1, v3, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 12
    invoke-virtual {v4}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v3

    invoke-static {v3}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 13
    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const-wide v3, 0x2d5e290238230125L    # 3.701479804968841E-90

    .line 14
    :try_start_1
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x2d5e29f738230125L    # 3.701938609251601E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v3, 0x2d5e29ea38230125L    # 3.7019142645345566E-90

    .line 15
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x2d5e29e338230125L    # 3.7019011558407634E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v3, 0x2d5e29df38230125L    # 3.701893665158596E-90

    .line 16
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x2d5e29d238230125L    # 3.7018693204415515E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v3, 0x2d5e29ac38230125L    # 3.7017981589609602E-90

    .line 17
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 18
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 19
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 20
    :try_start_2
    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 21
    :try_start_3
    invoke-virtual {v3, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 22
    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->flush()V

    .line 23
    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->close()V

    const-wide p1, 0x2d5e286c38230125L    # 3.7011989043875596E-90

    .line 24
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 25
    new-instance p1, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 26
    new-instance p2, Ljava/io/BufferedReader;

    invoke-direct {p2, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 27
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 28
    :goto_1
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 29
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e286f38230125L    # 3.7012045223991852E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 30
    :cond_2
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 31
    invoke-virtual {p1}, Ljava/io/InputStreamReader;->close()V

    .line 32
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V

    goto :goto_3

    :catch_0
    move-exception v3

    const-wide v4, 0x2d5e29ab38230125L    # 3.7017962862904183E-90

    .line 33
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljavax/net/ssl/SSLHandshakeException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e299d38230125L    # 3.701770068902832E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    invoke-virtual {v3}, Ljavax/net/ssl/SSLHandshakeException;->printStackTrace()V

    .line 35
    invoke-virtual {v3}, Ljavax/net/ssl/SSLHandshakeException;->toString()Ljava/lang/String;

    move-result-object v0

    .line 36
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-ge v3, v4, :cond_3

    const-wide v3, 0x2d5e299538230125L    # 3.701755087538497E-90

    .line 37
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, v1}, Lcom/e39/ak/e39ibus/app/p028/d;->i(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    if-nez p3, :cond_4

    .line 38
    invoke-virtual {p0, p1, p2, v1}, Lcom/e39/ak/e39ibus/app/p028/d;->i(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-object p1

    :cond_4
    return-object v0

    :catch_1
    move-exception p1

    move-object v1, v2

    goto :goto_2

    :catch_2
    move-exception p1

    :goto_2
    const-wide p2, 0x2d5e286938230125L    # 3.701193286375934E-90

    .line 39
    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 41
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 42
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    move-object v2, v1

    :goto_3
    const-wide p1, 0x2d5e285f38230125L    # 3.7011745596705152E-90

    .line 43
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e285738230125L    # 3.70115957830618E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e284938230125L    # 3.701133360918594E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/p028/d;->s:I

    .line 45
    sget p2, Lcom/e39/ak/e39ibus/app/p028/f;->a:I

    if-ne p1, p2, :cond_6

    return-object v0

    .line 46
    :cond_6
    sget p2, Lcom/e39/ak/e39ibus/app/p028/f;->b:I

    if-ne p1, p2, :cond_7

    :cond_7
    return-object v0
.end method

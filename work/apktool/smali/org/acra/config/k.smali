.class public final Lorg/acra/config/k;
.super Ljava/lang/Object;
.source "HttpSenderConfiguration.kt"

# interfaces
.implements Lorg/acra/config/c;


# instance fields
.field private final b:Z

.field private final c:Ljava/lang/String;

.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/String;

.field private final f:Lorg/acra/sender/HttpSender$Method;

.field private final g:I

.field private final h:I

.field private final i:Z

.field private final j:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lorg/acra/security/c;",
            ">;"
        }
    .end annotation
.end field

.field private final k:Ljava/lang/String;

.field private final l:Ljava/lang/Integer;

.field private final m:Ljava/lang/String;

.field private final n:Z

.field private final o:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/acra/security/TLS;",
            ">;"
        }
    .end annotation
.end field

.field private final p:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/acra/sender/HttpSender$Method;IIZLjava/lang/Class;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/List;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/acra/sender/HttpSender$Method;",
            "IIZ",
            "Ljava/lang/Class<",
            "+",
            "Lorg/acra/security/c;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "+",
            "Lorg/acra/security/TLS;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p2

    move-object v2, p5

    move-object/from16 v3, p9

    move-object/from16 v4, p12

    move-object/from16 v5, p14

    move-object/from16 v6, p15

    const-string v7, "uri"

    invoke-static {p2, v7}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "httpMethod"

    invoke-static {p5, v7}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "keyStoreFactoryClass"

    invoke-static {v3, v7}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "certificateType"

    invoke-static {v4, v7}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "tlsProtocols"

    invoke-static {v5, v7}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "httpHeaders"

    invoke-static {v6, v7}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v7, p1

    .line 2
    iput-boolean v7, v0, Lorg/acra/config/k;->b:Z

    .line 3
    iput-object v1, v0, Lorg/acra/config/k;->c:Ljava/lang/String;

    move-object v1, p3

    .line 4
    iput-object v1, v0, Lorg/acra/config/k;->d:Ljava/lang/String;

    move-object v1, p4

    .line 5
    iput-object v1, v0, Lorg/acra/config/k;->e:Ljava/lang/String;

    .line 6
    iput-object v2, v0, Lorg/acra/config/k;->f:Lorg/acra/sender/HttpSender$Method;

    move v1, p6

    .line 7
    iput v1, v0, Lorg/acra/config/k;->g:I

    move v1, p7

    .line 8
    iput v1, v0, Lorg/acra/config/k;->h:I

    move/from16 v1, p8

    .line 9
    iput-boolean v1, v0, Lorg/acra/config/k;->i:Z

    .line 10
    iput-object v3, v0, Lorg/acra/config/k;->j:Ljava/lang/Class;

    move-object/from16 v1, p10

    .line 11
    iput-object v1, v0, Lorg/acra/config/k;->k:Ljava/lang/String;

    move-object/from16 v1, p11

    .line 12
    iput-object v1, v0, Lorg/acra/config/k;->l:Ljava/lang/Integer;

    .line 13
    iput-object v4, v0, Lorg/acra/config/k;->m:Ljava/lang/String;

    move/from16 v1, p13

    .line 14
    iput-boolean v1, v0, Lorg/acra/config/k;->n:Z

    .line 15
    iput-object v5, v0, Lorg/acra/config/k;->o:Ljava/util/List;

    .line 16
    iput-object v6, v0, Lorg/acra/config/k;->p:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/acra/sender/HttpSender$Method;IIZLjava/lang/Class;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/List;Ljava/util/Map;ILe/t/d/g;)V
    .locals 19

    move/from16 v0, p16

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move/from16 v4, p1

    :goto_0
    and-int/lit8 v1, v0, 0x4

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    move-object v6, v3

    goto :goto_1

    :cond_1
    move-object/from16 v6, p3

    :goto_1
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_2

    move-object v7, v3

    goto :goto_2

    :cond_2
    move-object/from16 v7, p4

    :goto_2
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_3

    .line 17
    sget-object v1, Lorg/acra/sender/HttpSender$Method;->POST:Lorg/acra/sender/HttpSender$Method;

    move-object v8, v1

    goto :goto_3

    :cond_3
    move-object/from16 v8, p5

    :goto_3
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_4

    const/16 v1, 0x1388

    const/16 v9, 0x1388

    goto :goto_4

    :cond_4
    move/from16 v9, p6

    :goto_4
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_5

    const/16 v1, 0x4e20

    const/16 v10, 0x4e20

    goto :goto_5

    :cond_5
    move/from16 v10, p7

    :goto_5
    and-int/lit16 v1, v0, 0x80

    const/4 v5, 0x0

    if-eqz v1, :cond_6

    const/4 v11, 0x0

    goto :goto_6

    :cond_6
    move/from16 v11, p8

    :goto_6
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_7

    .line 18
    const-class v1, Lorg/acra/security/e;

    move-object v12, v1

    goto :goto_7

    :cond_7
    move-object/from16 v12, p9

    :goto_7
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_8

    move-object v13, v3

    goto :goto_8

    :cond_8
    move-object/from16 v13, p10

    :goto_8
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_9

    move-object v14, v3

    goto :goto_9

    :cond_9
    move-object/from16 v14, p11

    :goto_9
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_a

    const-string v1, "X.509"

    move-object v15, v1

    goto :goto_a

    :cond_a
    move-object/from16 v15, p12

    :goto_a
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_b

    const/16 v16, 0x0

    goto :goto_b

    :cond_b
    move/from16 v16, p13

    :goto_b
    and-int/lit16 v1, v0, 0x2000

    if-eqz v1, :cond_c

    const/4 v1, 0x4

    new-array v1, v1, [Lorg/acra/security/TLS;

    .line 19
    sget-object v3, Lorg/acra/security/TLS;->V1_3:Lorg/acra/security/TLS;

    aput-object v3, v1, v5

    sget-object v3, Lorg/acra/security/TLS;->V1_2:Lorg/acra/security/TLS;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lorg/acra/security/TLS;->V1_1:Lorg/acra/security/TLS;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    sget-object v3, Lorg/acra/security/TLS;->V1:Lorg/acra/security/TLS;

    aput-object v3, v1, v2

    invoke-static {v1}, Le/p/h;->f([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v17, v1

    goto :goto_c

    :cond_c
    move-object/from16 v17, p14

    :goto_c
    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_d

    .line 20
    invoke-static {}, Le/p/y;->g()Ljava/util/Map;

    move-result-object v0

    move-object/from16 v18, v0

    goto :goto_d

    :cond_d
    move-object/from16 v18, p15

    :goto_d
    move-object/from16 v3, p0

    move-object/from16 v5, p2

    .line 21
    invoke-direct/range {v3 .. v18}, Lorg/acra/config/k;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/acra/sender/HttpSender$Method;IIZLjava/lang/Class;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/List;Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->d:Ljava/lang/String;

    return-object v0
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/config/k;->b:Z

    return v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->m:Ljava/lang/String;

    return-object v0
.end method

.method public final g()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/config/k;->n:Z

    return v0
.end method

.method public final h()I
    .locals 1

    .line 1
    iget v0, p0, Lorg/acra/config/k;->g:I

    return v0
.end method

.method public final i()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/config/k;->i:Z

    return v0
.end method

.method public final j()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->p:Ljava/util/Map;

    return-object v0
.end method

.method public final k()Lorg/acra/sender/HttpSender$Method;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->f:Lorg/acra/sender/HttpSender$Method;

    return-object v0
.end method

.method public final l()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lorg/acra/security/c;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->j:Ljava/lang/Class;

    return-object v0
.end method

.method public final m()Ljava/lang/Integer;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->l:Ljava/lang/Integer;

    return-object v0
.end method

.method public final n()I
    .locals 1

    .line 1
    iget v0, p0, Lorg/acra/config/k;->h:I

    return v0
.end method

.method public final o()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/acra/security/TLS;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->o:Ljava/util/List;

    return-object v0
.end method

.method public final p()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/config/k;->c:Ljava/lang/String;

    return-object v0
.end method

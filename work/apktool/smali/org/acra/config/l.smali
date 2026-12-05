.class public final Lorg/acra/config/l;
.super Ljava/lang/Object;
.source "HttpSenderConfigurationDsl.kt"


# annotations
.annotation build Lcom/faendir/kotlin/autodsl/DslInspect;
.end annotation


# static fields
.field static final synthetic a:[Le/w/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Le/w/f<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private b:I

.field private final c:Le/u/c;

.field private d:Ljava/lang/String;

.field private final e:Le/u/c;

.field private final f:Le/u/c;

.field private final g:Le/u/c;

.field private final h:Le/u/c;

.field private final i:Le/u/c;

.field private final j:Le/u/c;

.field private final k:Le/u/c;

.field private final l:Le/u/c;

.field private final m:Le/u/c;

.field private final n:Le/u/c;

.field private final o:Le/u/c;

.field private final p:Le/u/c;

.field private final q:Le/u/c;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-class v0, Lorg/acra/config/l;

    const/16 v1, 0xe

    new-array v1, v1, [Le/w/f;

    .line 1
    new-instance v2, Le/t/d/l;

    const-string v3, "enabled"

    const-string v4, "getEnabled()Ljava/lang/Boolean;"

    const/4 v5, 0x0

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    aput-object v2, v1, v5

    .line 2
    new-instance v2, Le/t/d/l;

    const-string v3, "basicAuthLogin"

    const-string v4, "getBasicAuthLogin()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 3
    new-instance v2, Le/t/d/l;

    const-string v3, "basicAuthPassword"

    const-string v4, "getBasicAuthPassword()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 4
    new-instance v2, Le/t/d/l;

    const-string v3, "httpMethod"

    const-string v4, "getHttpMethod()Lorg/acra/sender/HttpSender$Method;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    .line 5
    new-instance v2, Le/t/d/l;

    const-string v3, "connectionTimeout"

    const-string v4, "getConnectionTimeout()Ljava/lang/Integer;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 6
    new-instance v2, Le/t/d/l;

    const-string v3, "socketTimeout"

    const-string v4, "getSocketTimeout()Ljava/lang/Integer;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    .line 7
    new-instance v2, Le/t/d/l;

    const-string v3, "dropReportsOnTimeout"

    const-string v4, "getDropReportsOnTimeout()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    .line 8
    new-instance v2, Le/t/d/l;

    const-string v3, "keyStoreFactoryClass"

    const-string v4, "getKeyStoreFactoryClass()Ljava/lang/Class;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x7

    aput-object v2, v1, v3

    .line 9
    new-instance v2, Le/t/d/l;

    const-string v3, "certificatePath"

    const-string v4, "getCertificatePath()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    .line 10
    new-instance v2, Le/t/d/l;

    const-string v3, "resCertificate"

    const-string v4, "getResCertificate()Ljava/lang/Integer;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x9

    aput-object v2, v1, v3

    .line 11
    new-instance v2, Le/t/d/l;

    const-string v3, "certificateType"

    const-string v4, "getCertificateType()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xa

    aput-object v2, v1, v3

    .line 12
    new-instance v2, Le/t/d/l;

    const-string v3, "compress"

    const-string v4, "getCompress()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xb

    aput-object v2, v1, v3

    .line 13
    new-instance v2, Le/t/d/l;

    const-string v3, "tlsProtocols"

    const-string v4, "getTlsProtocols()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xc

    aput-object v2, v1, v3

    .line 14
    new-instance v2, Le/t/d/l;

    const-string v3, "httpHeaders"

    const-string v4, "getHttpHeaders()Ljava/util/Map;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v0

    const/16 v2, 0xd

    aput-object v0, v1, v2

    sput-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lorg/acra/config/l;->b:I

    .line 3
    sget-object v0, Le/u/a;->a:Le/u/a;

    .line 4
    new-instance v0, Lorg/acra/config/l$f;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$f;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 5
    iput-object v0, p0, Lorg/acra/config/l;->c:Le/u/c;

    .line 6
    new-instance v0, Lorg/acra/config/l$g;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$g;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 7
    iput-object v0, p0, Lorg/acra/config/l;->e:Le/u/c;

    .line 8
    new-instance v0, Lorg/acra/config/l$h;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$h;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 9
    iput-object v0, p0, Lorg/acra/config/l;->f:Le/u/c;

    .line 10
    new-instance v0, Lorg/acra/config/l$i;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$i;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 11
    iput-object v0, p0, Lorg/acra/config/l;->g:Le/u/c;

    .line 12
    new-instance v0, Lorg/acra/config/l$j;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$j;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 13
    iput-object v0, p0, Lorg/acra/config/l;->h:Le/u/c;

    .line 14
    new-instance v0, Lorg/acra/config/l$k;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$k;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 15
    iput-object v0, p0, Lorg/acra/config/l;->i:Le/u/c;

    .line 16
    new-instance v0, Lorg/acra/config/l$l;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$l;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 17
    iput-object v0, p0, Lorg/acra/config/l;->j:Le/u/c;

    .line 18
    new-instance v0, Lorg/acra/config/l$m;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$m;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 19
    iput-object v0, p0, Lorg/acra/config/l;->k:Le/u/c;

    .line 20
    new-instance v0, Lorg/acra/config/l$n;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$n;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 21
    iput-object v0, p0, Lorg/acra/config/l;->l:Le/u/c;

    .line 22
    new-instance v0, Lorg/acra/config/l$a;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$a;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 23
    iput-object v0, p0, Lorg/acra/config/l;->m:Le/u/c;

    .line 24
    new-instance v0, Lorg/acra/config/l$b;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$b;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 25
    iput-object v0, p0, Lorg/acra/config/l;->n:Le/u/c;

    .line 26
    new-instance v0, Lorg/acra/config/l$c;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$c;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 27
    iput-object v0, p0, Lorg/acra/config/l;->o:Le/u/c;

    .line 28
    new-instance v0, Lorg/acra/config/l$d;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$d;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 29
    iput-object v0, p0, Lorg/acra/config/l;->p:Le/u/c;

    .line 30
    new-instance v0, Lorg/acra/config/l$e;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/l$e;-><init>(Ljava/lang/Object;Lorg/acra/config/l;)V

    .line 31
    iput-object v0, p0, Lorg/acra/config/l;->q:Le/u/c;

    return-void
.end method

.method public static final synthetic a(Lorg/acra/config/l;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/acra/config/l;->b:I

    return p0
.end method

.method public static final synthetic b(Lorg/acra/config/l;I)V
    .locals 0

    .line 1
    iput p1, p0, Lorg/acra/config/l;->b:I

    return-void
.end method


# virtual methods
.method public final c()Lorg/acra/config/k;
    .locals 22

    move-object/from16 v0, p0

    .line 1
    const-class v1, Ljava/lang/String;

    iget-object v2, v0, Lorg/acra/config/l;->d:Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_6

    const-class v2, Lorg/acra/config/k;

    const/16 v5, 0x11

    new-array v6, v5, [Ljava/lang/Class;

    .line 2
    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    aput-object v1, v6, v3

    const/4 v8, 0x2

    aput-object v1, v6, v8

    const/4 v9, 0x3

    aput-object v1, v6, v9

    const-class v10, Lorg/acra/sender/HttpSender$Method;

    const/4 v11, 0x4

    aput-object v10, v6, v11

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v12, 0x5

    aput-object v10, v6, v12

    const/4 v13, 0x6

    aput-object v10, v6, v13

    const/4 v14, 0x7

    aput-object v7, v6, v14

    const-class v15, Ljava/lang/Class;

    const/16 v16, 0x8

    aput-object v15, v6, v16

    const/16 v15, 0x9

    aput-object v1, v6, v15

    const-class v17, Ljava/lang/Integer;

    const/16 v18, 0xa

    aput-object v17, v6, v18

    const/16 v17, 0xb

    aput-object v1, v6, v17

    const/16 v1, 0xc

    aput-object v7, v6, v1

    const-class v7, Ljava/util/List;

    const/16 v19, 0xd

    aput-object v7, v6, v19

    const-class v7, Ljava/util/Map;

    const/16 v20, 0xe

    aput-object v7, v6, v20

    const/16 v7, 0xf

    aput-object v10, v6, v7

    const-class v10, Le/t/d/g;

    const/16 v21, 0x10

    aput-object v10, v6, v21

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v5, v5, [Ljava/lang/Object;

    .line 3
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->k()Ljava/lang/Boolean;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v5, v4

    iget-object v6, v0, Lorg/acra/config/l;->d:Ljava/lang/String;

    aput-object v6, v5, v3

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->d()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, v8

    .line 4
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->e()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, v9

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->m()Lorg/acra/sender/HttpSender$Method;

    move-result-object v3

    aput-object v3, v5, v11

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->i()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v12

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->p()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v13

    .line 5
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->j()Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_4

    :cond_4
    const/4 v3, 0x0

    :goto_4
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v5, v14

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->n()Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v5, v16

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->f()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, v15

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->o()Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v18

    .line 6
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->g()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, v17

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->h()Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    :cond_5
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v5, v1

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->q()Ljava/util/List;

    move-result-object v1

    aput-object v1, v5, v19

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/l;->l()Ljava/util/Map;

    move-result-object v1

    aput-object v1, v5, v20

    iget v1, v0, Lorg/acra/config/l;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v7

    const/4 v1, 0x0

    aput-object v1, v5, v21

    .line 7
    invoke-virtual {v2, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "HttpSenderConfiguration:\u2026_defaultsBitField0, null)"

    invoke-static {v1, v2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lorg/acra/config/k;

    return-object v1

    .line 8
    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "uri must be assigned."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final d()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->e:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->f:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final f()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->l:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/16 v2, 0x8

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->n:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/16 v2, 0xa

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final h()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->o:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/16 v2, 0xb

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final i()Ljava/lang/Integer;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->h:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final j()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->j:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final k()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->c:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final l()Ljava/util/Map;
    .locals 3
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
    iget-object v0, p0, Lorg/acra/config/l;->q:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/16 v2, 0xd

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method public final m()Lorg/acra/sender/HttpSender$Method;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->g:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/acra/sender/HttpSender$Method;

    return-object v0
.end method

.method public final n()Ljava/lang/Class;
    .locals 3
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
    iget-object v0, p0, Lorg/acra/config/l;->k:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x7

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    return-object v0
.end method

.method public final o()Ljava/lang/Integer;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->m:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/16 v2, 0x9

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final p()Ljava/lang/Integer;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->i:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final q()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/acra/security/TLS;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->p:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/16 v2, 0xc

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final r(Lorg/acra/sender/HttpSender$Method;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/l;->g:Le/u/c;

    sget-object v1, Lorg/acra/config/l;->a:[Le/w/f;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final s(Lorg/acra/sender/HttpSender$Method;)Lorg/acra/config/l;
    .locals 1

    const-string v0, "httpMethod"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/l;->r(Lorg/acra/sender/HttpSender$Method;)V

    return-object p0
.end method

.method public final t(Ljava/lang/String;)Lorg/acra/config/l;
    .locals 1

    const-string v0, "uri"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lorg/acra/config/l;->d:Ljava/lang/String;

    return-object p0
.end method

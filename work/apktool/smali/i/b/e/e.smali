.class public Li/b/e/e;
.super Li/b/e/d;
.source "RsaJsonWebKey.java"


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1}, Li/b/e/d;-><init>(Ljava/util/Map;)V

    const-string v0, "n"

    const/4 v1, 0x1

    .line 2
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v3

    const-string v0, "e"

    .line 3
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v4

    .line 4
    new-instance v2, Li/b/i/h;

    invoke-direct {v2}, Li/b/i/h;-><init>()V

    .line 5
    invoke-virtual {v2, v3, v4}, Li/b/i/h;->g(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/security/interfaces/RSAPublicKey;

    move-result-object v0

    iput-object v0, p0, Li/b/e/b;->e:Ljava/security/Key;

    .line 6
    invoke-virtual {p0}, Li/b/e/d;->p()V

    const-string v0, "d"

    .line 7
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 8
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v5

    const-string v0, "p"

    .line 9
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 10
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v6

    const-string v0, "q"

    .line 11
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v7

    const-string v0, "dp"

    .line 12
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v8

    const-string v0, "dq"

    .line 13
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v9

    const-string v0, "qi"

    .line 14
    invoke-virtual {p0, p1, v0, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v10

    .line 15
    invoke-virtual/range {v2 .. v10}, Li/b/i/h;->f(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/security/interfaces/RSAPrivateKey;

    move-result-object p1

    iput-object p1, p0, Li/b/e/d;->g:Ljava/security/PrivateKey;

    goto :goto_0

    .line 16
    :cond_0
    invoke-virtual {v2, v3, v5}, Li/b/i/h;->e(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/security/interfaces/RSAPrivateKey;

    move-result-object p1

    iput-object p1, p0, Li/b/e/d;->g:Ljava/security/PrivateKey;

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public f()Ljava/lang/String;
    .locals 1

    const-string v0, "RSA"

    return-object v0
.end method

.method protected q(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Li/b/e/e;->x()Ljava/security/interfaces/RSAPrivateKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateKey;->getPrivateExponent()Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "d"

    invoke-virtual {p0, p1, v2, v1}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    .line 3
    instance-of v1, v0, Ljava/security/interfaces/RSAPrivateCrtKey;

    if-eqz v1, :cond_0

    .line 4
    check-cast v0, Ljava/security/interfaces/RSAPrivateCrtKey;

    .line 5
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getPrimeP()Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "p"

    invoke-virtual {p0, p1, v2, v1}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    .line 6
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getPrimeQ()Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "q"

    invoke-virtual {p0, p1, v2, v1}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    .line 7
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getPrimeExponentP()Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "dp"

    invoke-virtual {p0, p1, v2, v1}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    .line 8
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getPrimeExponentQ()Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "dq"

    invoke-virtual {p0, p1, v2, v1}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    .line 9
    invoke-interface {v0}, Ljava/security/interfaces/RSAPrivateCrtKey;->getCrtCoefficient()Ljava/math/BigInteger;

    move-result-object v0

    const-string v1, "qi"

    invoke-virtual {p0, p1, v1, v0}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    :cond_0
    return-void
.end method

.method protected r(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Li/b/e/e;->y()Ljava/security/interfaces/RSAPublicKey;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "n"

    invoke-virtual {p0, p1, v2, v1}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    .line 3
    invoke-interface {v0}, Ljava/security/interfaces/RSAPublicKey;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object v0

    const-string v1, "e"

    invoke-virtual {p0, p1, v1, v0}, Li/b/e/d;->v(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;)V

    return-void
.end method

.method public x()Ljava/security/interfaces/RSAPrivateKey;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/e/d;->g:Ljava/security/PrivateKey;

    check-cast v0, Ljava/security/interfaces/RSAPrivateKey;

    return-object v0
.end method

.method public y()Ljava/security/interfaces/RSAPublicKey;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/e/b;->e:Ljava/security/Key;

    check-cast v0, Ljava/security/interfaces/RSAPublicKey;

    return-object v0
.end method

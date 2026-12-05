.class public Li/b/e/a;
.super Li/b/e/d;
.source "EllipticCurveJsonWebKey.java"


# instance fields
.field private l:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 4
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

    const-string v0, "crv"

    const/4 v1, 0x1

    .line 2
    invoke-static {p1, v0, v1}, Li/b/e/b;->h(Ljava/util/Map;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Li/b/e/a;->l:Ljava/lang/String;

    .line 3
    invoke-static {v0}, Li/b/i/d;->c(Ljava/lang/String;)Ljava/security/spec/ECParameterSpec;

    move-result-object v0

    const-string v2, "x"

    .line 4
    invoke-virtual {p0, p1, v2, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v2

    const-string v3, "y"

    .line 5
    invoke-virtual {p0, p1, v3, v1}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object v1

    .line 6
    new-instance v3, Li/b/i/c;

    invoke-direct {v3}, Li/b/i/c;-><init>()V

    .line 7
    invoke-virtual {v3, v2, v1, v0}, Li/b/i/c;->e(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/security/spec/ECParameterSpec;)Ljava/security/interfaces/ECPublicKey;

    move-result-object v1

    iput-object v1, p0, Li/b/e/b;->e:Ljava/security/Key;

    .line 8
    invoke-virtual {p0}, Li/b/e/d;->p()V

    const-string v1, "d"

    .line 9
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 10
    invoke-virtual {p0, p1, v1, v2}, Li/b/e/d;->s(Ljava/util/Map;Ljava/lang/String;Z)Ljava/math/BigInteger;

    move-result-object p1

    .line 11
    invoke-virtual {v3, p1, v0}, Li/b/i/c;->d(Ljava/math/BigInteger;Ljava/security/spec/ECParameterSpec;)Ljava/security/interfaces/ECPrivateKey;

    move-result-object p1

    iput-object p1, p0, Li/b/e/d;->g:Ljava/security/PrivateKey;

    :cond_0
    return-void
.end method

.method private x()I
    .locals 4

    .line 1
    invoke-virtual {p0}, Li/b/e/a;->y()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Li/b/i/d;->c(Ljava/lang/String;)Ljava/security/spec/ECParameterSpec;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/security/spec/ECParameterSpec;->getCurve()Ljava/security/spec/EllipticCurve;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/spec/EllipticCurve;->getField()Ljava/security/spec/ECField;

    move-result-object v0

    invoke-interface {v0}, Ljava/security/spec/ECField;->getFieldSize()I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    return v0
.end method


# virtual methods
.method public A()Ljava/security/interfaces/ECPrivateKey;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/e/d;->g:Ljava/security/PrivateKey;

    check-cast v0, Ljava/security/interfaces/ECPrivateKey;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    const-string v0, "EC"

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
    invoke-virtual {p0}, Li/b/e/a;->A()Ljava/security/interfaces/ECPrivateKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-direct {p0}, Li/b/e/a;->x()I

    move-result v1

    .line 3
    invoke-interface {v0}, Ljava/security/interfaces/ECPrivateKey;->getS()Ljava/math/BigInteger;

    move-result-object v0

    const-string v2, "d"

    invoke-virtual {p0, p1, v2, v0, v1}, Li/b/e/d;->w(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;I)V

    :cond_0
    return-void
.end method

.method protected r(Ljava/util/Map;)V
    .locals 4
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
    invoke-virtual {p0}, Li/b/e/a;->z()Ljava/security/interfaces/ECPublicKey;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Ljava/security/interfaces/ECPublicKey;->getW()Ljava/security/spec/ECPoint;

    move-result-object v0

    .line 3
    invoke-direct {p0}, Li/b/e/a;->x()I

    move-result v1

    .line 4
    invoke-virtual {v0}, Ljava/security/spec/ECPoint;->getAffineX()Ljava/math/BigInteger;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {p0, p1, v3, v2, v1}, Li/b/e/d;->w(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;I)V

    .line 5
    invoke-virtual {v0}, Ljava/security/spec/ECPoint;->getAffineY()Ljava/math/BigInteger;

    move-result-object v0

    const-string v2, "y"

    invoke-virtual {p0, p1, v2, v0, v1}, Li/b/e/d;->w(Ljava/util/Map;Ljava/lang/String;Ljava/math/BigInteger;I)V

    .line 6
    invoke-virtual {p0}, Li/b/e/a;->y()Ljava/lang/String;

    move-result-object v0

    const-string v1, "crv"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public y()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/e/a;->l:Ljava/lang/String;

    return-object v0
.end method

.method public z()Ljava/security/interfaces/ECPublicKey;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/e/b;->e:Ljava/security/Key;

    check-cast v0, Ljava/security/interfaces/ECPublicKey;

    return-object v0
.end method

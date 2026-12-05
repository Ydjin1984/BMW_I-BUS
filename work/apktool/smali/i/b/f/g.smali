.class public Li/b/f/g;
.super Li/b/f/a;
.source "RsaUsingShaAlgorithm.java"

# interfaces
.implements Li/b/f/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/f/g$f;,
        Li/b/f/g$e;,
        Li/b/f/g$d;,
        Li/b/f/g$c;,
        Li/b/f/g$b;,
        Li/b/f/g$a;
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "RSA"

    .line 1
    invoke-direct {p0, p1, p2, v0}, Li/b/f/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public r(Ljava/security/PrivateKey;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/security/interfaces/RSAPrivateKey;

    invoke-static {p1}, Li/b/h/d;->a(Ljava/security/interfaces/RSAKey;)V

    return-void
.end method

.method public s(Ljava/security/PublicKey;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/security/interfaces/RSAPublicKey;

    invoke-static {p1}, Li/b/h/d;->a(Ljava/security/interfaces/RSAKey;)V

    return-void
.end method

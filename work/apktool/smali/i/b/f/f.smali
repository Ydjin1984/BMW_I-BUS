.class public Li/b/f/f;
.super Li/b/c/f;
.source "PlaintextNoneAlgorithm.java"

# interfaces
.implements Li/b/f/e;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    const-string v0, "none"

    .line 2
    invoke-virtual {p0, v0}, Li/b/c/f;->h(Ljava/lang/String;)V

    .line 3
    sget-object v0, Li/b/i/g;->b:Li/b/i/g;

    invoke-virtual {p0, v0}, Li/b/c/f;->j(Li/b/i/g;)V

    return-void
.end method

.method private l(Ljava/security/Key;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1
    :cond_0
    new-instance p1, Li/b/j/g;

    const-string v0, "JWS Plaintext (alg=none) must not use a key."

    invoke-direct {p1, v0}, Li/b/j/g;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public b([BLjava/security/Key;[B)Z
    .locals 0

    .line 1
    invoke-direct {p0, p2}, Li/b/f/f;->l(Ljava/security/Key;)V

    .line 2
    array-length p1, p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public c()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public d(Ljava/security/Key;[B)[B
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Li/b/f/f;->l(Ljava/security/Key;)V

    .line 2
    sget-object p1, Li/b/j/b;->a:[B

    return-object p1
.end method

.method public e(Ljava/security/Key;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Li/b/f/f;->l(Ljava/security/Key;)V

    return-void
.end method

.method public f(Ljava/security/Key;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Li/b/f/f;->l(Ljava/security/Key;)V

    return-void
.end method

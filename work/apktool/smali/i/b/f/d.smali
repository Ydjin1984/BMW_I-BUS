.class public Li/b/f/d;
.super Li/b/h/c;
.source "JsonWebSignature.java"


# instance fields
.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/h/c;-><init>()V

    const-string v0, "UTF-8"

    .line 2
    iput-object v0, p0, Li/b/f/d;->i:Ljava/lang/String;

    const-string v0, "org.jose4j.jws.default-allow-none"

    .line 3
    invoke-static {v0}, Ljava/lang/Boolean;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4
    sget-object v0, Li/b/c/c;->b:Li/b/c/c;

    invoke-virtual {p0, v0}, Li/b/h/c;->k(Li/b/c/c;)V

    :cond_0
    return-void
.end method

.method private A()[B
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/f/d;->z()Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-static {v0}, Li/b/j/j;->a(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method private z()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 1
    invoke-virtual {p0}, Li/b/h/c;->d()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Li/b/f/d;->u()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Li/b/h/a;->b([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public B(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Li/b/h/c;->a:Li/b/a/b;

    iget-object v1, p0, Li/b/f/d;->i:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Li/b/a/b;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Li/b/f/d;->C(Ljava/lang/String;)V

    return-void
.end method

.method public C(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/f/d;->h:Ljava/lang/String;

    return-void
.end method

.method protected D([B)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Li/b/h/c;->q([B)V

    return-void
.end method

.method public E()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Li/b/f/d;->s()Li/b/f/e;

    move-result-object v0

    .line 2
    invoke-virtual {p0}, Li/b/h/c;->h()Ljava/security/Key;

    move-result-object v1

    .line 3
    invoke-virtual {p0}, Li/b/h/c;->i()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    invoke-interface {v0, v1}, Li/b/f/e;->f(Ljava/security/Key;)V

    .line 5
    :cond_0
    invoke-direct {p0}, Li/b/f/d;->A()[B

    move-result-object v2

    .line 6
    invoke-interface {v0, v1, v2}, Li/b/f/e;->d(Ljava/security/Key;[B)[B

    move-result-object v0

    .line 7
    invoke-virtual {p0, v0}, Li/b/f/d;->D([B)V

    return-void
.end method

.method public F()Z
    .locals 4

    .line 1
    invoke-virtual {p0}, Li/b/f/d;->s()Li/b/f/e;

    move-result-object v0

    .line 2
    invoke-virtual {p0}, Li/b/h/c;->h()Ljava/security/Key;

    move-result-object v1

    .line 3
    invoke-virtual {p0}, Li/b/h/c;->i()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    invoke-interface {v0, v1}, Li/b/f/e;->e(Ljava/security/Key;)V

    .line 5
    :cond_0
    iget-object v2, p0, Li/b/f/d;->j:Ljava/lang/Boolean;

    if-nez v2, :cond_1

    .line 6
    invoke-virtual {p0}, Li/b/f/d;->y()[B

    move-result-object v2

    .line 7
    invoke-direct {p0}, Li/b/f/d;->A()[B

    move-result-object v3

    .line 8
    invoke-interface {v0, v2, v1, v3}, Li/b/f/e;->b([BLjava/security/Key;[B)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Li/b/f/d;->j:Ljava/lang/Boolean;

    .line 9
    :cond_1
    iget-object v0, p0, Li/b/f/d;->j:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method protected j()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Li/b/f/d;->j:Ljava/lang/Boolean;

    return-void
.end method

.method protected n([Ljava/lang/String;)V
    .locals 2

    .line 1
    array-length v0, p1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 2
    aget-object v0, p1, v0

    invoke-virtual {p0, v0}, Li/b/h/c;->o(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 3
    aget-object v0, p1, v0

    invoke-virtual {p0, v0}, Li/b/f/d;->B(Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Li/b/h/c;->a:Li/b/a/b;

    const/4 v1, 0x2

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Li/b/a/b;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Li/b/f/d;->D([B)V

    return-void

    .line 5
    :cond_0
    new-instance p1, Li/b/j/h;

    const-string v0, "A JWS Compact Serialization must have exactly 3 parts separated by period (\'.\') characters"

    invoke-direct {p1, v0}, Li/b/j/h;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public s()Li/b/f/e;
    .locals 2

    .line 1
    invoke-virtual {p0}, Li/b/h/c;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Li/b/h/c;->b()Li/b/c/c;

    move-result-object v1

    invoke-virtual {v1, v0}, Li/b/c/c;->a(Ljava/lang/String;)V

    .line 3
    invoke-static {}, Li/b/c/e;->a()Li/b/c/e;

    move-result-object v1

    .line 4
    invoke-virtual {v1}, Li/b/c/e;->b()Li/b/c/d;

    move-result-object v1

    .line 5
    invoke-virtual {v1, v0}, Li/b/c/d;->a(Ljava/lang/String;)Li/b/c/a;

    move-result-object v0

    check-cast v0, Li/b/f/e;

    return-object v0

    .line 6
    :cond_0
    new-instance v0, Li/b/j/f;

    const-string v1, "Signature algorithm header (alg) not set."

    invoke-direct {v0, v1}, Li/b/j/f;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public t()Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Li/b/f/d;->E()V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 2
    invoke-direct {p0}, Li/b/f/d;->z()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Li/b/f/d;->v()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Li/b/h/a;->b([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Li/b/h/c;->a:Li/b/a/b;

    iget-object v1, p0, Li/b/f/d;->h:Ljava/lang/String;

    invoke-virtual {p0}, Li/b/f/d;->x()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Li/b/a/b;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public v()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Li/b/h/c;->a:Li/b/a/b;

    invoke-virtual {p0}, Li/b/f/d;->y()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Li/b/a/b;->e([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public w()Ljava/lang/String;
    .locals 2

    const-string v0, "org.jose4j.jws.getPayload-skip-verify"

    .line 1
    invoke-static {v0}, Ljava/lang/Boolean;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Li/b/f/d;->F()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    new-instance v0, Li/b/j/e;

    const-string v1, "JWS signature is invalid."

    invoke-direct {v0, v1}, Li/b/j/e;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3
    :cond_1
    :goto_0
    iget-object v0, p0, Li/b/f/d;->h:Ljava/lang/String;

    return-object v0
.end method

.method public x()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/f/d;->i:Ljava/lang/String;

    return-object v0
.end method

.method protected y()[B
    .locals 1

    .line 1
    invoke-virtual {p0}, Li/b/h/c;->g()[B

    move-result-object v0

    return-object v0
.end method

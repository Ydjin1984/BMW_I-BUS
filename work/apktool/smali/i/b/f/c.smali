.class public Li/b/f/c;
.super Li/b/c/f;
.source "HmacUsingShaAlgorithm.java"

# interfaces
.implements Li/b/f/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/f/c$c;,
        Li/b/f/c$b;,
        Li/b/f/c$a;
    }
.end annotation


# instance fields
.field private f:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    .line 2
    invoke-virtual {p0, p1}, Li/b/c/f;->h(Ljava/lang/String;)V

    .line 3
    invoke-virtual {p0, p2}, Li/b/c/f;->i(Ljava/lang/String;)V

    .line 4
    sget-object p1, Li/b/i/g;->c:Li/b/i/g;

    invoke-virtual {p0, p1}, Li/b/c/f;->j(Li/b/i/g;)V

    const-string p1, "oct"

    .line 5
    invoke-virtual {p0, p1}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 6
    iput p3, p0, Li/b/f/c;->f:I

    return-void
.end method

.method private l(Ljava/security/Key;)Ljavax/crypto/Mac;
    .locals 1

    .line 1
    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Li/b/k/a;->a(Ljava/lang/String;Ljava/security/Key;)Ljavax/crypto/Mac;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public b([BLjava/security/Key;[B)Z
    .locals 1

    .line 1
    instance-of v0, p2, Ljavax/crypto/SecretKey;

    if-eqz v0, :cond_0

    .line 2
    invoke-direct {p0, p2}, Li/b/f/c;->l(Ljava/security/Key;)Ljavax/crypto/Mac;

    move-result-object p2

    .line 3
    invoke-virtual {p2, p3}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p2

    .line 4
    invoke-static {p1, p2}, Li/b/j/b;->f([B[B)Z

    move-result p1

    return p1

    .line 5
    :cond_0
    new-instance p1, Li/b/j/g;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " cannot be used for HMAC verification."

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Li/b/j/g;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Mac"

    invoke-static {v1, v0}, Li/b/c/b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public d(Ljava/security/Key;[B)[B
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Li/b/f/c;->l(Ljava/security/Key;)Ljavax/crypto/Mac;

    move-result-object p1

    .line 2
    invoke-virtual {p1, p2}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1

    return-object p1
.end method

.method public e(Ljava/security/Key;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Li/b/f/c;->m(Ljava/security/Key;)V

    return-void
.end method

.method public f(Ljava/security/Key;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Li/b/f/c;->m(Ljava/security/Key;)V

    return-void
.end method

.method m(Ljava/security/Key;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 1
    invoke-interface {p1}, Ljava/security/Key;->getEncoded()[B

    move-result-object p1

    invoke-static {p1}, Li/b/j/b;->b([B)I

    move-result p1

    .line 2
    iget v0, p0, Li/b/f/c;->f:I

    if-lt p1, v0, :cond_0

    return-void

    .line 3
    :cond_0
    new-instance v0, Li/b/j/g;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "A key of the same size as the hash output (i.e. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Li/b/f/c;->f:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " bits for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Li/b/c/f;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") or larger MUST be used with the HMAC SHA algorithms but this key is only "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bits"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Li/b/j/g;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4
    :cond_1
    new-instance p1, Li/b/j/g;

    const-string v0, "key is null"

    invoke-direct {p1, v0}, Li/b/j/g;-><init>(Ljava/lang/String;)V

    throw p1
.end method

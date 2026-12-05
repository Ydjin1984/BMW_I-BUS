.class public abstract Li/b/d/q;
.super Li/b/c/f;
.source "WrappingKeyManagementAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# instance fields
.field protected final f:Li/c/b;

.field private g:Ljava/security/spec/AlgorithmParameterSpec;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    .line 2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Li/c/c;->f(Ljava/lang/Class;)Li/c/b;

    move-result-object v0

    iput-object v0, p0, Li/b/d/q;->f:Li/c/b;

    .line 3
    invoke-virtual {p0, p1}, Li/b/c/f;->i(Ljava/lang/String;)V

    .line 4
    invoke-virtual {p0, p2}, Li/b/c/f;->h(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method l(Ljavax/crypto/Cipher;ILjava/security/Key;)V
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/d/q;->g:Ljava/security/spec/AlgorithmParameterSpec;

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p1, p2, p3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p1, p2, p3, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    :goto_0
    return-void
.end method

.method protected m(Ljava/security/Key;Li/b/d/h;[B)Li/b/d/i;
    .locals 2

    .line 1
    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Li/b/d/f;->a(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x3

    .line 2
    :try_start_0
    invoke-virtual {p0, v0, v1, p1}, Li/b/d/q;->l(Ljavax/crypto/Cipher;ILjava/security/Key;)V

    .line 3
    invoke-virtual {p2}, Li/b/d/h;->a()Ljava/lang/String;

    move-result-object p1

    .line 4
    new-instance p2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {p2, p3, p1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0, p2}, Ljavax/crypto/Cipher;->wrap(Ljava/security/Key;)[B

    move-result-object p1

    .line 5
    new-instance p2, Li/b/d/i;

    invoke-direct {p2, p3, p1}, Li/b/d/i;-><init>([B[B)V
    :try_end_0
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    .line 6
    :goto_0
    new-instance p2, Li/b/j/h;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unable to encrypt the Content Encryption Key: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Li/b/j/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public n(Ljava/security/Key;Li/b/d/h;Li/b/h/b;[B)Li/b/d/i;
    .locals 0

    if-nez p4, :cond_0

    .line 1
    invoke-virtual {p2}, Li/b/d/h;->b()I

    move-result p3

    invoke-static {p3}, Li/b/j/b;->e(I)[B

    move-result-object p4

    .line 2
    :cond_0
    invoke-virtual {p0, p1, p2, p4}, Li/b/d/q;->m(Ljava/security/Key;Li/b/d/h;[B)Li/b/d/i;

    move-result-object p1

    return-object p1
.end method

.method public o(Ljava/security/spec/AlgorithmParameterSpec;)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/d/q;->g:Ljava/security/spec/AlgorithmParameterSpec;

    return-void
.end method

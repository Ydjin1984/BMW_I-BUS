.class public Li/b/d/p;
.super Ljava/lang/Object;
.source "SimpleAeadCipher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/p$a;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Li/b/d/p;->a:Ljava/lang/String;

    .line 3
    iput p2, p0, Li/b/d/p;->b:I

    return-void
.end method

.method private b(Ljava/security/Key;[BI)Ljavax/crypto/Cipher;
    .locals 3

    .line 1
    iget-object v0, p0, Li/b/d/p;->a:Ljava/lang/String;

    invoke-static {v0}, Li/b/d/f;->a(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 2
    :try_start_0
    new-instance v1, Ljavax/crypto/spec/GCMParameterSpec;

    iget v2, p0, Li/b/d/p;->b:I

    invoke-static {v2}, Li/b/j/b;->a(I)I

    move-result v2

    invoke-direct {v1, v2, p2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    .line 3
    invoke-virtual {v0, p3, p1, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 4
    new-instance p2, Li/b/j/h;

    invoke-virtual {p1}, Ljava/security/InvalidAlgorithmParameterException;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Li/b/j/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 5
    new-instance p2, Li/b/j/h;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid key for "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Li/b/d/p;->a:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Li/b/j/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private d(Ljavax/crypto/Cipher;[B)V
    .locals 1

    if-eqz p2, :cond_0

    .line 1
    array-length v0, p2

    if-lez v0, :cond_0

    .line 2
    invoke-virtual {p1, p2}, Ljavax/crypto/Cipher;->updateAAD([B)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Ljava/security/Key;[B[B[B)Li/b/d/p$a;
    .locals 1

    const/4 v0, 0x1

    .line 1
    invoke-direct {p0, p1, p2, v0}, Li/b/d/p;->b(Ljava/security/Key;[BI)Ljavax/crypto/Cipher;

    move-result-object p1

    .line 2
    invoke-direct {p0, p1, p4}, Li/b/d/p;->d(Ljavax/crypto/Cipher;[B)V

    .line 3
    :try_start_0
    invoke-virtual {p1, p3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1
    :try_end_0
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    new-instance p2, Li/b/d/p$a;

    invoke-direct {p2}, Li/b/d/p$a;-><init>()V

    .line 5
    array-length p3, p1

    iget p4, p0, Li/b/d/p;->b:I

    sub-int/2addr p3, p4

    const/4 p4, 0x0

    .line 6
    invoke-static {p1, p4, p3}, Li/b/j/b;->g([BII)[B

    move-result-object p4

    invoke-static {p2, p4}, Li/b/d/p$a;->a(Li/b/d/p$a;[B)[B

    .line 7
    iget p4, p0, Li/b/d/p;->b:I

    invoke-static {p1, p3, p4}, Li/b/j/b;->g([BII)[B

    move-result-object p1

    invoke-static {p2, p1}, Li/b/d/p$a;->b(Li/b/d/p$a;[B)[B

    return-object p2

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 8
    :goto_0
    new-instance p2, Li/b/j/h;

    invoke-virtual {p1}, Ljava/security/GeneralSecurityException;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Li/b/j/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public c(Li/c/b;IILjava/lang/String;)Z
    .locals 3

    .line 1
    iget-object v0, p0, Li/b/d/p;->a:Ljava/lang/String;

    invoke-static {v0, p2}, Li/b/d/e;->a(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    new-array v0, v0, [B

    .line 2
    fill-array-data v0, :array_0

    const/4 v1, 0x3

    new-array v1, v1, [B

    .line 3
    fill-array-data v1, :array_1

    .line 4
    new-array p2, p2, [B

    .line 5
    new-array p3, p3, [B

    .line 6
    :try_start_0
    new-instance v2, Li/b/i/a;

    invoke-direct {v2, p2}, Li/b/i/a;-><init>([B)V

    invoke-virtual {p0, v2, p3, v0, v1}, Li/b/d/p;->a(Ljava/security/Key;[B[B[B)Li/b/d/p$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p2

    .line 7
    invoke-static {p2}, Li/b/j/d;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "{} is not available ({})."

    invoke-interface {p1, p3, p4, p2}, Li/c/b;->c(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1

    nop

    :array_0
    .array-data 1
        0x70t
        0x6ct
        0x61t
        0x69t
        0x6et
        0x74t
        0x65t
        0x78t
        0x74t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x61t
        0x61t
        0x64t
    .end array-data
.end method

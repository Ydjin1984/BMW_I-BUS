.class public Lcom/e39/ak/e39ibus/app/g1;
.super Ljava/lang/Object;
.source "DeCryptor.java"


# instance fields
.field private a:Ljava/security/KeyStore;

.field b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "40zh58t49d7wdw9h34hbf"

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/g1;->b:Ljava/lang/String;

    .line 3
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/g1;->d()V

    return-void
.end method

.method private b(Ljava/lang/String;)Ljavax/crypto/SecretKey;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/g1;->a:Ljava/security/KeyStore;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object p1

    check-cast p1, Ljava/security/KeyStore$SecretKeyEntry;

    invoke-virtual {p1}, Ljava/security/KeyStore$SecretKeyEntry;->getSecretKey()Ljavax/crypto/SecretKey;

    move-result-object p1

    return-object p1
.end method

.method private d()V
    .locals 2

    const-string v0, "AndroidKeyStore"

    .line 1
    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/g1;->a:Ljava/security/KeyStore;

    const/4 v1, 0x0

    .line 2
    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;[B[B)Ljava/lang/String;
    .locals 5

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, ""

    const/4 v2, 0x2

    const/16 v3, 0x17

    if-lt v0, v3, :cond_2

    const-string v0, "AES/GCM/NoPadding"

    .line 2
    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 3
    new-instance v3, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v4, 0x80

    invoke-direct {v3, v4, p3}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    .line 4
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/g1;->a:Ljava/security/KeyStore;

    invoke-virtual {v4}, Ljava/security/KeyStore;->aliases()Ljava/util/Enumeration;

    .line 5
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/g1;->a:Ljava/security/KeyStore;

    invoke-virtual {v4, p1}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 6
    :try_start_0
    array-length p3, p3

    if-eqz p3, :cond_0

    .line 7
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/g1;->c(Ljava/lang/String;)Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p3

    invoke-virtual {v0, v2, p3, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-object v1

    :catch_0
    move-exception p1

    .line 8
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1

    .line 9
    :cond_1
    :goto_0
    :try_start_1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/g1;->b(Ljava/lang/String;)Ljavax/crypto/SecretKey;

    move-result-object p3

    invoke-virtual {v0, v2, p3, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 10
    :catch_1
    :try_start_2
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/g1;->c(Ljava/lang/String;)Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p1

    invoke-virtual {v0, v2, p1, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1

    .line 12
    :cond_2
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/g1;->a:Ljava/security/KeyStore;

    const/4 v0, 0x0

    invoke-virtual {p3, p1, v0}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object p3

    check-cast p3, Ljava/security/KeyStore$PrivateKeyEntry;

    .line 13
    invoke-virtual {p3}, Ljava/security/KeyStore$PrivateKeyEntry;->getPrivateKey()Ljava/security/PrivateKey;

    move-result-object p3

    check-cast p3, Ljava/security/interfaces/RSAPrivateKey;

    const-string v0, "RSA/ECB/PKCS1Padding"

    const-string v3, "AndroidOpenSSL"

    .line 14
    invoke-static {v0, v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 15
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/g1;->a:Ljava/security/KeyStore;

    invoke-virtual {v3, p1}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    return-object v1

    .line 16
    :cond_3
    invoke-virtual {v0, v2, p3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 17
    :goto_1
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    const-string p3, "UTF-8"

    invoke-direct {p1, p2, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p1
.end method

.method c(Ljava/lang/String;)Ljavax/crypto/spec/SecretKeySpec;
    .locals 3

    .line 1
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/g1;->b:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/16 v2, 0x10

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const-string v1, "AES"

    invoke-direct {v0, p1, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    return-object v0
.end method

.class public abstract Lorg/acra/security/BaseKeyStoreFactory;
.super Ljava/lang/Object;
.source "BaseKeyStoreFactory.kt"

# interfaces
.implements Lorg/acra/security/c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/security/BaseKeyStoreFactory$Type;,
        Lorg/acra/security/BaseKeyStoreFactory$a;
    }
.end annotation


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "certificateType"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lorg/acra/security/BaseKeyStoreFactory;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected abstract a(Landroid/content/Context;)Ljava/io/InputStream;
.end method

.method protected final b()Ljava/lang/String;
    .locals 2

    .line 1
    invoke-static {}, Ljava/security/KeyStore;->getDefaultType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getDefaultType()"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method protected final c()[C
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public create(Landroid/content/Context;)Ljava/security/KeyStore;
    .locals 5

    const-string v0, "Could not load keystore"

    const-string v1, "context"

    invoke-static {p1, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/security/BaseKeyStoreFactory;->a(Landroid/content/Context;)Ljava/io/InputStream;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 2
    :try_start_0
    invoke-virtual {p0}, Lorg/acra/security/BaseKeyStoreFactory;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object p1

    .line 3
    invoke-virtual {p0}, Lorg/acra/security/BaseKeyStoreFactory;->d()Lorg/acra/security/BaseKeyStoreFactory$Type;

    move-result-object v3

    sget-object v4, Lorg/acra/security/BaseKeyStoreFactory$a;->a:[I

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v3, v4, v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    const/4 v4, 0x2

    if-eq v3, v4, :cond_0

    goto :goto_1

    .line 4
    :cond_0
    invoke-virtual {p0}, Lorg/acra/security/BaseKeyStoreFactory;->c()[C

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    goto :goto_1

    .line 5
    :cond_1
    iget-object v3, p0, Lorg/acra/security/BaseKeyStoreFactory;->a:Ljava/lang/String;

    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v3

    .line 6
    invoke-virtual {v3, v2}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v3

    .line 7
    invoke-virtual {p1, v1, v1}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    const-string v4, "ca"

    .line 8
    invoke-virtual {p1, v4, v3}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 9
    :try_start_1
    sget-object v3, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v4, Lorg/acra/a;->c:Ljava/lang/String;

    .line 10
    invoke-interface {v3, v4, v0, p1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p1

    .line 11
    sget-object v3, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v4, Lorg/acra/a;->c:Ljava/lang/String;

    .line 12
    invoke-interface {v3, v4, v0, p1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_2
    move-exception p1

    .line 13
    sget-object v3, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v4, Lorg/acra/a;->c:Ljava/lang/String;

    .line 14
    invoke-interface {v3, v4, v0, p1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_3
    move-exception p1

    .line 15
    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v4, "Could not load certificate"

    .line 16
    invoke-interface {v0, v3, v4, p1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    move-object p1, v1

    .line 17
    :goto_1
    invoke-static {v2, v1}, Le/s/b;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v1, p1

    goto :goto_3

    :goto_2
    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v2, p1}, Le/s/b;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_2
    :goto_3
    return-object v1
.end method

.method protected final d()Lorg/acra/security/BaseKeyStoreFactory$Type;
    .locals 1

    .line 1
    sget-object v0, Lorg/acra/security/BaseKeyStoreFactory$Type;->CERTIFICATE:Lorg/acra/security/BaseKeyStoreFactory$Type;

    return-object v0
.end method

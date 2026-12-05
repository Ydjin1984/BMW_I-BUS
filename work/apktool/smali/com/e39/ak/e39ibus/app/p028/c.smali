.class public Lcom/e39/ak/e39ibus/app/p028/c;
.super Ljava/lang/Object;
.source "c.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/p028/c$d;,
        Lcom/e39/ak/e39ibus/app/p028/c$c;
    }
.end annotation


# static fields
.field static final a:Ljava/lang/String; = "c"


# instance fields
.field public b:Z

.field c:Landroid/content/Context;

.field d:Landroid/app/Activity;

.field e:Landroid/content/SharedPreferences;

.field f:Lcom/e39/ak/e39ibus/app/e1;

.field g:Ljava/lang/String;

.field h:Lcom/e39/ak/e39ibus/app/p028/a;

.field i:I

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:I

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:Lcom/e39/ak/e39ibus/app/j1;

.field private r:Lcom/e39/ak/e39ibus/app/g1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e35a938230125L    # 3.7075453848539804E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->b:Z

    const/4 v1, 0x0

    .line 3
    iput v1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->i:I

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    .line 5
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->d:Landroid/app/Activity;

    .line 6
    sget-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->h:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    .line 7
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->d:Landroid/app/Activity;

    new-instance v2, Lcom/e39/ak/e39ibus/app/p028/c$a;

    invoke-direct {v2, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/c$a;-><init>(Lcom/e39/ak/e39ibus/app/p028/c;Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p2, 0x2

    .line 8
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v2

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->c:Ljava/lang/String;

    .line 9
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v0

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->d:Ljava/lang/String;

    const/4 p2, 0x4

    .line 10
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v0

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->e:Ljava/lang/String;

    const/4 p2, 0x3

    .line 11
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v0

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->f:Ljava/lang/String;

    const/4 p2, 0x5

    .line 12
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v0

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->g:Ljava/lang/String;

    .line 13
    new-instance p2, Lcom/e39/ak/e39ibus/app/j1;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/j1;-><init>()V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->q:Lcom/e39/ak/e39ibus/app/j1;

    .line 14
    :try_start_0
    new-instance p2, Lcom/e39/ak/e39ibus/app/g1;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/g1;-><init>()V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->r:Lcom/e39/ak/e39ibus/app/g1;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    goto :goto_0

    :catch_2
    move-exception p2

    goto :goto_0

    :catch_3
    move-exception p2

    .line 15
    :goto_0
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    const-wide v2, 0x2d5e36af38230125L    # 3.708036024535952E-90

    .line 16
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 17
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 18
    iget-object p2, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->k:Ljava/lang/String;

    .line 19
    iget p1, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    iput p1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->l:I

    .line 20
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 21
    sget-object p2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e36ae38230125L    # 3.7080341518654102E-90

    .line 22
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    sget-object p2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e36a838230125L    # 3.708022915842159E-90

    .line 24
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->l()Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5e36aa38230125L    # 3.7080266611832427E-90

    .line 26
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_5

    if-eqz v0, :cond_0

    .line 27
    :try_start_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 28
    invoke-static {}, Landroid/os/Build;->getSerial()Ljava/lang/String;

    move-result-object p2
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_5

    goto :goto_2

    :catch_4
    move-exception v0

    const-wide v1, 0x2d5e36a238230125L    # 3.7080116798189077E-90

    .line 29
    :try_start_3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    :cond_0
    :goto_2
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 32
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->m:Ljava/lang/String;

    .line 33
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 34
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e369138230125L    # 3.707979844419696E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->n:Ljava/lang/String;

    .line 36
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->m:Ljava/lang/String;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->h:Lcom/e39/ak/e39ibus/app/p028/a;
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_3

    :catch_5
    move-exception p1

    .line 37
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :goto_3
    return-void
.end method

.method public static native JjEw21yA([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native ZnndT4t80([Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public static native aQmcxS5k9pL([Ljava/lang/Object;)Ljava/lang/String;
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->j:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->k:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic d(Lcom/e39/ak/e39ibus/app/p028/c;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->l:I

    return p0
.end method

.method public static native do84BxL1nR()Ljava/lang/String;
.end method

.method static synthetic e(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->m:Ljava/lang/String;

    return-object p0
.end method

.method public static native eru38zdIx3([Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public static native ez8ak29V(I)[I
.end method

.method static synthetic f(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->n:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic g(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->o:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic h(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->p:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic i(Lcom/e39/ak/e39ibus/app/p028/c;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/p028/c;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic j(Lcom/e39/ak/e39ibus/app/p028/c;)Lcom/e39/ak/e39ibus/app/j1;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->q:Lcom/e39/ak/e39ibus/app/j1;

    return-object p0
.end method

.method private k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-wide v0, 0x2d5e354638230125L    # 3.7073599904703346E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->q:Lcom/e39/ak/e39ibus/app/j1;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    .line 3
    invoke-virtual {v1, p2, p1, v2}, Lcom/e39/ak/e39ibus/app/j1;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)[B

    move-result-object p1

    const/4 p2, 0x0

    .line 4
    invoke-static {p1, p2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/security/UnrecoverableEntryException; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljava/security/NoSuchProviderException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    goto :goto_0

    :catch_3
    move-exception p1

    .line 5
    :goto_0
    invoke-virtual {p1}, Ljava/security/GeneralSecurityException;->printStackTrace()V

    goto :goto_2

    :catch_4
    move-exception p1

    goto :goto_1

    :catch_5
    move-exception p1

    goto :goto_1

    :catch_6
    move-exception p1

    goto :goto_1

    :catch_7
    move-exception p1

    goto :goto_1

    :catch_8
    move-exception p1

    goto :goto_1

    :catch_9
    move-exception p1

    goto :goto_1

    :catch_a
    move-exception p1

    .line 6
    :goto_1
    sget-object p2, Lcom/e39/ak/e39ibus/app/p028/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e354138230125L    # 3.707350627117625E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-object v0
.end method

.method public static l()Ljava/lang/String;
    .locals 8

    const-wide v0, 0x2d5e351f38230125L    # 3.7072869563192014E-90

    .line 1
    :try_start_0
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-wide v1, 0x2d5e350338230125L    # 3.707234521544029E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    const-wide v6, 0x2d5e35ff38230125L    # 3.7077064345205818E-90

    .line 3
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-wide v6, 0x2d5e35f738230125L    # 3.7076914531562468E-90

    .line 4
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    new-array v3, v2, [Ljava/lang/Object;

    const-wide v6, 0x2d5e35f638230125L    # 3.707689580485705E-90

    .line 5
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :cond_0
    const-wide v6, 0x2d5e35e138230125L    # 3.7076502544043255E-90

    .line 6
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-array v3, v2, [Ljava/lang/Object;

    const-wide v6, 0x2d5e35e038230125L    # 3.7076483817337836E-90

    .line 7
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :cond_1
    const-wide v6, 0x2d5e35d438230125L    # 3.707625909687281E-90

    .line 8
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    new-array v2, v2, [Ljava/lang/Object;

    const-wide v3, 0x2d5e35d738230125L    # 3.7076315276989067E-90

    .line 9
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    :cond_2
    const-wide v0, 0x2d5e35c638230125L    # 3.707599692299695E-90

    .line 10
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 11
    sget-object v3, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    :cond_3
    const-wide v0, 0x2d5e35c138230125L    # 3.7075903289469854E-90

    .line 12
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-wide v0, 0x2d5e35c038230125L    # 3.7075884562764435E-90

    .line 13
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-wide v0, 0x2d5e35b838230125L    # 3.7075734749121085E-90

    .line 15
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    :cond_4
    :goto_0
    const-wide v0, 0x2d5e35b038230125L    # 3.7075584935477735E-90

    .line 16
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method public static m([ILjava/lang/String;)Ljava/lang/String;
    .locals 4

    const-wide v0, 0x2d5e369338230125L    # 3.7079835897607796E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, p0, v1

    add-int/lit8 v0, v0, -0x30

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    rem-int v3, v1, v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    xor-int/2addr v0, v3

    int-to-char v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static native wIl30UcaA([Ljava/lang/Object;)I
.end method


# virtual methods
.method public a()V
    .locals 4

    .line 1
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e369238230125L    # 3.7079817170902377E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    return-void
.end method

.method public native drzi3zFjdu7r([Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public native iEj6vpS2Y([Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public native lLwM3j7Sz([Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public n()V
    .locals 9

    .line 1
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    const/4 v2, 0x0

    :goto_0
    const-wide/16 v3, 0x64

    const/4 v5, 0x2

    if-ge v2, v5, :cond_1

    .line 4
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->w()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 5
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_1

    :catch_0
    move-exception v6

    .line 6
    :try_start_2
    invoke-virtual {v6}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 7
    :goto_1
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-nez v6, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8
    :cond_1
    :goto_2
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v2, :cond_8

    .line 9
    new-instance v2, Landroid/content/Intent;

    const-wide v6, 0x2d5e368038230125L    # 3.707948009020484E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v5, :cond_3

    .line 11
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/t1/c;->g:Z

    .line 12
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V

    .line 13
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->s(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    const-wide/16 v7, 0x1f4

    .line 14
    :try_start_3
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :catch_1
    move-exception v7

    .line 15
    :try_start_4
    invoke-virtual {v7}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 16
    :goto_4
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    if-nez v7, :cond_2

    goto :goto_5

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 17
    :cond_3
    :goto_5
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/t1/d;->f0:Z

    if-eqz v6, :cond_4

    const-wide v3, 0x2d5e356138230125L    # 3.7074105525749652E-90

    .line 18
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    const v4, 0x7f12030b

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_9

    .line 19
    :cond_4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v5, :cond_6

    .line 20
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->w()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 21
    :try_start_5
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_7

    :catch_2
    move-exception v6

    .line 22
    :try_start_6
    invoke-virtual {v6}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 23
    :goto_7
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-nez v6, :cond_5

    goto :goto_8

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 24
    :cond_6
    :goto_8
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v0, :cond_7

    const-wide v3, 0x2d5e355438230125L    # 3.707386207857921E-90

    .line 25
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    const v4, 0x7f12011b

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 26
    :cond_7
    :goto_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    invoke-virtual {v0, v2}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 27
    :cond_8
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v2, 0x2d5e354b38230125L    # 3.707369353823044E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    if-eq v0, v2, :cond_9

    .line 28
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->F0:[I

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_a

    .line 29
    :cond_9
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->G0:[I

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_a

    :catch_3
    move-exception v0

    .line 30
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_a
    return-void
.end method

.method public o()V
    .locals 3

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v0

    .line 2
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v1, :cond_0

    .line 3
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->o:Ljava/lang/String;

    .line 4
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->d:Ljava/lang/String;

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->p:Ljava/lang/String;

    .line 5
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_1

    .line 6
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->j:Ljava/lang/String;

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/c$c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/e39/ak/e39ibus/app/p028/c$c;-><init>(Lcom/e39/ak/e39ibus/app/p028/c;Lcom/e39/ak/e39ibus/app/p028/c$a;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    return-void
.end method

.method public p()V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/c$d;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/p028/c$d;-><init>(Lcom/e39/ak/e39ibus/app/p028/c;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public q(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->b:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c;->d:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/c$b;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/c$b;-><init>(Lcom/e39/ak/e39ibus/app/p028/c;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    const/4 p1, 0x1

    .line 4
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/p028/c;->b:Z

    return-void
.end method

.method public native uH8euzg3rDd6([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
.end method

.class public final Lcom/e39/ak/e39ibus/app/p028/i;
.super Ljava/lang/Object;
.source "c2.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/p028/i$b;,
        Lcom/e39/ak/e39ibus/app/p028/i$a;
    }
.end annotation


# static fields
.field public static final a:Lcom/e39/ak/e39ibus/app/p028/i$a;

.field private static final b:Ljava/lang/String;


# instance fields
.field private c:Landroid/content/Context;

.field private d:Landroid/app/Activity;

.field private e:Landroid/content/SharedPreferences;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:I

.field private k:Ljava/lang/String;

.field private l:Lcom/e39/ak/e39ibus/app/p028/a;

.field private m:Z

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private final p:Lcom/e39/ak/e39ibus/app/j1;

.field private q:Lcom/e39/ak/e39ibus/app/g1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/i$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/i$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lcom/e39/ak/e39ibus/app/p028/i;->a:Lcom/e39/ak/e39ibus/app/p028/i$a;

    const-wide v0, 0x2d5e6faa38230125L    # 3.73535266973031E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 2
    const-class v0, Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/p028/i;->b:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 5

    const-wide v0, 0x2d5e68eb38230125L    # 3.7321185677044888E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5e68dc38230125L    # 3.7320904776463606E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->d:Landroid/app/Activity;

    .line 3
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/a;

    const-wide v0, 0x2d5e68d738230125L    # 3.7320811142936512E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->l:Lcom/e39/ak/e39ibus/app/p028/a;

    const/4 p1, 0x1

    .line 4
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->m:Z

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->c:Landroid/content/Context;

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->h:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-wide v2, 0x2d5e68d638230125L    # 3.7320792416231094E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->e:Landroid/content/SharedPreferences;

    .line 6
    sget-object p2, Lcom/e39/ak/e39ibus/app/p028/i;->a:Lcom/e39/ak/e39ibus/app/p028/i$a;

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v0

    const-wide v2, 0x2d5e68a338230125L    # 3.7319837354254736E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v2

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e689738230125L    # 3.731961263378971E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v2}, Lcom/e39/ak/e39ibus/app/p028/i$a;->a([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->c:Ljava/lang/String;

    .line 7
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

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

    .line 8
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

    .line 9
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

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->g:Ljava/lang/String;

    .line 11
    new-instance p2, Lcom/e39/ak/e39ibus/app/j1;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/j1;-><init>()V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->p:Lcom/e39/ak/e39ibus/app/j1;

    .line 12
    :try_start_0
    new-instance p2, Lcom/e39/ak/e39ibus/app/g1;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/g1;-><init>()V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->q:Lcom/e39/ak/e39ibus/app/g1;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 13
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p2

    .line 14
    invoke-virtual {p2}, Ljava/security/KeyStoreException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p2

    .line 15
    invoke-virtual {p2}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception p2

    .line 16
    invoke-virtual {p2}, Ljava/security/cert/CertificateException;->printStackTrace()V

    :goto_0
    const-wide v2, 0x2d5e6f6f38230125L    # 3.7352421821683394E-90

    .line 17
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->o:Ljava/lang/String;

    .line 18
    :try_start_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->c:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p2

    .line 19
    iget-object v0, p2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->g:Ljava/lang/String;

    .line 20
    iget p2, p2, Landroid/content/pm/PackageInfo;->versionCode:I

    iput p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->j:I

    .line 21
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 22
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e6f6e38230125L    # 3.7352403094977975E-90

    .line 23
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e6f6838230125L    # 3.7352290734745463E-90

    .line 25
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->l()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e6f6a38230125L    # 3.73523281881563E-90

    .line 27
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Le/y/f;->d(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_5

    if-eqz p1, :cond_0

    .line 28
    :try_start_2
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt p1, v1, :cond_0

    .line 29
    invoke-static {}, Landroid/os/Build;->getSerial()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_5

    goto :goto_1

    :catch_4
    move-exception p1

    const-wide v1, 0x2d5e6f6238230125L    # 3.735217837451295E-90

    .line 30
    :try_start_3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    :cond_0
    :goto_1
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e6f5138230125L    # 3.735186002052083E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->k:Ljava/lang/String;

    .line 34
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 35
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x20

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->n:Ljava/lang/String;

    .line 37
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->k:Ljava/lang/String;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->l:Lcom/e39/ak/e39ibus/app/p028/a;

    .line 38
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/p028/i;->o()V
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_2

    :catch_5
    move-exception p1

    .line 39
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public static final synthetic a(Lcom/e39/ak/e39ibus/app/p028/i;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/p028/i;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->n:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic c(Lcom/e39/ak/e39ibus/app/p028/i;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->j:I

    return p0
.end method

.method public static final synthetic d(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->g:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic e(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->f:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic f(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->k:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic g(Lcom/e39/ak/e39ibus/app/p028/i;)Lcom/e39/ak/e39ibus/app/j1;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->p:Lcom/e39/ak/e39ibus/app/j1;

    return-object p0
.end method

.method public static final synthetic h(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->h:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic i(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->i:Ljava/lang/String;

    return-object p0
.end method

.method private final j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-wide v0, 0x2d5e6f0938230125L    # 3.735051169773068E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->p:Lcom/e39/ak/e39ibus/app/j1;

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/i;->c:Landroid/content/Context;

    invoke-virtual {v1, p2, p1, v2}, Lcom/e39/ak/e39ibus/app/j1;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)[B

    move-result-object p1

    const/4 p2, 0x0

    .line 4
    invoke-static {p1, p2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x2d5e6f0838230125L    # 3.735049297102526E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/security/UnrecoverableEntryException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/NoSuchProviderException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 5
    invoke-virtual {p1}, Ljavax/crypto/BadPaddingException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 6
    invoke-virtual {p1}, Ljavax/crypto/IllegalBlockSizeException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 7
    invoke-virtual {p1}, Ljava/security/SignatureException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception p1

    .line 8
    invoke-virtual {p1}, Ljava/security/InvalidAlgorithmParameterException;->printStackTrace()V

    :catch_4
    :goto_0
    return-object v0
.end method


# virtual methods
.method public final k()Landroid/app/Activity;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->d:Landroid/app/Activity;

    return-object v0
.end method

.method public final l()Lcom/e39/ak/e39ibus/app/p028/a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->l:Lcom/e39/ak/e39ibus/app/p028/a;

    return-object v0
.end method

.method public final m()Landroid/content/Context;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->c:Landroid/content/Context;

    return-object v0
.end method

.method public final n()Landroid/content/SharedPreferences;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->e:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public final o()V
    .locals 4

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v0

    .line 2
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 3
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->h:Ljava/lang/String;

    .line 4
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->d:Ljava/lang/String;

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->i:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 5
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_2

    .line 6
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->e:Ljava/lang/String;

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/i;->i:Ljava/lang/String;

    .line 7
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x7

    if-ne v1, v3, :cond_3

    .line 8
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i;->f:Ljava/lang/String;

    .line 9
    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/i$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/p028/i$b;-><init>(Lcom/e39/ak/e39ibus/app/p028/i;)V

    new-array v1, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_3
    return-void
.end method

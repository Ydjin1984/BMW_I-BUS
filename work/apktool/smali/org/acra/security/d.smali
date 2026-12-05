.class public final Lorg/acra/security/d;
.super Ljava/lang/Object;
.source "KeyStoreHelper.kt"


# static fields
.field public static final a:Lorg/acra/security/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/acra/security/d;

    invoke-direct {v0}, Lorg/acra/security/d;-><init>()V

    sput-object v0, Lorg/acra/security/d;->a:Lorg/acra/security/d;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lorg/acra/config/f;)Ljava/security/KeyStore;
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    const-class v0, Lorg/acra/config/k;

    invoke-static {p2, v0}, Lorg/acra/config/b;->b(Lorg/acra/config/f;Ljava/lang/Class;)Lorg/acra/config/c;

    move-result-object p2

    .line 2
    check-cast p2, Lorg/acra/config/k;

    .line 3
    invoke-virtual {p2}, Lorg/acra/config/k;->l()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Lorg/acra/security/d$a;->c:Lorg/acra/security/d$a;

    invoke-static {v0, v1}, Lorg/acra/i/f;->b(Ljava/lang/Class;Le/t/c/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/acra/security/c;

    invoke-interface {v0, p1}, Lorg/acra/security/c;->create(Landroid/content/Context;)Ljava/security/KeyStore;

    move-result-object v0

    if-nez v0, :cond_2

    .line 4
    invoke-virtual {p2}, Lorg/acra/config/k;->m()Ljava/lang/Integer;

    move-result-object v1

    .line 5
    invoke-virtual {p2}, Lorg/acra/config/k;->d()Ljava/lang/String;

    move-result-object v2

    .line 6
    invoke-virtual {p2}, Lorg/acra/config/k;->f()Ljava/lang/String;

    move-result-object p2

    if-eqz v1, :cond_0

    .line 7
    new-instance v0, Lorg/acra/security/g;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {v0, p2, v1}, Lorg/acra/security/g;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, p1}, Lorg/acra/security/BaseKeyStoreFactory;->create(Landroid/content/Context;)Ljava/security/KeyStore;

    move-result-object v0

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v3, 0x0

    const-string v4, "asset://"

    .line 8
    invoke-static {v2, v4, v0, v1, v3}, Le/y/f;->j(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9
    new-instance v0, Lorg/acra/security/a;

    const/16 v1, 0x8

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "this as java.lang.String).substring(startIndex)"

    invoke-static {v1, v2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p2, v1}, Lorg/acra/security/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/acra/security/BaseKeyStoreFactory;->create(Landroid/content/Context;)Ljava/security/KeyStore;

    move-result-object p1

    goto :goto_0

    .line 10
    :cond_1
    new-instance v0, Lorg/acra/security/b;

    invoke-direct {v0, p2, v2}, Lorg/acra/security/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/acra/security/BaseKeyStoreFactory;->create(Landroid/content/Context;)Ljava/security/KeyStore;

    move-result-object p1

    :goto_0
    move-object v0, p1

    :cond_2
    :goto_1
    return-object v0
.end method

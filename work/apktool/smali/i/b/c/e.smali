.class public Li/b/c/e;
.super Ljava/lang/Object;
.source "AlgorithmFactoryFactory.java"


# static fields
.field private static final a:Li/c/b;

.field private static final b:Li/b/c/e;


# instance fields
.field private c:Li/b/c/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li/b/c/d<",
            "Li/b/f/e;",
            ">;"
        }
    .end annotation
.end field

.field private d:Li/b/c/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li/b/c/d<",
            "Li/b/d/m;",
            ">;"
        }
    .end annotation
.end field

.field private e:Li/b/c/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li/b/c/d<",
            "Li/b/d/g;",
            ">;"
        }
    .end annotation
.end field

.field private f:Li/b/c/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li/b/c/d<",
            "Li/b/l/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-class v0, Li/b/c/e;

    invoke-static {v0}, Li/c/c;->f(Ljava/lang/Class;)Li/c/b;

    move-result-object v0

    sput-object v0, Li/b/c/e;->a:Li/c/b;

    .line 2
    new-instance v0, Li/b/c/e;

    invoke-direct {v0}, Li/b/c/e;-><init>()V

    sput-object v0, Li/b/c/e;->b:Li/b/c/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-direct {p0}, Li/b/c/e;->c()V

    return-void
.end method

.method public static a()Li/b/c/e;
    .locals 1

    .line 1
    sget-object v0, Li/b/c/e;->b:Li/b/c/e;

    return-object v0
.end method

.method private c()V
    .locals 7

    const-string v0, "java.version"

    .line 1
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "java.vendor"

    .line 2
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "java.home"

    .line 3
    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 4
    invoke-static {}, Ljava/security/Security;->getProviders()[Ljava/security/Provider;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 5
    sget-object v4, Li/b/c/e;->a:Li/c/b;

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v3, v5, v0

    const-string v0, "Initializing jose4j (running with Java {} from {} at {} with {} security providers installed)..."

    invoke-interface {v4, v0, v5}, Li/c/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 7
    new-instance v2, Li/b/c/d;

    const-class v3, Li/b/f/e;

    const-string v5, "alg"

    invoke-direct {v2, v5, v3}, Li/b/c/d;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iput-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    .line 8
    new-instance v3, Li/b/f/f;

    invoke-direct {v3}, Li/b/f/f;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 9
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/c$a;

    invoke-direct {v3}, Li/b/f/c$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 10
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/c$b;

    invoke-direct {v3}, Li/b/f/c$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 11
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/c$c;

    invoke-direct {v3}, Li/b/f/c$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 12
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/b$a;

    invoke-direct {v3}, Li/b/f/b$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 13
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/b$b;

    invoke-direct {v3}, Li/b/f/b$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 14
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/b$c;

    invoke-direct {v3}, Li/b/f/b$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 15
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/g$d;

    invoke-direct {v3}, Li/b/f/g$d;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 16
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/g$e;

    invoke-direct {v3}, Li/b/f/g$e;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 17
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/g$f;

    invoke-direct {v3}, Li/b/f/g$f;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 18
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/g$a;

    invoke-direct {v3}, Li/b/f/g$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 19
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/g$b;

    invoke-direct {v3}, Li/b/f/g$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 20
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    new-instance v3, Li/b/f/g$c;

    invoke-direct {v3}, Li/b/f/g$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 21
    iget-object v2, p0, Li/b/c/e;->c:Li/b/c/d;

    invoke-virtual {v2}, Li/b/c/d;->b()Ljava/util/Set;

    move-result-object v2

    const-string v3, "JWS signature algorithms: {}"

    invoke-interface {v4, v3, v2}, Li/c/b;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 22
    new-instance v2, Li/b/c/d;

    const-class v3, Li/b/d/m;

    invoke-direct {v2, v5, v3}, Li/b/c/d;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iput-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    .line 23
    new-instance v3, Li/b/d/o$a;

    invoke-direct {v3}, Li/b/d/o$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 24
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/o$c;

    invoke-direct {v3}, Li/b/d/o$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 25
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/o$b;

    invoke-direct {v3}, Li/b/d/o$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 26
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/j;

    invoke-direct {v3}, Li/b/d/j;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 27
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/d$a;

    invoke-direct {v3}, Li/b/d/d$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 28
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/d$b;

    invoke-direct {v3}, Li/b/d/d$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 29
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/d$c;

    invoke-direct {v3}, Li/b/d/d$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 30
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/k;

    invoke-direct {v3}, Li/b/d/k;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 31
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/l$a;

    invoke-direct {v3}, Li/b/d/l$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 32
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/l$b;

    invoke-direct {v3}, Li/b/d/l$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 33
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/l$c;

    invoke-direct {v3}, Li/b/d/l$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 34
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/n$a;

    invoke-direct {v3}, Li/b/d/n$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 35
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/n$b;

    invoke-direct {v3}, Li/b/d/n$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 36
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/n$c;

    invoke-direct {v3}, Li/b/d/n$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 37
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/c$a;

    invoke-direct {v3}, Li/b/d/c$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 38
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/c$b;

    invoke-direct {v3}, Li/b/d/c$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 39
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    new-instance v3, Li/b/d/c$c;

    invoke-direct {v3}, Li/b/d/c$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 40
    iget-object v2, p0, Li/b/c/e;->d:Li/b/c/d;

    invoke-virtual {v2}, Li/b/c/d;->b()Ljava/util/Set;

    move-result-object v2

    const-string v3, "JWE key management algorithms: {}"

    invoke-interface {v4, v3, v2}, Li/c/b;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 41
    new-instance v2, Li/b/c/d;

    const-class v3, Li/b/d/g;

    const-string v5, "enc"

    invoke-direct {v2, v5, v3}, Li/b/c/d;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iput-object v2, p0, Li/b/c/e;->e:Li/b/c/d;

    .line 42
    new-instance v3, Li/b/d/a$a;

    invoke-direct {v3}, Li/b/d/a$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 43
    iget-object v2, p0, Li/b/c/e;->e:Li/b/c/d;

    new-instance v3, Li/b/d/a$b;

    invoke-direct {v3}, Li/b/d/a$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 44
    iget-object v2, p0, Li/b/c/e;->e:Li/b/c/d;

    new-instance v3, Li/b/d/a$c;

    invoke-direct {v3}, Li/b/d/a$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 45
    iget-object v2, p0, Li/b/c/e;->e:Li/b/c/d;

    new-instance v3, Li/b/d/b$a;

    invoke-direct {v3}, Li/b/d/b$a;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 46
    iget-object v2, p0, Li/b/c/e;->e:Li/b/c/d;

    new-instance v3, Li/b/d/b$b;

    invoke-direct {v3}, Li/b/d/b$b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 47
    iget-object v2, p0, Li/b/c/e;->e:Li/b/c/d;

    new-instance v3, Li/b/d/b$c;

    invoke-direct {v3}, Li/b/d/b$c;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 48
    iget-object v2, p0, Li/b/c/e;->e:Li/b/c/d;

    invoke-virtual {v2}, Li/b/c/d;->b()Ljava/util/Set;

    move-result-object v2

    const-string v3, "JWE content encryption algorithms: {}"

    invoke-interface {v4, v3, v2}, Li/c/b;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 49
    new-instance v2, Li/b/c/d;

    const-class v3, Li/b/l/a;

    const-string v5, "zip"

    invoke-direct {v2, v5, v3}, Li/b/c/d;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    iput-object v2, p0, Li/b/c/e;->f:Li/b/c/d;

    .line 50
    new-instance v3, Li/b/l/b;

    invoke-direct {v3}, Li/b/l/b;-><init>()V

    invoke-virtual {v2, v3}, Li/b/c/d;->d(Li/b/c/a;)V

    .line 51
    iget-object v2, p0, Li/b/c/e;->f:Li/b/c/d;

    invoke-virtual {v2}, Li/b/c/d;->b()Ljava/util/Set;

    move-result-object v2

    const-string v3, "JWE compression algorithms: {}"

    invoke-interface {v4, v3, v2}, Li/c/b;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "Initialized jose4j in {}ms"

    invoke-interface {v4, v1, v0}, Li/c/b;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public b()Li/b/c/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Li/b/c/d<",
            "Li/b/f/e;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Li/b/c/e;->c:Li/b/c/d;

    return-object v0
.end method

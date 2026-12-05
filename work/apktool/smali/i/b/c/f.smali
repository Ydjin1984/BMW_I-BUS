.class public abstract Li/b/c/f;
.super Ljava/lang/Object;
.source "AlgorithmInfo.java"

# interfaces
.implements Li/b/c/a;


# instance fields
.field protected final a:Li/c/b;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Li/b/i/g;

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Li/c/c;->f(Ljava/lang/Class;)Li/c/b;

    move-result-object v0

    iput-object v0, p0, Li/b/c/f;->a:Li/c/b;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/c/f;->b:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/c/f;->c:Ljava/lang/String;

    return-object v0
.end method

.method public h(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/c/f;->b:Ljava/lang/String;

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/c/f;->c:Ljava/lang/String;

    return-void
.end method

.method public j(Li/b/i/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/c/f;->d:Li/b/i/g;

    return-void
.end method

.method public k(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/c/f;->e:Ljava/lang/String;

    return-void
.end method

.class public Li/b/d/k;
.super Li/b/c/f;
.source "EcdhKeyAgreementAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# instance fields
.field f:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    const-string v0, "enc"

    .line 2
    iput-object v0, p0, Li/b/d/k;->f:Ljava/lang/String;

    const-string v0, "ECDH-ES"

    .line 3
    invoke-virtual {p0, v0}, Li/b/c/f;->h(Ljava/lang/String;)V

    const-string v0, "ECDH"

    .line 4
    invoke-virtual {p0, v0}, Li/b/c/f;->i(Ljava/lang/String;)V

    const-string v0, "EC"

    .line 5
    invoke-virtual {p0, v0}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 6
    sget-object v0, Li/b/i/g;->d:Li/b/i/g;

    invoke-virtual {p0, v0}, Li/b/c/f;->j(Li/b/i/g;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Li/b/d/k;-><init>()V

    .line 8
    iput-object p1, p0, Li/b/d/k;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 2

    .line 1
    new-instance v0, Li/b/i/c;

    invoke-direct {v0}, Li/b/i/c;-><init>()V

    .line 2
    invoke-virtual {v0}, Li/b/i/c;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeyAgreement"

    invoke-static {v1, v0}, Li/b/c/b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

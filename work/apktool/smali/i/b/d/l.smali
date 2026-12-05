.class public Li/b/d/l;
.super Li/b/c/f;
.source "EcdhKeyAgreementWithAesKeyWrapAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/l$c;,
        Li/b/d/l$b;,
        Li/b/d/l$a;
    }
.end annotation


# instance fields
.field private f:Li/b/d/d;

.field private g:Li/b/d/h;

.field private h:Li/b/d/k;


# direct methods
.method public constructor <init>(Ljava/lang/String;Li/b/d/d;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    .line 2
    invoke-virtual {p0, p1}, Li/b/c/f;->h(Ljava/lang/String;)V

    const-string p1, "N/A"

    .line 3
    invoke-virtual {p0, p1}, Li/b/c/f;->i(Ljava/lang/String;)V

    const-string p1, "EC"

    .line 4
    invoke-virtual {p0, p1}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 5
    sget-object p1, Li/b/i/g;->d:Li/b/i/g;

    invoke-virtual {p0, p1}, Li/b/c/f;->j(Li/b/i/g;)V

    .line 6
    iput-object p2, p0, Li/b/d/l;->f:Li/b/d/d;

    .line 7
    new-instance p1, Li/b/d/k;

    const-string v0, "alg"

    invoke-direct {p1, v0}, Li/b/d/k;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Li/b/d/l;->h:Li/b/d/k;

    .line 8
    new-instance p1, Li/b/d/h;

    invoke-virtual {p2}, Li/b/d/d;->p()I

    move-result p2

    const-string v0, "AES"

    invoke-direct {p1, p2, v0}, Li/b/d/h;-><init>(ILjava/lang/String;)V

    iput-object p1, p0, Li/b/d/l;->g:Li/b/d/h;

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/d/l;->h:Li/b/d/k;

    invoke-virtual {v0}, Li/b/d/k;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Li/b/d/l;->f:Li/b/d/d;

    invoke-virtual {v0}, Li/b/d/d;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

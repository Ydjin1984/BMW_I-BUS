.class public Li/b/d/d;
.super Li/b/d/q;
.source "AesKeyWrapManagementAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/d$c;,
        Li/b/d/d$b;,
        Li/b/d/d$a;
    }
.end annotation


# instance fields
.field h:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const-string v0, "AESWrap"

    .line 1
    invoke-direct {p0, v0, p1}, Li/b/d/q;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "oct"

    .line 2
    invoke-virtual {p0, p1}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 3
    sget-object p1, Li/b/i/g;->c:Li/b/i/g;

    invoke-virtual {p0, p1}, Li/b/c/f;->j(Li/b/i/g;)V

    .line 4
    iput p2, p0, Li/b/d/d;->h:I

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Li/b/d/d;->p()I

    move-result v0

    .line 2
    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Cipher"

    .line 3
    invoke-static {v2, v1}, Li/b/c/b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1, v0}, Li/b/d/e;->a(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method p()I
    .locals 1

    .line 1
    iget v0, p0, Li/b/d/d;->h:I

    return v0
.end method

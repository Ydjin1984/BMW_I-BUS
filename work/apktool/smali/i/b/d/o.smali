.class public Li/b/d/o;
.super Li/b/d/q;
.source "RsaKeyManagementAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/o$a;,
        Li/b/d/o$b;,
        Li/b/d/o$c;
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Li/b/d/q;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "RSA"

    .line 2
    invoke-virtual {p0, p1}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 3
    sget-object p1, Li/b/i/g;->d:Li/b/i/g;

    invoke-virtual {p0, p1}, Li/b/c/f;->j(Li/b/i/g;)V

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 2

    const/4 v0, 0x0

    .line 1
    :try_start_0
    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Li/b/d/f;->a(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1
    :try_end_0
    .catch Li/b/j/h; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

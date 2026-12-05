.class public Li/b/d/a;
.super Li/b/c/f;
.source "AesCbcHmacSha2ContentEncryptionAlgorithm.java"

# interfaces
.implements Li/b/d/g;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/a$c;,
        Li/b/d/a$b;,
        Li/b/d/a$a;
    }
.end annotation


# instance fields
.field private final f:Ljava/lang/String;

.field private final g:I

.field private final h:Li/b/d/h;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    .line 2
    invoke-virtual {p0, p1}, Li/b/c/f;->h(Ljava/lang/String;)V

    .line 3
    new-instance p1, Li/b/d/h;

    const-string v0, "AES"

    invoke-direct {p1, p2, v0}, Li/b/d/h;-><init>(ILjava/lang/String;)V

    iput-object p1, p0, Li/b/d/a;->h:Li/b/d/h;

    .line 4
    iput-object p3, p0, Li/b/d/a;->f:Ljava/lang/String;

    .line 5
    iput p4, p0, Li/b/d/a;->g:I

    const-string p1, "AES/CBC/PKCS5Padding"

    .line 6
    invoke-virtual {p0, p1}, Li/b/c/f;->i(Ljava/lang/String;)V

    .line 7
    sget-object p1, Li/b/i/g;->c:Li/b/i/g;

    invoke-virtual {p0, p1}, Li/b/c/f;->j(Li/b/i/g;)V

    .line 8
    invoke-virtual {p0, v0}, Li/b/c/f;->k(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Li/b/d/a;->l()Li/b/d/h;

    move-result-object v0

    invoke-virtual {v0}, Li/b/d/h;->b()I

    move-result v0

    .line 2
    div-int/lit8 v0, v0, 0x2

    .line 3
    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Li/b/d/e;->a(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public l()Li/b/d/h;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/d/a;->h:Li/b/d/h;

    return-object v0
.end method

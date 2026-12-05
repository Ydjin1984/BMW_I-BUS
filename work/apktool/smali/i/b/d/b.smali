.class public Li/b/d/b;
.super Li/b/c/f;
.source "AesGcmContentEncryptionAlgorithm.java"

# interfaces
.implements Li/b/d/g;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/b$a;,
        Li/b/d/b$b;,
        Li/b/d/b$c;
    }
.end annotation


# instance fields
.field private f:Li/b/d/h;

.field private g:Li/b/d/p;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    .line 2
    invoke-virtual {p0, p1}, Li/b/c/f;->h(Ljava/lang/String;)V

    const-string p1, "AES/GCM/NoPadding"

    .line 3
    invoke-virtual {p0, p1}, Li/b/c/f;->i(Ljava/lang/String;)V

    .line 4
    sget-object p1, Li/b/i/g;->c:Li/b/i/g;

    invoke-virtual {p0, p1}, Li/b/c/f;->j(Li/b/i/g;)V

    const-string p1, "AES"

    .line 5
    invoke-virtual {p0, p1}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 6
    new-instance v0, Li/b/d/h;

    invoke-static {p2}, Li/b/j/b;->c(I)I

    move-result p2

    invoke-direct {v0, p2, p1}, Li/b/d/h;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Li/b/d/b;->f:Li/b/d/h;

    .line 7
    new-instance p1, Li/b/d/p;

    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x10

    invoke-direct {p1, p2, v0}, Li/b/d/p;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Li/b/d/b;->g:Li/b/d/p;

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 5

    .line 1
    invoke-virtual {p0}, Li/b/d/b;->l()Li/b/d/h;

    move-result-object v0

    invoke-virtual {v0}, Li/b/d/h;->b()I

    move-result v0

    .line 2
    iget-object v1, p0, Li/b/d/b;->g:Li/b/d/p;

    iget-object v2, p0, Li/b/c/f;->a:Li/c/b;

    invoke-virtual {p0}, Li/b/c/f;->a()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc

    invoke-virtual {v1, v2, v0, v4, v3}, Li/b/d/p;->c(Li/c/b;IILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public l()Li/b/d/h;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/d/b;->f:Li/b/d/h;

    return-object v0
.end method

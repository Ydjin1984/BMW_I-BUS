.class public Li/b/d/c;
.super Li/b/c/f;
.source "AesGcmKeyEncryptionAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/d/c$c;,
        Li/b/d/c$b;,
        Li/b/d/c$a;
    }
.end annotation


# instance fields
.field private f:Li/b/d/p;

.field private g:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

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

    const-string p1, "oct"

    .line 5
    invoke-virtual {p0, p1}, Li/b/c/f;->k(Ljava/lang/String;)V

    .line 6
    new-instance p1, Li/b/d/p;

    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    invoke-direct {p1, v0, v1}, Li/b/d/p;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Li/b/d/c;->f:Li/b/d/p;

    .line 7
    iput p2, p0, Li/b/d/c;->g:I

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 5

    .line 1
    iget-object v0, p0, Li/b/d/c;->f:Li/b/d/p;

    iget-object v1, p0, Li/b/c/f;->a:Li/c/b;

    iget v2, p0, Li/b/d/c;->g:I

    invoke-virtual {p0}, Li/b/c/f;->a()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xc

    invoke-virtual {v0, v1, v2, v4, v3}, Li/b/d/p;->c(Li/c/b;IILjava/lang/String;)Z

    move-result v0

    return v0
.end method

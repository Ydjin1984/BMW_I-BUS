.class public Li/b/a/b;
.super Ljava/lang/Object;
.source "Base64Url.java"


# instance fields
.field private a:Li/b/a/c/a/a/a/a/a;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Li/b/a/c/a/a/a/a/a;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Li/b/a/c/a/a/a/a/a;-><init>(I[BZ)V

    iput-object v0, p0, Li/b/a/b;->a:Li/b/a/c/a/a/a/a/a;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)[B
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/a/b;->a:Li/b/a/c/a/a/a/a/a;

    invoke-virtual {v0, p1}, Li/b/a/c/a/a/a/a/b;->d(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Li/b/a/b;->a(Ljava/lang/String;)[B

    move-result-object p1

    .line 2
    invoke-static {p1, p2}, Li/b/j/j;->e([BLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "UTF-8"

    .line 1
    invoke-virtual {p0, p1, v0}, Li/b/a/b;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p1, p2}, Li/b/j/j;->b(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    .line 2
    invoke-virtual {p0, p1}, Li/b/a/b;->e([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public e([B)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/a/b;->a:Li/b/a/c/a/a/a/a/a;

    invoke-virtual {v0, p1}, Li/b/a/c/a/a/a/a/b;->h([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public f(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "UTF-8"

    .line 1
    invoke-virtual {p0, p1, v0}, Li/b/a/b;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

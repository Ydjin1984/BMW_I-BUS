.class public abstract Li/b/h/c;
.super Ljava/lang/Object;
.source "JsonWebStructure.java"


# instance fields
.field protected a:Li/b/a/b;

.field protected b:Li/b/h/b;

.field private c:[B

.field private d:Ljava/security/Key;

.field protected e:Z

.field protected f:Ljava/lang/String;

.field private g:Li/b/c/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Li/b/a/b;

    invoke-direct {v0}, Li/b/a/b;-><init>()V

    iput-object v0, p0, Li/b/h/c;->a:Li/b/a/b;

    .line 3
    new-instance v0, Li/b/h/b;

    invoke-direct {v0}, Li/b/h/b;-><init>()V

    iput-object v0, p0, Li/b/h/c;->b:Li/b/h/b;

    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Li/b/h/c;->e:Z

    .line 5
    sget-object v0, Li/b/c/c;->a:Li/b/c/c;

    iput-object v0, p0, Li/b/h/c;->g:Li/b/c/c;

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 2
    :cond_0
    new-instance p1, Li/b/j/h;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " cannot be empty."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Li/b/j/h;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected b()Li/b/c/c;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->g:Li/b/c/c;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    const-string v0, "alg"

    .line 1
    invoke-virtual {p0, v0}, Li/b/h/c;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->b:Li/b/h/b;

    invoke-virtual {v0}, Li/b/h/b;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public e(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->b:Li/b/h/b;

    invoke-virtual {v0, p1}, Li/b/h/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public f()Li/b/h/b;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->b:Li/b/h/b;

    return-object v0
.end method

.method protected g()[B
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->c:[B

    return-object v0
.end method

.method public h()Ljava/security/Key;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->d:Ljava/security/Key;

    return-object v0
.end method

.method public i()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Li/b/h/c;->e:Z

    return v0
.end method

.method protected abstract j()V
.end method

.method public k(Li/b/c/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/h/c;->g:Li/b/c/c;

    return-void
.end method

.method public l(Ljava/lang/String;)V
    .locals 1

    const-string v0, "alg"

    .line 1
    invoke-virtual {p0, v0, p1}, Li/b/h/c;->p(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public m(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {p1}, Li/b/h/a;->a(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-virtual {p0, v0}, Li/b/h/c;->n([Ljava/lang/String;)V

    .line 3
    iput-object p1, p0, Li/b/h/c;->f:Ljava/lang/String;

    return-void
.end method

.method protected abstract n([Ljava/lang/String;)V
.end method

.method protected o(Ljava/lang/String;)V
    .locals 1

    const-string v0, "Encoded Header"

    .line 1
    invoke-virtual {p0, p1, v0}, Li/b/h/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Li/b/h/c;->b:Li/b/h/b;

    invoke-virtual {v0, p1}, Li/b/h/b;->d(Ljava/lang/String;)V

    return-void
.end method

.method public p(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->b:Li/b/h/b;

    invoke-virtual {v0, p1, p2}, Li/b/h/b;->g(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected q([B)V
    .locals 0

    .line 1
    iput-object p1, p0, Li/b/h/c;->c:[B

    return-void
.end method

.method public r(Ljava/security/Key;)V
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/c;->d:Ljava/security/Key;

    if-nez p1, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_2

    .line 2
    invoke-virtual {p0}, Li/b/h/c;->j()V

    .line 3
    :cond_2
    iput-object p1, p0, Li/b/h/c;->d:Ljava/security/Key;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Li/b/h/c;->f()Li/b/h/b;

    move-result-object v1

    invoke-virtual {v1}, Li/b/h/b;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    iget-object v1, p0, Li/b/h/c;->f:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "->"

    .line 4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Li/b/h/c;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

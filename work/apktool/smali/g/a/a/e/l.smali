.class public Lg/a/a/e/l;
.super Ljava/lang/Object;
.source "ZipModel.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private b:Ljava/util/List;

.field private c:Lg/a/a/e/b;

.field private d:Lg/a/a/e/d;

.field private e:Lg/a/a/e/i;

.field private f:Lg/a/a/e/j;

.field private g:Z

.field private h:J

.field private i:Ljava/lang/String;

.field private j:Z

.field private k:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 2
    iput-wide v0, p0, Lg/a/a/e/l;->h:J

    return-void
.end method


# virtual methods
.method public a()Lg/a/a/e/b;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/l;->c:Lg/a/a/e/b;

    return-object v0
.end method

.method public b()Lg/a/a/e/d;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/l;->d:Lg/a/a/e/d;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/l;->k:Ljava/lang/String;

    return-object v0
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public d()Ljava/util/List;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/l;->b:Ljava/util/List;

    return-object v0
.end method

.method public e()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lg/a/a/e/l;->h:J

    return-wide v0
.end method

.method public f()Lg/a/a/e/i;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/l;->e:Lg/a/a/e/i;

    return-object v0
.end method

.method public g()Lg/a/a/e/j;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/l;->f:Lg/a/a/e/j;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/l;->i:Ljava/lang/String;

    return-object v0
.end method

.method public i()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lg/a/a/e/l;->g:Z

    return v0
.end method

.method public j()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lg/a/a/e/l;->j:Z

    return v0
.end method

.method public k(Lg/a/a/e/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/l;->c:Lg/a/a/e/b;

    return-void
.end method

.method public l(Lg/a/a/e/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/l;->d:Lg/a/a/e/d;

    return-void
.end method

.method public m(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/l;->k:Ljava/lang/String;

    return-void
.end method

.method public n(Ljava/util/List;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/l;->b:Ljava/util/List;

    return-void
.end method

.method public o(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lg/a/a/e/l;->g:Z

    return-void
.end method

.method public p(J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lg/a/a/e/l;->h:J

    return-void
.end method

.method public q(Lg/a/a/e/i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/l;->e:Lg/a/a/e/i;

    return-void
.end method

.method public r(Lg/a/a/e/j;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/l;->f:Lg/a/a/e/j;

    return-void
.end method

.method public s(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lg/a/a/e/l;->j:Z

    return-void
.end method

.method public t(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/l;->i:Ljava/lang/String;

    return-void
.end method

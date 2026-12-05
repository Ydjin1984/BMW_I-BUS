.class public Lg/a/a/e/m;
.super Ljava/lang/Object;
.source "ZipParameters.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private b:I

.field private c:I

.field private d:Z

.field private e:I

.field private f:Z

.field private g:[C

.field private h:I

.field private i:Z

.field private j:Ljava/lang/String;

.field private k:Ljava/util/TimeZone;

.field private l:I

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    .line 2
    iput v0, p0, Lg/a/a/e/m;->b:I

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lg/a/a/e/m;->d:Z

    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Lg/a/a/e/m;->f:Z

    const/4 v1, -0x1

    .line 5
    iput v1, p0, Lg/a/a/e/m;->e:I

    .line 6
    iput v1, p0, Lg/a/a/e/m;->h:I

    .line 7
    iput-boolean v0, p0, Lg/a/a/e/m;->i:Z

    .line 8
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    iput-object v0, p0, Lg/a/a/e/m;->k:Ljava/util/TimeZone;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    .line 1
    iget v0, p0, Lg/a/a/e/m;->h:I

    return v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lg/a/a/e/m;->c:I

    return v0
.end method

.method public c()I
    .locals 1

    .line 1
    iget v0, p0, Lg/a/a/e/m;->b:I

    return v0
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/m;->m:Ljava/lang/String;

    return-object v0
.end method

.method public e()I
    .locals 1

    .line 1
    iget v0, p0, Lg/a/a/e/m;->e:I

    return v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/m;->n:Ljava/lang/String;

    return-object v0
.end method

.method public g()[C
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/m;->g:[C

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/m;->j:Ljava/lang/String;

    return-object v0
.end method

.method public i()I
    .locals 1

    .line 1
    iget v0, p0, Lg/a/a/e/m;->l:I

    return v0
.end method

.method public j()Ljava/util/TimeZone;
    .locals 1

    .line 1
    iget-object v0, p0, Lg/a/a/e/m;->k:Ljava/util/TimeZone;

    return-object v0
.end method

.method public k()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lg/a/a/e/m;->d:Z

    return v0
.end method

.method public l()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lg/a/a/e/m;->o:Z

    return v0
.end method

.method public m(I)V
    .locals 0

    .line 1
    iput p1, p0, Lg/a/a/e/m;->h:I

    return-void
.end method

.method public n(I)V
    .locals 0

    .line 1
    iput p1, p0, Lg/a/a/e/m;->c:I

    return-void
.end method

.method public o(I)V
    .locals 0

    .line 1
    iput p1, p0, Lg/a/a/e/m;->b:I

    return-void
.end method

.method public p(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lg/a/a/e/m;->d:Z

    return-void
.end method

.method public q(I)V
    .locals 0

    .line 1
    iput p1, p0, Lg/a/a/e/m;->e:I

    return-void
.end method

.method public r(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 1
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-virtual {p0, p1}, Lg/a/a/e/m;->s([C)V

    return-void
.end method

.method public s([C)V
    .locals 0

    .line 1
    iput-object p1, p0, Lg/a/a/e/m;->g:[C

    return-void
.end method

.method public t(I)V
    .locals 0

    .line 1
    iput p1, p0, Lg/a/a/e/m;->l:I

    return-void
.end method

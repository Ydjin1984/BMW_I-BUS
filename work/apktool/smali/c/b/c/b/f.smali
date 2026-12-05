.class abstract Lc/b/c/b/f;
.super Lc/b/c/b/h;
.source "AbstractMapBasedMultimap.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/b/c/b/f$a;,
        Lc/b/c/b/f$b;,
        Lc/b/c/b/f$d;,
        Lc/b/c/b/f$c;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lc/b/c/b/h<",
        "TK;TV;>;",
        "Ljava/io/Serializable;"
    }
.end annotation


# instance fields
.field private transient d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TK;",
            "Ljava/util/Collection<",
            "TV;>;>;"
        }
    .end annotation
.end field

.field private transient e:I


# direct methods
.method protected constructor <init>(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "TK;",
            "Ljava/util/Collection<",
            "TV;>;>;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lc/b/c/b/h;-><init>()V

    .line 2
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    invoke-static {v0}, Lc/b/c/a/c;->a(Z)V

    .line 3
    iput-object p1, p0, Lc/b/c/b/f;->d:Ljava/util/Map;

    return-void
.end method

.method static synthetic g(Lc/b/c/b/f;)Ljava/util/Map;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/b/c/b/f;->d:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic h(Ljava/util/Collection;)Ljava/util/Iterator;
    .locals 0

    .line 1
    invoke-static {p0}, Lc/b/c/b/f;->p(Ljava/util/Collection;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method static synthetic i(Lc/b/c/b/f;)I
    .locals 2

    .line 1
    iget v0, p0, Lc/b/c/b/f;->e:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lc/b/c/b/f;->e:I

    return v0
.end method

.method static synthetic j(Lc/b/c/b/f;)I
    .locals 2

    .line 1
    iget v0, p0, Lc/b/c/b/f;->e:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lc/b/c/b/f;->e:I

    return v0
.end method

.method static synthetic k(Lc/b/c/b/f;I)I
    .locals 1

    .line 1
    iget v0, p0, Lc/b/c/b/f;->e:I

    add-int/2addr v0, p1

    iput v0, p0, Lc/b/c/b/f;->e:I

    return v0
.end method

.method static synthetic l(Lc/b/c/b/f;I)I
    .locals 1

    .line 1
    iget v0, p0, Lc/b/c/b/f;->e:I

    sub-int/2addr v0, p1

    iput v0, p0, Lc/b/c/b/f;->e:I

    return v0
.end method

.method static synthetic m(Lc/b/c/b/f;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lc/b/c/b/f;->q(Ljava/lang/Object;)V

    return-void
.end method

.method private static p(Ljava/util/Collection;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TE;>;)",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 1
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 2
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object p0

    goto :goto_0

    .line 3
    :cond_0
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private q(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/b/c/b/f;->d:Ljava/util/Map;

    invoke-static {v0, p1}, Lc/b/c/b/q;->f(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_0

    .line 2
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    .line 3
    invoke-interface {p1}, Ljava/util/Collection;->clear()V

    .line 4
    iget p1, p0, Lc/b/c/b/f;->e:I

    sub-int/2addr p1, v0

    iput p1, p0, Lc/b/c/b/f;->e:I

    :cond_0
    return-void
.end method


# virtual methods
.method c()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "TK;",
            "Ljava/util/Collection<",
            "TV;>;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Lc/b/c/b/f$a;

    iget-object v1, p0, Lc/b/c/b/f;->d:Ljava/util/Map;

    invoke-direct {v0, p0, v1}, Lc/b/c/b/f$a;-><init>(Lc/b/c/b/f;Ljava/util/Map;)V

    return-object v0
.end method

.method d()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Lc/b/c/b/f$b;

    iget-object v1, p0, Lc/b/c/b/f;->d:Ljava/util/Map;

    invoke-direct {v0, p0, v1}, Lc/b/c/b/f$b;-><init>(Lc/b/c/b/f;Ljava/util/Map;)V

    return-object v0
.end method

.method public n()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/b/c/b/f;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    .line 2
    invoke-interface {v1}, Ljava/util/Collection;->clear()V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lc/b/c/b/f;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Lc/b/c/b/f;->e:I

    return-void
.end method

.method abstract o()Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation
.end method

.method abstract r(Ljava/lang/Object;Ljava/util/Collection;)Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Ljava/util/Collection<",
            "TV;>;)",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation
.end method

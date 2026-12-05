.class Lc/b/c/b/f$a$a;
.super Lc/b/c/b/q$b;
.source "AbstractMapBasedMultimap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/b/c/b/f$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lc/b/c/b/q$b<",
        "TK;",
        "Ljava/util/Collection<",
        "TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic b:Lc/b/c/b/f$a;


# direct methods
.method constructor <init>(Lc/b/c/b/f$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/b/c/b/f$a$a;->b:Lc/b/c/b/f$a;

    invoke-direct {p0}, Lc/b/c/b/q$b;-><init>()V

    return-void
.end method


# virtual methods
.method a()Ljava/util/Map;
    .locals 1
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
    iget-object v0, p0, Lc/b/c/b/f$a$a;->b:Lc/b/c/b/f$a;

    return-object v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/b/c/b/f$a$a;->b:Lc/b/c/b/f$a;

    iget-object v0, v0, Lc/b/c/b/f$a;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, p1}, Lc/b/c/b/l;->a(Ljava/util/Collection;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TK;",
            "Ljava/util/Collection<",
            "TV;>;>;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Lc/b/c/b/f$a$b;

    iget-object v1, p0, Lc/b/c/b/f$a$a;->b:Lc/b/c/b/f$a;

    invoke-direct {v0, v1}, Lc/b/c/b/f$a$b;-><init>(Lc/b/c/b/f$a;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lc/b/c/b/f$a$a;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 2
    :cond_0
    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Ljava/util/Map$Entry;

    .line 3
    iget-object v0, p0, Lc/b/c/b/f$a$a;->b:Lc/b/c/b/f$a;

    iget-object v0, v0, Lc/b/c/b/f$a;->e:Lc/b/c/b/f;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lc/b/c/b/f;->m(Lc/b/c/b/f;Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public spliterator()Ljava/util/Spliterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "Ljava/util/Map$Entry<",
            "TK;",
            "Ljava/util/Collection<",
            "TV;>;>;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/b/c/b/f$a$a;->b:Lc/b/c/b/f$a;

    iget-object v0, v0, Lc/b/c/b/f$a;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    iget-object v1, p0, Lc/b/c/b/f$a$a;->b:Lc/b/c/b/f$a;

    new-instance v2, Lc/b/c/b/c;

    invoke-direct {v2, v1}, Lc/b/c/b/c;-><init>(Lc/b/c/b/f$a;)V

    invoke-static {v0, v2}, Lc/b/c/b/k;->a(Ljava/util/Spliterator;Ljava/util/function/Function;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.class Lc/b/c/b/f$c;
.super Ljava/util/AbstractCollection;
.source "AbstractMapBasedMultimap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/b/c/b/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/b/c/b/f$c$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractCollection<",
        "TV;>;"
    }
.end annotation


# instance fields
.field final b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field c:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation
.end field

.field final d:Lc/b/c/b/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc/b/c/b/f<",
            "TK;TV;>.c;"
        }
    .end annotation
.end field

.field final e:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation
.end field

.field final synthetic f:Lc/b/c/b/f;


# direct methods
.method constructor <init>(Lc/b/c/b/f;Ljava/lang/Object;Ljava/util/Collection;Lc/b/c/b/f$c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Ljava/util/Collection<",
            "TV;>;",
            "Lc/b/c/b/f<",
            "TK;TV;>.c;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    .line 2
    iput-object p2, p0, Lc/b/c/b/f$c;->b:Ljava/lang/Object;

    .line 3
    iput-object p3, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    .line 4
    iput-object p4, p0, Lc/b/c/b/f$c;->d:Lc/b/c/b/f$c;

    if-nez p4, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {p4}, Lc/b/c/b/f$c;->b()Ljava/util/Collection;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lc/b/c/b/f$c;->e:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/b/c/b/f$c;->d:Lc/b/c/b/f$c;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lc/b/c/b/f$c;->a()V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    invoke-static {v0}, Lc/b/c/b/f;->g(Lc/b/c/b/f;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lc/b/c/b/f$c;->b:Ljava/lang/Object;

    iget-object v2, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    .line 3
    iget-object v1, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v1, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4
    iget-object v1, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    invoke-static {v1}, Lc/b/c/b/f;->i(Lc/b/c/b/f;)I

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {p0}, Lc/b/c/b/f$c;->a()V

    :cond_0
    return p1
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TV;>;)Z"
        }
    .end annotation

    .line 1
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 2
    :cond_0
    invoke-virtual {p0}, Lc/b/c/b/f$c;->size()I

    move-result v0

    .line 3
    iget-object v1, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v1, p1}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 4
    iget-object v1, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    .line 5
    iget-object v2, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    sub-int/2addr v1, v0

    invoke-static {v2, v1}, Lc/b/c/b/f;->k(Lc/b/c/b/f;I)I

    if-nez v0, :cond_1

    .line 6
    invoke-virtual {p0}, Lc/b/c/b/f$c;->a()V

    :cond_1
    return p1
.end method

.method b()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    return-object v0
.end method

.method public clear()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v1, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->clear()V

    .line 3
    iget-object v1, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    invoke-static {v1, v0}, Lc/b/c/b/f;->l(Lc/b/c/b/f;I)I

    .line 4
    invoke-virtual {p0}, Lc/b/c/b/f$c;->e()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method d()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/b/c/b/f$c;->d:Lc/b/c/b/f$c;

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {v0}, Lc/b/c/b/f$c;->d()V

    .line 3
    iget-object v0, p0, Lc/b/c/b/f$c;->d:Lc/b/c/b/f$c;

    invoke-virtual {v0}, Lc/b/c/b/f$c;->b()Ljava/util/Collection;

    move-result-object v0

    iget-object v1, p0, Lc/b/c/b/f$c;->e:Ljava/util/Collection;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0

    .line 5
    :cond_1
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6
    iget-object v0, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    invoke-static {v0}, Lc/b/c/b/f;->g(Lc/b/c/b/f;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lc/b/c/b/f$c;->b:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_2

    .line 7
    iput-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    :cond_2
    :goto_0
    return-void
.end method

.method e()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/b/c/b/f$c;->d:Lc/b/c/b/f$c;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lc/b/c/b/f$c;->e()V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    iget-object v0, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    invoke-static {v0}, Lc/b/c/b/f;->g(Lc/b/c/b/f;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lc/b/c/b/f$c;->b:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1
    :cond_0
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->hashCode()I

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    new-instance v0, Lc/b/c/b/f$c$a;

    invoke-direct {v0, p0}, Lc/b/c/b/f$c$a;-><init>(Lc/b/c/b/f$c;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object v0, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    invoke-static {v0}, Lc/b/c/b/f;->j(Lc/b/c/b/f;)I

    .line 4
    invoke-virtual {p0}, Lc/b/c/b/f$c;->e()V

    :cond_0
    return p1
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Lc/b/c/a/c;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    invoke-virtual {p0}, Lc/b/c/b/f$c;->size()I

    move-result v0

    .line 3
    iget-object v1, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v1, p1}, Ljava/util/Collection;->retainAll(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4
    iget-object v1, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    .line 5
    iget-object v2, p0, Lc/b/c/b/f$c;->f:Lc/b/c/b/f;

    sub-int/2addr v1, v0

    invoke-static {v2, v1}, Lc/b/c/b/f;->k(Lc/b/c/b/f;I)I

    .line 6
    invoke-virtual {p0}, Lc/b/c/b/f$c;->e()V

    :cond_0
    return p1
.end method

.method public size()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    return v0
.end method

.method public spliterator()Ljava/util/Spliterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "TV;>;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/f$c;->d()V

    .line 2
    iget-object v0, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

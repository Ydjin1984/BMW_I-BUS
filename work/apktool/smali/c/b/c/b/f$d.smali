.class Lc/b/c/b/f$d;
.super Lc/b/c/b/f$c;
.source "AbstractMapBasedMultimap.java"

# interfaces
.implements Ljava/util/Set;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/b/c/b/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lc/b/c/b/f<",
        "TK;TV;>.c;",
        "Ljava/util/Set<",
        "TV;>;"
    }
.end annotation


# instance fields
.field final synthetic g:Lc/b/c/b/f;


# direct methods
.method constructor <init>(Lc/b/c/b/f;Ljava/lang/Object;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Ljava/util/Set<",
            "TV;>;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lc/b/c/b/f$d;->g:Lc/b/c/b/f;

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, p3, v0}, Lc/b/c/b/f$c;-><init>(Lc/b/c/b/f;Ljava/lang/Object;Ljava/util/Collection;Lc/b/c/b/f$c;)V

    return-void
.end method


# virtual methods
.method public removeAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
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

    check-cast v1, Ljava/util/Set;

    invoke-static {v1, p1}, Lc/b/c/b/v;->c(Ljava/util/Set;Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 4
    iget-object v1, p0, Lc/b/c/b/f$c;->c:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    .line 5
    iget-object v2, p0, Lc/b/c/b/f$d;->g:Lc/b/c/b/f;

    sub-int/2addr v1, v0

    invoke-static {v2, v1}, Lc/b/c/b/f;->k(Lc/b/c/b/f;I)I

    .line 6
    invoke-virtual {p0}, Lc/b/c/b/f$c;->e()V

    :cond_1
    return p1
.end method

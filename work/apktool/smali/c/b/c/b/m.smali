.class public final Lc/b/c/b/m;
.super Lc/b/c/b/n;
.source "HashMultimap.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lc/b/c/b/n<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field transient f:I


# direct methods
.method private constructor <init>()V
    .locals 2

    const/16 v0, 0xc

    const/4 v1, 0x2

    .line 1
    invoke-direct {p0, v0, v1}, Lc/b/c/b/m;-><init>(II)V

    return-void
.end method

.method private constructor <init>(II)V
    .locals 0

    .line 2
    invoke-static {p1}, Lc/b/c/b/u;->a(I)Ljava/util/Map;

    move-result-object p1

    invoke-direct {p0, p1}, Lc/b/c/b/n;-><init>(Ljava/util/Map;)V

    const/4 p1, 0x2

    .line 3
    iput p1, p0, Lc/b/c/b/m;->f:I

    if-ltz p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 4
    :goto_0
    invoke-static {p1}, Lc/b/c/a/c;->a(Z)V

    .line 5
    iput p2, p0, Lc/b/c/b/m;->f:I

    return-void
.end method

.method public static s()Lc/b/c/b/m;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lc/b/c/b/m<",
            "TK;TV;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Lc/b/c/b/m;

    invoke-direct {v0}, Lc/b/c/b/m;-><init>()V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic a()Ljava/util/Map;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/b/c/b/i;->a()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lc/b/c/b/i;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic f()Ljava/util/Set;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/b/c/b/h;->f()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic hashCode()I
    .locals 1

    .line 1
    invoke-super {p0}, Lc/b/c/b/h;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic n()V
    .locals 0

    .line 1
    invoke-super {p0}, Lc/b/c/b/f;->n()V

    return-void
.end method

.method bridge synthetic o()Ljava/util/Collection;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/b/c/b/m;->t()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method t()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TV;>;"
        }
    .end annotation

    .line 1
    iget v0, p0, Lc/b/c/b/m;->f:I

    invoke-static {v0}, Lc/b/c/b/u;->b(I)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/b/c/b/h;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

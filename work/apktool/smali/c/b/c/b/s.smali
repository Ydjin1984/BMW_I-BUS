.class public final Lc/b/c/b/s;
.super Ljava/lang/Object;
.source "Multimaps.java"


# direct methods
.method static a(Lc/b/c/b/r;Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/b/c/b/r<",
            "**>;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 1
    :cond_0
    instance-of v0, p1, Lc/b/c/b/r;

    if-eqz v0, :cond_1

    .line 2
    check-cast p1, Lc/b/c/b/r;

    .line 3
    invoke-interface {p0}, Lc/b/c/b/r;->a()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p1}, Lc/b/c/b/r;->a()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

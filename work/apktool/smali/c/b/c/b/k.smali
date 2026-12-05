.class final Lc/b/c/b/k;
.super Ljava/lang/Object;
.source "CollectSpliterators.java"


# direct methods
.method static a(Ljava/util/Spliterator;Ljava/util/function/Function;)Ljava/util/Spliterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<InElementT:",
            "Ljava/lang/Object;",
            "OutElementT:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Spliterator<",
            "TInElementT;>;",
            "Ljava/util/function/Function<",
            "-TInElementT;+TOutElementT;>;)",
            "Ljava/util/Spliterator<",
            "TOutElementT;>;"
        }
    .end annotation

    .line 1
    invoke-static {p0}, Lc/b/c/a/c;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    invoke-static {p1}, Lc/b/c/a/c;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    new-instance v0, Lc/b/c/b/k$a;

    invoke-direct {v0, p0, p1}, Lc/b/c/b/k$a;-><init>(Ljava/util/Spliterator;Ljava/util/function/Function;)V

    return-object v0
.end method

.class Le/f;
.super Ljava/lang/Object;
.source "LazyJVM.kt"


# direct methods
.method public static a(Le/t/c/a;)Le/d;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Le/t/c/a<",
            "+TT;>;)",
            "Le/d<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "initializer"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Le/j;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2, v1}, Le/j;-><init>(Le/t/c/a;Ljava/lang/Object;ILe/t/d/g;)V

    return-object v0
.end method

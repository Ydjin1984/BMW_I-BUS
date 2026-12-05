.class Le/x/f;
.super Le/x/e;
.source "Sequences.kt"


# direct methods
.method public static a(Ljava/util/Iterator;)Le/x/b;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Le/x/b<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Le/x/f$a;

    invoke-direct {v0, p0}, Le/x/f$a;-><init>(Ljava/util/Iterator;)V

    invoke-static {v0}, Le/x/f;->b(Le/x/b;)Le/x/b;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Le/x/b;)Le/x/b;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Le/x/b<",
            "+TT;>;)",
            "Le/x/b<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    instance-of v0, p0, Le/x/a;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Le/x/a;

    invoke-direct {v0, p0}, Le/x/a;-><init>(Le/x/b;)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method

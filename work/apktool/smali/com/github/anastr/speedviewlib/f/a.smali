.class public final Lcom/github/anastr/speedviewlib/f/a;
.super Ljava/lang/Object;
.source "Utils.kt"


# direct methods
.method public static final a(Lcom/github/anastr/speedviewlib/a;Le/t/c/l;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/github/anastr/speedviewlib/a;",
            "Le/t/c/l<",
            "-",
            "Lcom/github/anastr/speedviewlib/e/a;",
            "Le/o;",
            ">;)V"
        }
    .end annotation

    const-string v0, "$this$doOnSections"

    invoke-static {p0, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->getSections()Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/a;->n()V

    .line 3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/github/anastr/speedviewlib/e/a;

    const-string v3, "it"

    .line 4
    invoke-static {v2, v3}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v2}, Le/t/c/l;->f(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {p0, v0}, Lcom/github/anastr/speedviewlib/a;->f(Ljava/util/List;)V

    return-void
.end method

.method public static final b(FF)F
    .locals 4

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p0, p0, v0

    const/16 v0, 0x168

    int-to-float v0, v0

    mul-float p0, p0, v0

    float-to-double v0, p0

    float-to-double p0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    .line 1
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p0, p0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p0

    double-to-float p0, v0

    return p0
.end method

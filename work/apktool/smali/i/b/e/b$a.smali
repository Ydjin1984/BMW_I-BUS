.class public Li/b/e/b$a;
.super Ljava/lang/Object;
.source "JsonWebKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/e/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Li/b/e/b;
    .locals 0

    .line 1
    invoke-static {p0}, Li/b/b/a;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 2
    invoke-static {p0}, Li/b/e/b$a;->b(Ljava/util/Map;)Li/b/e/b;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/util/Map;)Li/b/e/b;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Li/b/e/b;"
        }
    .end annotation

    const-string v0, "kty"

    .line 1
    invoke-static {p0, v0}, Li/b/e/b;->i(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "RSA"

    .line 2
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    new-instance v0, Li/b/e/e;

    invoke-direct {v0, p0}, Li/b/e/e;-><init>(Ljava/util/Map;)V

    return-object v0

    :cond_0
    const-string v1, "EC"

    .line 4
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5
    new-instance v0, Li/b/e/a;

    invoke-direct {v0, p0}, Li/b/e/a;-><init>(Ljava/util/Map;)V

    return-object v0

    :cond_1
    const-string v1, "oct"

    .line 6
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 7
    new-instance v0, Li/b/e/c;

    invoke-direct {v0, p0}, Li/b/e/c;-><init>(Ljava/util/Map;)V

    return-object v0

    .line 8
    :cond_2
    new-instance p0, Li/b/j/h;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown key algorithm: \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Li/b/j/h;-><init>(Ljava/lang/String;)V

    throw p0
.end method

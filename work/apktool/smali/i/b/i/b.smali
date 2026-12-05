.class public Li/b/i/b;
.super Ljava/lang/Object;
.source "BigEndianBigInteger.java"


# direct methods
.method public static a(Ljava/lang/String;)Ljava/math/BigInteger;
    .locals 1

    .line 1
    new-instance v0, Li/b/a/b;

    invoke-direct {v0}, Li/b/a/b;-><init>()V

    .line 2
    invoke-virtual {v0, p0}, Li/b/a/b;->a(Ljava/lang/String;)[B

    move-result-object p0

    .line 3
    invoke-static {p0}, Li/b/i/b;->b([B)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0
.end method

.method public static b([B)Ljava/math/BigInteger;
    .locals 2

    .line 1
    new-instance v0, Ljava/math/BigInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    return-object v0
.end method

.method public static c(Ljava/math/BigInteger;)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Li/b/a/b;

    invoke-direct {v0}, Li/b/a/b;-><init>()V

    .line 2
    invoke-static {p0}, Li/b/i/b;->e(Ljava/math/BigInteger;)[B

    move-result-object p0

    .line 3
    invoke-virtual {v0, p0}, Li/b/a/b;->e([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/math/BigInteger;I)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Li/b/a/b;

    invoke-direct {v0}, Li/b/a/b;-><init>()V

    .line 2
    invoke-static {p0, p1}, Li/b/i/b;->f(Ljava/math/BigInteger;I)[B

    move-result-object p0

    .line 3
    invoke-virtual {v0, p0}, Li/b/a/b;->e([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Ljava/math/BigInteger;)[B
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-ltz v0, :cond_1

    .line 2
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v0

    .line 3
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result p0

    rem-int/lit8 p0, p0, 0x8

    if-nez p0, :cond_0

    const/4 p0, 0x0

    aget-byte p0, v0, p0

    if-nez p0, :cond_0

    array-length p0, v0

    const/4 v1, 0x1

    if-le p0, v1, :cond_0

    .line 4
    array-length p0, v0

    sub-int/2addr p0, v1

    invoke-static {v0, v1, p0}, Li/b/j/b;->g([BII)[B

    move-result-object v0

    :cond_0
    return-object v0

    .line 5
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot convert negative values to an unsigned magnitude byte array: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static f(Ljava/math/BigInteger;I)[B
    .locals 3

    .line 1
    invoke-static {p0}, Li/b/i/b;->e(Ljava/math/BigInteger;)[B

    move-result-object p0

    .line 2
    array-length v0, p0

    if-le p1, v0, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 3
    array-length v2, p0

    sub-int/2addr p1, v2

    new-array p1, p1, [B

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p0, v0, p1

    invoke-static {v0}, Li/b/j/b;->d([[B)[B

    move-result-object p0

    :cond_0
    return-object p0
.end method

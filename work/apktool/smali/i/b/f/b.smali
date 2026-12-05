.class public Li/b/f/b;
.super Li/b/f/a;
.source "EcdsaUsingShaAlgorithm.java"

# interfaces
.implements Li/b/f/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li/b/f/b$c;,
        Li/b/f/b$b;,
        Li/b/f/b$a;
    }
.end annotation


# instance fields
.field private g:Ljava/lang/String;

.field private h:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    const-string v0, "EC"

    .line 1
    invoke-direct {p0, p1, p2, v0}, Li/b/f/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iput-object p3, p0, Li/b/f/b;->g:Ljava/lang/String;

    .line 3
    iput p4, p0, Li/b/f/b;->h:I

    return-void
.end method

.method public static t([B)[B
    .locals 12

    .line 1
    array-length v0, p0

    const/4 v1, 0x2

    div-int/2addr v0, v1

    move v2, v0

    :goto_0
    if-lez v2, :cond_0

    sub-int v3, v0, v2

    .line 2
    aget-byte v3, p0, v3

    if-nez v3, :cond_0

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    sub-int v3, v0, v2

    .line 3
    aget-byte v4, p0, v3

    if-gez v4, :cond_1

    add-int/lit8 v4, v2, 0x1

    goto :goto_1

    :cond_1
    move v4, v2

    :goto_1
    move v5, v0

    :goto_2
    if-lez v5, :cond_2

    mul-int/lit8 v6, v0, 0x2

    sub-int/2addr v6, v5

    .line 4
    aget-byte v6, p0, v6

    if-nez v6, :cond_2

    add-int/lit8 v5, v5, -0x1

    goto :goto_2

    :cond_2
    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v0, v5

    .line 5
    aget-byte v6, p0, v0

    if-gez v6, :cond_3

    add-int/lit8 v6, v5, 0x1

    goto :goto_3

    :cond_3
    move v6, v5

    :goto_3
    add-int/lit8 v7, v4, 0x2

    add-int/2addr v7, v1

    add-int/2addr v7, v6

    const/16 v8, 0xff

    if-gt v7, v8, :cond_5

    const/16 v8, 0x80

    const/4 v9, 0x1

    if-ge v7, v8, :cond_4

    add-int/lit8 v8, v4, 0x4

    add-int/2addr v8, v1

    add-int/2addr v8, v6

    .line 6
    new-array v8, v8, [B

    goto :goto_4

    :cond_4
    add-int/lit8 v8, v4, 0x5

    add-int/2addr v8, v1

    add-int/2addr v8, v6

    .line 7
    new-array v8, v8, [B

    const/16 v10, -0x7f

    .line 8
    aput-byte v10, v8, v9

    const/4 v9, 0x2

    :goto_4
    const/4 v10, 0x0

    const/16 v11, 0x30

    .line 9
    aput-byte v11, v8, v10

    add-int/lit8 v10, v9, 0x1

    int-to-byte v7, v7

    .line 10
    aput-byte v7, v8, v9

    add-int/lit8 v7, v10, 0x1

    .line 11
    aput-byte v1, v8, v10

    add-int/lit8 v9, v7, 0x1

    int-to-byte v10, v4

    .line 12
    aput-byte v10, v8, v7

    add-int/2addr v9, v4

    sub-int v4, v9, v2

    .line 13
    invoke-static {p0, v3, v8, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v9, 0x1

    .line 14
    aput-byte v1, v8, v9

    add-int/lit8 v1, v2, 0x1

    int-to-byte v3, v6

    .line 15
    aput-byte v3, v8, v2

    add-int/2addr v1, v6

    sub-int/2addr v1, v5

    .line 16
    invoke-static {p0, v0, v8, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v8

    .line 17
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid format of ECDSA signature"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_6

    :goto_5
    throw p0

    :goto_6
    goto :goto_5
.end method

.method public static u([BI)[B
    .locals 11

    .line 1
    array-length v0, p0

    const-string v1, "Invalid format of ECDSA signature"

    const/16 v2, 0x8

    if-lt v0, v2, :cond_5

    const/4 v0, 0x0

    aget-byte v0, p0, v0

    const/16 v2, 0x30

    if-ne v0, v2, :cond_5

    const/4 v0, 0x1

    .line 2
    aget-byte v2, p0, v0

    const/4 v3, 0x2

    if-lez v2, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    .line 3
    :cond_0
    aget-byte v0, p0, v0

    const/16 v2, -0x7f

    if-ne v0, v2, :cond_4

    const/4 v0, 0x3

    :goto_0
    add-int/lit8 v2, v0, 0x1

    .line 4
    aget-byte v2, p0, v2

    move v4, v2

    :goto_1
    if-lez v4, :cond_1

    add-int/lit8 v5, v0, 0x2

    add-int/2addr v5, v2

    sub-int/2addr v5, v4

    .line 5
    aget-byte v5, p0, v5

    if-nez v5, :cond_1

    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v0, 0x2

    add-int/2addr v5, v2

    add-int/lit8 v6, v5, 0x1

    .line 6
    aget-byte v6, p0, v6

    move v7, v6

    :goto_2
    if-lez v7, :cond_2

    add-int/lit8 v8, v5, 0x2

    add-int/2addr v8, v6

    sub-int/2addr v8, v7

    .line 7
    aget-byte v8, p0, v8

    if-nez v8, :cond_2

    add-int/lit8 v7, v7, -0x1

    goto :goto_2

    .line 8
    :cond_2
    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 9
    div-int/2addr p1, v3

    invoke-static {v8, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/lit8 v8, v0, -0x1

    .line 10
    aget-byte v9, p0, v8

    and-int/lit16 v9, v9, 0xff

    array-length v10, p0

    sub-int/2addr v10, v0

    if-ne v9, v10, :cond_3

    aget-byte v8, p0, v8

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v2, v3

    add-int/2addr v2, v3

    add-int/2addr v2, v6

    if-ne v8, v2, :cond_3

    aget-byte v0, p0, v0

    if-ne v0, v3, :cond_3

    aget-byte v0, p0, v5

    if-ne v0, v3, :cond_3

    mul-int/lit8 v0, p1, 0x2

    .line 11
    new-array v1, v0, [B

    sub-int v2, v5, v4

    sub-int/2addr p1, v4

    .line 12
    invoke-static {p0, v2, v1, p1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v5, v3

    add-int/2addr v5, v6

    sub-int/2addr v5, v7

    sub-int/2addr v0, v7

    .line 13
    invoke-static {p0, v5, v1, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    .line 14
    :cond_3
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 15
    :cond_4
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 16
    :cond_5
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p0

    :goto_4
    goto :goto_3
.end method

.method private w(Ljava/security/interfaces/ECKey;)V
    .locals 3

    .line 1
    invoke-interface {p1}, Ljava/security/interfaces/ECKey;->getParams()Ljava/security/spec/ECParameterSpec;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Ljava/security/spec/ECParameterSpec;->getCurve()Ljava/security/spec/EllipticCurve;

    move-result-object p1

    .line 3
    invoke-static {p1}, Li/b/i/d;->b(Ljava/security/spec/EllipticCurve;)Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-virtual {p0}, Li/b/f/b;->v()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 5
    :cond_0
    new-instance v0, Li/b/j/g;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Li/b/c/f;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Li/b/c/f;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " expects a key using "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Li/b/f/b;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " but was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Li/b/j/g;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public b([BLjava/security/Key;[B)Z
    .locals 0

    .line 1
    :try_start_0
    invoke-static {p1}, Li/b/f/b;->t([B)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2
    invoke-super {p0, p1, p2, p3}, Li/b/f/a;->b([BLjava/security/Key;[B)Z

    move-result p1

    return p1

    :catch_0
    move-exception p1

    .line 3
    new-instance p2, Li/b/j/h;

    const-string p3, "Unable to convert R and S as a concatenated byte array to DER encoding."

    invoke-direct {p2, p3, p1}, Li/b/j/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public d(Ljava/security/Key;[B)[B
    .locals 1

    .line 1
    invoke-super {p0, p1, p2}, Li/b/f/a;->d(Ljava/security/Key;[B)[B

    move-result-object p1

    .line 2
    :try_start_0
    iget p2, p0, Li/b/f/b;->h:I

    invoke-static {p1, p2}, Li/b/f/b;->u([BI)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 3
    new-instance p2, Li/b/j/h;

    const-string v0, "Unable to convert DER encoding to R and S as a concatenated byte array."

    invoke-direct {p2, v0, p1}, Li/b/j/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public r(Ljava/security/PrivateKey;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/security/interfaces/ECPrivateKey;

    .line 2
    invoke-direct {p0, p1}, Li/b/f/b;->w(Ljava/security/interfaces/ECKey;)V

    return-void
.end method

.method public s(Ljava/security/PublicKey;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/security/interfaces/ECPublicKey;

    .line 2
    invoke-direct {p0, p1}, Li/b/f/b;->w(Ljava/security/interfaces/ECKey;)V

    return-void
.end method

.method public v()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/f/b;->g:Ljava/lang/String;

    return-object v0
.end method

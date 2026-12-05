.class public final Lh/c;
.super Ljava/lang/Object;
.source "Buffer.kt"

# interfaces
.implements Ljava/io/Closeable;
.implements Ljava/nio/channels/ReadableByteChannel;
.implements Ljava/io/Flushable;
.implements Ljava/nio/channels/WritableByteChannel;
.implements Ljava/lang/Cloneable;
.implements Ljava/nio/channels/ByteChannel;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lh/c$a;
    }
.end annotation


# static fields
.field private static final b:[B

.field public static final c:Lh/c$a;


# instance fields
.field public d:Lh/e;

.field private e:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lh/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lh/c$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lh/c;->c:Lh/c$a;

    .line 1
    sget-object v0, Le/y/c;->b:Ljava/nio/charset/Charset;

    const-string v1, "0123456789abcdef"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "(this as java.lang.String).getBytes(charset)"

    invoke-static {v0, v1}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lh/c;->b:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lh/c;
    .locals 6

    .line 1
    new-instance v0, Lh/c;

    invoke-direct {v0}, Lh/c;-><init>()V

    .line 2
    iget-wide v1, p0, Lh/c;->e:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    return-object v0

    .line 3
    :cond_0
    iget-object v1, p0, Lh/c;->d:Lh/e;

    if-nez v1, :cond_1

    invoke-static {}, Le/t/d/i;->n()V

    :cond_1
    invoke-virtual {v1}, Lh/e;->c()Lh/e;

    move-result-object v1

    iput-object v1, v0, Lh/c;->d:Lh/e;

    if-nez v1, :cond_2

    .line 4
    invoke-static {}, Le/t/d/i;->n()V

    :cond_2
    iget-object v2, v0, Lh/c;->d:Lh/e;

    iput-object v2, v1, Lh/e;->h:Lh/e;

    if-nez v2, :cond_3

    .line 5
    invoke-static {}, Le/t/d/i;->n()V

    :cond_3
    iget-object v1, v0, Lh/c;->d:Lh/e;

    if-nez v1, :cond_4

    invoke-static {}, Le/t/d/i;->n()V

    :cond_4
    iget-object v1, v1, Lh/e;->h:Lh/e;

    iput-object v1, v2, Lh/e;->g:Lh/e;

    .line 6
    iget-object v1, p0, Lh/c;->d:Lh/e;

    if-nez v1, :cond_5

    invoke-static {}, Le/t/d/i;->n()V

    :cond_5
    iget-object v1, v1, Lh/e;->g:Lh/e;

    .line 7
    :goto_0
    iget-object v2, p0, Lh/c;->d:Lh/e;

    if-eq v1, v2, :cond_9

    .line 8
    iget-object v2, v0, Lh/c;->d:Lh/e;

    if-nez v2, :cond_6

    invoke-static {}, Le/t/d/i;->n()V

    :cond_6
    iget-object v2, v2, Lh/e;->h:Lh/e;

    if-nez v2, :cond_7

    invoke-static {}, Le/t/d/i;->n()V

    :cond_7
    if-nez v1, :cond_8

    invoke-static {}, Le/t/d/i;->n()V

    :cond_8
    invoke-virtual {v1}, Lh/e;->c()Lh/e;

    move-result-object v3

    invoke-virtual {v2, v3}, Lh/e;->b(Lh/e;)Lh/e;

    .line 9
    iget-object v1, v1, Lh/e;->g:Lh/e;

    goto :goto_0

    .line 10
    :cond_9
    iget-wide v1, p0, Lh/c;->e:J

    iput-wide v1, v0, Lh/c;->e:J

    return-object v0
.end method

.method public b([BII)I
    .locals 7

    const-string v0, "sink"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v5, p3

    invoke-static/range {v1 .. v6}, Lh/b;->b(JJJ)V

    .line 2
    iget-object v0, p0, Lh/c;->d:Lh/e;

    if-eqz v0, :cond_1

    .line 3
    iget v1, v0, Lh/e;->d:I

    iget v2, v0, Lh/e;->c:I

    sub-int/2addr v1, v2

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 4
    iget-object v1, v0, Lh/e;->b:[B

    iget v2, v0, Lh/e;->c:I

    invoke-static {v1, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 5
    iget p1, v0, Lh/e;->c:I

    add-int/2addr p1, p3

    iput p1, v0, Lh/e;->c:I

    .line 6
    iget-wide v1, p0, Lh/c;->e:J

    int-to-long v3, p3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lh/c;->e:J

    .line 7
    iget p2, v0, Lh/e;->d:I

    if-ne p1, p2, :cond_0

    .line 8
    invoke-virtual {v0}, Lh/e;->a()Lh/e;

    move-result-object p1

    iput-object p1, p0, Lh/c;->d:Lh/e;

    .line 9
    invoke-static {v0}, Lh/f;->a(Lh/e;)V

    :cond_0
    return p3

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public c()[B
    .locals 2

    .line 1
    iget-wide v0, p0, Lh/c;->e:J

    invoke-virtual {p0, v0, v1}, Lh/c;->d(J)[B

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/c;->a()Lh/c;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 0

    return-void
.end method

.method public d(J)[B
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    const v0, 0x7fffffff

    int-to-long v0, v0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 1
    iget-wide v0, p0, Lh/c;->e:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_1

    long-to-int p2, p1

    .line 2
    new-array p1, p2, [B

    .line 3
    invoke-virtual {p0, p1}, Lh/c;->e([B)V

    return-object p1

    .line 4
    :cond_1
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 5
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "byteCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public e([B)V
    .locals 3

    const-string v0, "sink"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 2
    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v0, v1}, Lh/c;->b([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/2addr v0, v1

    goto :goto_0

    .line 3
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_1
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    return v2

    .line 1
    :cond_0
    instance-of v3, v1, Lh/c;

    const/4 v4, 0x0

    if-nez v3, :cond_1

    return v4

    .line 2
    :cond_1
    iget-wide v5, v0, Lh/c;->e:J

    check-cast v1, Lh/c;

    iget-wide v7, v1, Lh/c;->e:J

    cmp-long v3, v5, v7

    if-eqz v3, :cond_2

    return v4

    :cond_2
    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-nez v3, :cond_3

    return v2

    .line 3
    :cond_3
    iget-object v3, v0, Lh/c;->d:Lh/e;

    if-nez v3, :cond_4

    invoke-static {}, Le/t/d/i;->n()V

    .line 4
    :cond_4
    iget-object v1, v1, Lh/c;->d:Lh/e;

    if-nez v1, :cond_5

    invoke-static {}, Le/t/d/i;->n()V

    .line 5
    :cond_5
    iget v5, v3, Lh/e;->c:I

    .line 6
    iget v6, v1, Lh/e;->c:I

    move-wide v9, v7

    .line 7
    :goto_0
    iget-wide v11, v0, Lh/c;->e:J

    cmp-long v13, v9, v11

    if-gez v13, :cond_c

    .line 8
    iget v11, v3, Lh/e;->d:I

    sub-int/2addr v11, v5

    iget v12, v1, Lh/e;->d:I

    sub-int/2addr v12, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    int-to-long v11, v11

    move-wide v13, v7

    :goto_1
    cmp-long v15, v13, v11

    if-gez v15, :cond_7

    .line 9
    iget-object v15, v3, Lh/e;->b:[B

    add-int/lit8 v16, v5, 0x1

    aget-byte v5, v15, v5

    iget-object v15, v1, Lh/e;->b:[B

    add-int/lit8 v17, v6, 0x1

    aget-byte v6, v15, v6

    if-eq v5, v6, :cond_6

    return v4

    :cond_6
    const-wide/16 v5, 0x1

    add-long/2addr v13, v5

    move/from16 v5, v16

    move/from16 v6, v17

    goto :goto_1

    .line 10
    :cond_7
    iget v13, v3, Lh/e;->d:I

    if-ne v5, v13, :cond_9

    .line 11
    iget-object v3, v3, Lh/e;->g:Lh/e;

    if-nez v3, :cond_8

    invoke-static {}, Le/t/d/i;->n()V

    .line 12
    :cond_8
    iget v5, v3, Lh/e;->c:I

    .line 13
    :cond_9
    iget v13, v1, Lh/e;->d:I

    if-ne v6, v13, :cond_b

    .line 14
    iget-object v1, v1, Lh/e;->g:Lh/e;

    if-nez v1, :cond_a

    invoke-static {}, Le/t/d/i;->n()V

    .line 15
    :cond_a
    iget v6, v1, Lh/e;->c:I

    :cond_b
    add-long/2addr v9, v11

    goto :goto_0

    :cond_c
    return v2
.end method

.method public final f()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lh/c;->e:J

    return-wide v0
.end method

.method public flush()V
    .locals 0

    return-void
.end method

.method public final g()Lh/d;
    .locals 5

    .line 1
    iget-wide v0, p0, Lh/c;->e:J

    const v2, 0x7fffffff

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    long-to-int v1, v0

    .line 2
    invoke-virtual {p0, v1}, Lh/c;->h(I)Lh/d;

    move-result-object v0

    return-object v0

    .line 3
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "size > Integer.MAX_VALUE: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lh/c;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final h(I)Lh/d;
    .locals 1

    if-nez p1, :cond_0

    .line 1
    sget-object p1, Lh/d;->b:Lh/d;

    goto :goto_0

    :cond_0
    new-instance v0, Lh/g;

    invoke-direct {v0, p0, p1}, Lh/g;-><init>(Lh/c;I)V

    move-object p1, v0

    :goto_0
    return-object p1
.end method

.method public hashCode()I
    .locals 5

    .line 1
    iget-object v0, p0, Lh/c;->d:Lh/e;

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    .line 2
    :cond_0
    iget v2, v0, Lh/e;->c:I

    .line 3
    iget v3, v0, Lh/e;->d:I

    :goto_0
    if-ge v2, v3, :cond_1

    mul-int/lit8 v1, v1, 0x1f

    .line 4
    iget-object v4, v0, Lh/e;->b:[B

    aget-byte v4, v4, v2

    add-int/2addr v1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 5
    :cond_1
    iget-object v0, v0, Lh/e;->g:Lh/e;

    if-nez v0, :cond_2

    invoke-static {}, Le/t/d/i;->n()V

    .line 6
    :cond_2
    iget-object v2, p0, Lh/c;->d:Lh/e;

    if-ne v0, v2, :cond_0

    return v1

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public final i(I)Lh/e;
    .locals 3

    const/16 v0, 0x2000

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    if-gt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_6

    .line 1
    iget-object v1, p0, Lh/c;->d:Lh/e;

    if-nez v1, :cond_1

    .line 2
    invoke-static {}, Lh/f;->b()Lh/e;

    move-result-object p1

    .line 3
    iput-object p1, p0, Lh/c;->d:Lh/e;

    .line 4
    iput-object p1, p1, Lh/e;->h:Lh/e;

    .line 5
    iput-object p1, p1, Lh/e;->g:Lh/e;

    return-object p1

    :cond_1
    if-nez v1, :cond_2

    .line 6
    invoke-static {}, Le/t/d/i;->n()V

    :cond_2
    iget-object v1, v1, Lh/e;->h:Lh/e;

    if-nez v1, :cond_3

    .line 7
    invoke-static {}, Le/t/d/i;->n()V

    :cond_3
    iget v2, v1, Lh/e;->d:I

    add-int/2addr v2, p1

    if-gt v2, v0, :cond_4

    iget-boolean p1, v1, Lh/e;->f:Z

    if-nez p1, :cond_5

    .line 8
    :cond_4
    invoke-static {}, Lh/f;->b()Lh/e;

    move-result-object p1

    invoke-virtual {v1, p1}, Lh/e;->b(Lh/e;)Lh/e;

    move-result-object v1

    :cond_5
    return-object v1

    .line 9
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "unexpected capacity"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isOpen()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public j([B)Lh/c;
    .locals 2

    const-string v0, "source"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lh/c;->k([BII)Lh/c;

    move-result-object p1

    return-object p1
.end method

.method public k([BII)Lh/c;
    .locals 9

    const-string v0, "source"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v7, p3

    move-wide v5, v7

    invoke-static/range {v1 .. v6}, Lh/b;->b(JJJ)V

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Lh/c;->i(I)Lh/e;

    move-result-object v0

    sub-int v1, p3, p2

    .line 3
    iget v2, v0, Lh/e;->d:I

    rsub-int v2, v2, 0x2000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 4
    iget-object v2, v0, Lh/e;->b:[B

    iget v3, v0, Lh/e;->d:I

    invoke-static {p1, p2, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v1

    .line 5
    iget v2, v0, Lh/e;->d:I

    add-int/2addr v2, v1

    iput v2, v0, Lh/e;->d:I

    goto :goto_0

    .line 6
    :cond_0
    iget-wide p1, p0, Lh/c;->e:J

    add-long/2addr p1, v7

    iput-wide p1, p0, Lh/c;->e:J

    return-object p0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 6

    const-string v0, "sink"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lh/c;->d:Lh/e;

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    iget v2, v0, Lh/e;->d:I

    iget v3, v0, Lh/e;->c:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 3
    iget-object v2, v0, Lh/e;->b:[B

    iget v3, v0, Lh/e;->c:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 4
    iget p1, v0, Lh/e;->c:I

    add-int/2addr p1, v1

    iput p1, v0, Lh/e;->c:I

    .line 5
    iget-wide v2, p0, Lh/c;->e:J

    int-to-long v4, v1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lh/c;->e:J

    .line 6
    iget v2, v0, Lh/e;->d:I

    if-ne p1, v2, :cond_0

    .line 7
    invoke-virtual {v0}, Lh/e;->a()Lh/e;

    move-result-object p1

    iput-object p1, p0, Lh/c;->d:Lh/e;

    .line 8
    invoke-static {v0}, Lh/f;->a(Lh/e;)V

    :cond_0
    return v1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/c;->g()Lh/d;

    move-result-object v0

    invoke-virtual {v0}, Lh/d;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write(Ljava/nio/ByteBuffer;)I
    .locals 6

    const-string v0, "source"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    move v1, v0

    :goto_0
    if-lez v1, :cond_0

    const/4 v2, 0x1

    .line 2
    invoke-virtual {p0, v2}, Lh/c;->i(I)Lh/e;

    move-result-object v2

    .line 3
    iget v3, v2, Lh/e;->d:I

    rsub-int v3, v3, 0x2000

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 4
    iget-object v4, v2, Lh/e;->b:[B

    iget v5, v2, Lh/e;->d:I

    invoke-virtual {p1, v4, v5, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    sub-int/2addr v1, v3

    .line 5
    iget v4, v2, Lh/e;->d:I

    add-int/2addr v4, v3

    iput v4, v2, Lh/e;->d:I

    goto :goto_0

    .line 6
    :cond_0
    iget-wide v1, p0, Lh/c;->e:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lh/c;->e:J

    return v0
.end method

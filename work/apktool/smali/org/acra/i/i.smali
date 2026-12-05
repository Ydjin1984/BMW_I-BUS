.class public final Lorg/acra/i/i;
.super Ljava/lang/Object;
.source "StreamReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/i/i$a;
    }
.end annotation


# static fields
.field public static final a:Lorg/acra/i/i$a;


# instance fields
.field private final b:Ljava/io/InputStream;

.field private c:I

.field private d:I

.field private e:Le/t/c/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/t/c/l<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/i/i$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/acra/i/i$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lorg/acra/i/i;->a:Lorg/acra/i/i$a;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 8

    const-string v0, "file"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xe

    const/4 v7, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lorg/acra/i/i;-><init>(Ljava/io/InputStream;IILe/t/c/l;ILe/t/d/g;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;IILe/t/c/l;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "II",
            "Le/t/c/l<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "inputStream"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/i/i;->b:Ljava/io/InputStream;

    iput p2, p0, Lorg/acra/i/i;->c:I

    iput p3, p0, Lorg/acra/i/i;->d:I

    iput-object p4, p0, Lorg/acra/i/i;->e:Le/t/c/l;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/io/InputStream;IILe/t/c/l;ILe/t/d/g;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, -0x1

    if-eqz p6, :cond_0

    const/4 p2, -0x1

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    const/4 p3, -0x1

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    const/4 p4, 0x0

    .line 2
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/acra/i/i;-><init>(Ljava/io/InputStream;IILe/t/c/l;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "filename"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/acra/i/i;-><init>(Ljava/io/File;)V

    return-void
.end method

.method private final b()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/i/i;->b:Ljava/io/InputStream;

    sget-object v1, Le/y/c;->b:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    instance-of v0, v2, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v2, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v1, 0x2000

    invoke-direct {v0, v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, v0

    :goto_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v2}, Le/s/h;->c(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v0}, Le/s/b;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v1

    :catchall_0
    move-exception v0

    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {v2, v0}, Le/s/b;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private final c(Ljava/io/InputStream;[BJ)I
    .locals 4

    const/4 v0, 0x0

    .line 1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    cmp-long v3, v1, p3

    if-gez v3, :cond_0

    array-length v1, p2

    if-ge v0, v1, :cond_0

    .line 2
    iget-object v1, p0, Lorg/acra/i/i;->b:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    array-length v2, p2

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p1, p2, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private final d()Ljava/lang/String;
    .locals 7

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget v2, p0, Lorg/acra/i/i;->d:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 2
    iget-object v2, p0, Lorg/acra/i/i;->b:Ljava/io/InputStream;

    .line 3
    :try_start_0
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 4
    :goto_0
    invoke-direct {p0, v2, v4, v0, v1}, Lorg/acra/i/i;->c(Ljava/io/InputStream;[BJ)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    const/4 v6, 0x0

    .line 5
    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    .line 7
    invoke-static {v2, v1}, Le/s/b;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string v1, "inputStream.use { input \u2026tput.toString()\n        }"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {v2, v0}, Le/s/b;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 20

    move-object/from16 v0, p0

    .line 1
    iget v1, v0, Lorg/acra/i/i;->d:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    invoke-direct/range {p0 .. p0}, Lorg/acra/i/i;->b()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-direct/range {p0 .. p0}, Lorg/acra/i/i;->d()Ljava/lang/String;

    move-result-object v1

    .line 2
    :goto_0
    iget-object v9, v0, Lorg/acra/i/i;->e:Le/t/c/l;

    const-string v10, "\\r?\\n"

    if-eqz v9, :cond_5

    .line 3
    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/4 v8, 0x0

    move-object v3, v1

    invoke-static/range {v3 .. v8}, Le/y/f;->H(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 4
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 5
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v9, v5}, Le/t/c/l;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 6
    :cond_2
    iget v3, v0, Lorg/acra/i/i;->c:I

    if-ne v3, v2, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {v4, v3}, Le/p/h;->v(Ljava/util/List;I)Ljava/util/List;

    move-result-object v4

    :goto_2
    move-object v11, v4

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const-string v12, "\n"

    invoke-static/range {v11 .. v19}, Le/p/h;->p(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Le/t/c/l;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    move-object v1, v3

    goto :goto_4

    .line 7
    :cond_5
    :goto_3
    iget v3, v0, Lorg/acra/i/i;->c:I

    if-ne v3, v2, :cond_6

    goto :goto_4

    .line 8
    :cond_6
    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/4 v8, 0x0

    move-object v3, v1

    invoke-static/range {v3 .. v8}, Le/y/f;->H(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget v2, v0, Lorg/acra/i/i;->c:I

    invoke-static {v1, v2}, Le/p/h;->v(Ljava/util/List;I)Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x3e

    const/4 v11, 0x0

    const-string v4, "\n"

    invoke-static/range {v3 .. v11}, Le/p/h;->p(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Le/t/c/l;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    return-object v1
.end method

.method public final e(Le/t/c/l;)Lorg/acra/i/i;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/t/c/l<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)",
            "Lorg/acra/i/i;"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/acra/i/i;->e:Le/t/c/l;

    return-object p0
.end method

.method public final f(I)Lorg/acra/i/i;
    .locals 0

    .line 1
    iput p1, p0, Lorg/acra/i/i;->c:I

    return-object p0
.end method

.method public final g(I)Lorg/acra/i/i;
    .locals 0

    .line 1
    iput p1, p0, Lorg/acra/i/i;->d:I

    return-object p0
.end method

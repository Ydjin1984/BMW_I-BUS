.class public Lg/a/a/g/b;
.super Ljava/lang/Object;
.source "Unzip.java"


# instance fields
.field private a:Lg/a/a/e/l;


# direct methods
.method public constructor <init>(Lg/a/a/e/l;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 2
    iput-object p1, p0, Lg/a/a/g/b;->a:Lg/a/a/e/l;

    return-void

    .line 3
    :cond_0
    new-instance p1, Lg/a/a/c/a;

    const-string v0, "ZipModel is null"

    invoke-direct {p1, v0}, Lg/a/a/c/a;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic a(Lg/a/a/g/b;Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lg/a/a/g/b;->d(Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;)V

    return-void
.end method

.method private b(Lg/a/a/e/f;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_3

    .line 1
    invoke-static {p2}, Lg/a/a/h/e;->v(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2
    invoke-virtual {p1}, Lg/a/a/e/f;->l()Ljava/lang/String;

    move-result-object p1

    .line 3
    invoke-static {p3}, Lg/a/a/h/e;->v(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p1

    .line 4
    :goto_0
    invoke-static {p3}, Lg/a/a/h/e;->v(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 5
    :cond_1
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6
    :try_start_0
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-virtual {p2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    .line 8
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 9
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_2

    .line 10
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception p1

    .line 11
    new-instance p2, Lg/a/a/c/a;

    invoke-direct {p2, p1}, Lg/a/a/c/a;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 12
    :cond_3
    new-instance p1, Lg/a/a/c/a;

    const-string p2, "Cannot check output directory structure...one of the parameters was null"

    invoke-direct {p1, p2}, Lg/a/a/c/a;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private d(Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;)V
    .locals 2

    if-eqz p1, :cond_4

    .line 1
    :try_start_0
    invoke-virtual {p1}, Lg/a/a/e/f;->l()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Lg/a/a/f/a;->g(Ljava/lang/String;)V

    .line 2
    sget-object v0, Lg/a/a/h/c;->b:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, p2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4
    :cond_0
    invoke-virtual {p1}, Lg/a/a/e/f;->w()Z

    move-result v0
    :try_end_0
    .catch Lg/a/a/c/a; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v0, :cond_2

    .line 5
    :try_start_1
    invoke-virtual {p1}, Lg/a/a/e/f;->l()Ljava/lang/String;

    move-result-object p1

    .line 6
    invoke-static {p1}, Lg/a/a/h/e;->v(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    return-void

    .line 7
    :cond_1
    new-instance p3, Ljava/lang/StringBuffer;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 8
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 9
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_3

    .line 10
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 11
    :try_start_2
    invoke-virtual {p5, p1}, Lg/a/a/f/a;->a(Ljava/lang/Throwable;)V

    .line 12
    new-instance p2, Lg/a/a/c/a;

    invoke-direct {p2, p1}, Lg/a/a/c/a;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 13
    :cond_2
    invoke-direct {p0, p1, p2, p4}, Lg/a/a/g/b;->b(Lg/a/a/e/f;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    new-instance v0, Lg/a/a/g/c;

    iget-object v1, p0, Lg/a/a/g/b;->a:Lg/a/a/e/l;

    invoke-direct {v0, v1, p1}, Lg/a/a/g/c;-><init>(Lg/a/a/e/l;Lg/a/a/e/f;)V
    :try_end_2
    .catch Lg/a/a/c/a; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 15
    :try_start_3
    invoke-virtual {v0, p5, p2, p4, p3}, Lg/a/a/g/c;->t(Lg/a/a/f/a;Ljava/lang/String;Ljava/lang/String;Lg/a/a/e/h;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    :cond_3
    :goto_0
    return-void

    :catch_1
    move-exception p1

    .line 16
    :try_start_4
    invoke-virtual {p5, p1}, Lg/a/a/f/a;->a(Ljava/lang/Throwable;)V

    .line 17
    new-instance p2, Lg/a/a/c/a;

    invoke-direct {p2, p1}, Lg/a/a/c/a;-><init>(Ljava/lang/Throwable;)V

    throw p2
    :try_end_4
    .catch Lg/a/a/c/a; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    move-exception p1

    .line 18
    invoke-virtual {p5, p1}, Lg/a/a/f/a;->a(Ljava/lang/Throwable;)V

    .line 19
    new-instance p2, Lg/a/a/c/a;

    invoke-direct {p2, p1}, Lg/a/a/c/a;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_3
    move-exception p1

    .line 20
    invoke-virtual {p5, p1}, Lg/a/a/f/a;->a(Ljava/lang/Throwable;)V

    .line 21
    throw p1

    .line 22
    :cond_4
    new-instance p1, Lg/a/a/c/a;

    const-string p2, "fileHeader is null"

    invoke-direct {p1, p2}, Lg/a/a/c/a;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public c(Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;Z)V
    .locals 9

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p5, v0}, Lg/a/a/f/a;->f(I)V

    .line 2
    invoke-virtual {p1}, Lg/a/a/e/f;->c()J

    move-result-wide v1

    invoke-virtual {p5, v1, v2}, Lg/a/a/f/a;->k(J)V

    .line 3
    invoke-virtual {p5, v0}, Lg/a/a/f/a;->j(I)V

    const/4 v0, 0x0

    .line 4
    invoke-virtual {p5, v0}, Lg/a/a/f/a;->h(I)V

    .line 5
    invoke-virtual {p1}, Lg/a/a/e/f;->l()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Lg/a/a/f/a;->g(Ljava/lang/String;)V

    if-eqz p6, :cond_0

    .line 6
    new-instance p6, Lg/a/a/g/a;

    const-string v3, "Zip4j"

    move-object v1, p6

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v1 .. v8}, Lg/a/a/g/a;-><init>(Lg/a/a/g/b;Ljava/lang/String;Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;)V

    .line 7
    invoke-virtual {p6}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 8
    :cond_0
    invoke-direct/range {p0 .. p5}, Lg/a/a/g/b;->d(Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;)V

    .line 9
    invoke-virtual {p5}, Lg/a/a/f/a;->b()V

    :goto_0
    return-void

    .line 10
    :cond_1
    new-instance p1, Lg/a/a/c/a;

    const-string p2, "fileHeader is null"

    invoke-direct {p1, p2}, Lg/a/a/c/a;-><init>(Ljava/lang/String;)V

    throw p1
.end method

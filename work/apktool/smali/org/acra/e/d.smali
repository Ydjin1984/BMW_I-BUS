.class public final Lorg/acra/e/d;
.super Lorg/acra/e/a;
.source "MultipartHttpRequest.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/e/d$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/acra/e/a<",
        "Le/i<",
        "+",
        "Ljava/lang/String;",
        "+",
        "Ljava/util/List<",
        "+",
        "Landroid/net/Uri;",
        ">;>;>;"
    }
.end annotation


# static fields
.field public static final j:Lorg/acra/e/d$a;


# instance fields
.field private final k:Landroid/content/Context;

.field private final l:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/e/d$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/acra/e/d$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lorg/acra/e/d;->j:Lorg/acra/e/d$a;

    return-void
.end method

.method public constructor <init>(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/acra/config/f;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object v9, p0

    move-object v10, p2

    move-object v11, p3

    const-string v0, "config"

    move-object v1, p1

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v3, Lorg/acra/sender/HttpSender$Method;->POST:Lorg/acra/sender/HttpSender$Method;

    move-object v0, p0

    move-object v2, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lorg/acra/e/a;-><init>(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V

    .line 2
    iput-object v10, v9, Lorg/acra/e/d;->k:Landroid/content/Context;

    iput-object v11, v9, Lorg/acra/e/d;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic e(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 1
    check-cast p2, Le/i;

    invoke-virtual {p0, p1, p2}, Lorg/acra/e/d;->j(Landroid/content/Context;Le/i;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic h(Ljava/io/OutputStream;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p2, Le/i;

    invoke-virtual {p0, p1, p2}, Lorg/acra/e/d;->k(Ljava/io/OutputStream;Le/i;)V

    return-void
.end method

.method protected j(Landroid/content/Context;Le/i;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Le/i<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "t"

    invoke-static {p2, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "multipart/form-data; boundary=%&ACRA_REPORT_DIVIDER&%"

    return-object p1
.end method

.method protected k(Ljava/io/OutputStream;Le/i;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Le/i<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;>;)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "outputStream"

    invoke-static {v2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "content"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v4, Ljava/io/PrintWriter;

    new-instance v0, Ljava/io/OutputStreamWriter;

    const-string v5, "UTF-8"

    invoke-direct {v0, v2, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v4, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    const-string v5, "\r\n--%&ACRA_REPORT_DIVIDER&%\r\n"

    .line 2
    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v0

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    const-string v8, "ACRA_REPORT"

    const/4 v9, 0x0

    aput-object v8, v7, v9

    const-string v8, ""

    const/4 v10, 0x1

    aput-object v8, v7, v10

    const-string v8, "Content-Disposition: form-data; name=\"%s\"; filename=\"%s\"\r\n"

    .line 3
    invoke-virtual {v0, v8, v7}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    move-result-object v0

    new-array v7, v10, [Ljava/lang/Object;

    .line 4
    iget-object v11, v1, Lorg/acra/e/d;->l:Ljava/lang/String;

    aput-object v11, v7, v9

    const-string v11, "Content-Type: %s\r\n"

    invoke-virtual {v0, v11, v7}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    move-result-object v0

    const-string v7, "\r\n"

    .line 5
    invoke-virtual {v0, v7}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v0

    .line 6
    invoke-virtual/range {p2 .. p2}, Le/i;->d()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v0, v12}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    .line 7
    invoke-virtual/range {p2 .. p2}, Le/i;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 8
    :try_start_0
    sget-object v12, Lorg/acra/i/m;->a:Lorg/acra/i/m;

    iget-object v13, v1, Lorg/acra/e/d;->k:Landroid/content/Context;

    invoke-virtual {v12, v13, v0}, Lorg/acra/i/m;->b(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v13

    .line 9
    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v14

    new-array v15, v6, [Ljava/lang/Object;

    const-string v16, "ACRA_ATTACHMENT"

    aput-object v16, v15, v9

    aput-object v13, v15, v10

    .line 10
    invoke-virtual {v14, v8, v15}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    move-result-object v13

    new-array v14, v10, [Ljava/lang/Object;

    .line 11
    iget-object v15, v1, Lorg/acra/e/d;->k:Landroid/content/Context;

    invoke-virtual {v12, v15, v0}, Lorg/acra/i/m;->c(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v9

    invoke-virtual {v13, v11, v14}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    move-result-object v13

    .line 12
    invoke-virtual {v13, v7}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v13

    .line 13
    invoke-virtual {v13}, Ljava/io/PrintWriter;->flush()V

    .line 14
    iget-object v13, v1, Lorg/acra/e/d;->k:Landroid/content/Context;

    invoke-virtual {v12, v13, v2, v0}, Lorg/acra/i/m;->a(Landroid/content/Context;Ljava/io/OutputStream;Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 15
    sget-object v12, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v13, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v14, "Not sending attachment"

    .line 16
    invoke-interface {v12, v13, v14, v0}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :cond_0
    const-string v0, "\r\n--%&ACRA_REPORT_DIVIDER&%--\r\n"

    .line 17
    invoke-virtual {v4, v0}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

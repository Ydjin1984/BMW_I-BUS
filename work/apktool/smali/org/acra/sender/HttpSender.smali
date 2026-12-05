.class public Lorg/acra/sender/HttpSender;
.super Ljava/lang/Object;
.source "HttpSender.kt"

# interfaces
.implements Lorg/acra/sender/g;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/sender/HttpSender$Method;,
        Lorg/acra/sender/HttpSender$a;
    }
.end annotation


# instance fields
.field private final a:Lorg/acra/config/f;

.field private final b:Lorg/acra/config/k;

.field private final c:Landroid/net/Uri;

.field private final d:Lorg/acra/sender/HttpSender$Method;

.field private final e:Lorg/acra/data/StringFormat;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/acra/config/f;Lorg/acra/sender/HttpSender$Method;Lorg/acra/data/StringFormat;Ljava/lang/String;)V
    .locals 2

    const-string v0, "config"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lorg/acra/sender/HttpSender;->a:Lorg/acra/config/f;

    .line 3
    const-class v0, Lorg/acra/config/k;

    invoke-static {p1, v0}, Lorg/acra/config/b;->b(Lorg/acra/config/f;Ljava/lang/Class;)Lorg/acra/config/c;

    move-result-object v0

    check-cast v0, Lorg/acra/config/k;

    .line 4
    iput-object v0, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    if-nez p4, :cond_0

    .line 5
    invoke-virtual {v0}, Lorg/acra/config/k;->p()Ljava/lang/String;

    move-result-object p4

    :cond_0
    invoke-static {p4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    const-string v1, "parse(formUri ?: httpConfig.uri)"

    invoke-static {p4, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p4, p0, Lorg/acra/sender/HttpSender;->c:Landroid/net/Uri;

    if-nez p2, :cond_1

    .line 6
    invoke-virtual {v0}, Lorg/acra/config/k;->k()Lorg/acra/sender/HttpSender$Method;

    move-result-object p2

    :cond_1
    iput-object p2, p0, Lorg/acra/sender/HttpSender;->d:Lorg/acra/sender/HttpSender$Method;

    if-nez p3, :cond_2

    .line 7
    invoke-virtual {p1}, Lorg/acra/config/f;->x()Lorg/acra/data/StringFormat;

    move-result-object p3

    :cond_2
    iput-object p3, p0, Lorg/acra/sender/HttpSender;->e:Lorg/acra/data/StringFormat;

    return-void
.end method

.method public synthetic constructor <init>(Lorg/acra/config/f;Lorg/acra/sender/HttpSender$Method;Lorg/acra/data/StringFormat;Ljava/lang/String;ILe/t/d/g;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 8
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/acra/sender/HttpSender;-><init>(Lorg/acra/config/f;Lorg/acra/sender/HttpSender$Method;Lorg/acra/data/StringFormat;Ljava/lang/String;)V

    return-void
.end method

.method private e(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    const-string v2, "ACRA-NULL-STRING"

    invoke-static {v2, p1}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method


# virtual methods
.method public a(Landroid/content/Context;Lorg/acra/data/b;)V
    .locals 13

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "errorContent"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/acra/sender/HttpSender;->c:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mFormUri.toString()"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-boolean v1, Lorg/acra/a;->b:Z

    if-eqz v1, :cond_0

    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Connect to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    :cond_0
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->f:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :goto_0
    move-object v5, v1

    goto :goto_1

    .line 5
    :cond_1
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    invoke-virtual {v1}, Lorg/acra/config/k;->a()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/acra/sender/HttpSender;->e(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    invoke-virtual {v1}, Lorg/acra/config/k;->a()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v5, v2

    .line 6
    :goto_1
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->g:Ljava/lang/String;

    if-eqz v1, :cond_3

    move-object v6, v1

    goto :goto_2

    .line 7
    :cond_3
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    invoke-virtual {v1}, Lorg/acra/config/k;->c()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/acra/sender/HttpSender;->e(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    invoke-virtual {v1}, Lorg/acra/config/k;->c()Ljava/lang/String;

    move-result-object v2

    :cond_4
    move-object v6, v2

    .line 8
    :goto_2
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->a:Lorg/acra/config/f;

    invoke-virtual {v1}, Lorg/acra/config/f;->i()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Lorg/acra/sender/HttpSender$b;->c:Lorg/acra/sender/HttpSender$b;

    invoke-static {v1, v2}, Lorg/acra/i/f;->b(Ljava/lang/Class;Le/t/c/a;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/acra/attachment/a;

    iget-object v2, p0, Lorg/acra/sender/HttpSender;->a:Lorg/acra/config/f;

    invoke-interface {v1, p1, v2}, Lorg/acra/attachment/a;->a(Landroid/content/Context;Lorg/acra/config/f;)Ljava/util/List;

    move-result-object v12

    .line 9
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->e:Lorg/acra/data/StringFormat;

    invoke-virtual {p0, p2, v1}, Lorg/acra/sender/HttpSender;->d(Lorg/acra/data/b;Lorg/acra/data/StringFormat;)Ljava/lang/String;

    move-result-object v10

    .line 10
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->d:Lorg/acra/sender/HttpSender$Method;

    invoke-virtual {v1, v0, p2}, Lorg/acra/sender/HttpSender$Method;->createURL(Ljava/lang/String;Lorg/acra/data/b;)Ljava/net/URL;

    move-result-object v11

    .line 11
    iget-object v1, p0, Lorg/acra/sender/HttpSender;->a:Lorg/acra/config/f;

    iget-object v3, p0, Lorg/acra/sender/HttpSender;->d:Lorg/acra/sender/HttpSender$Method;

    iget-object p2, p0, Lorg/acra/sender/HttpSender;->e:Lorg/acra/data/StringFormat;

    invoke-virtual {p2}, Lorg/acra/data/StringFormat;->getMatchingHttpContentType()Ljava/lang/String;

    move-result-object v4

    iget-object p2, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    invoke-virtual {p2}, Lorg/acra/config/k;->h()I

    move-result v7

    .line 12
    iget-object p2, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    invoke-virtual {p2}, Lorg/acra/config/k;->n()I

    move-result v8

    iget-object p2, p0, Lorg/acra/sender/HttpSender;->b:Lorg/acra/config/k;

    invoke-virtual {p2}, Lorg/acra/config/k;->j()Ljava/util/Map;

    move-result-object v9

    move-object v0, p0

    move-object v2, p1

    .line 13
    invoke-virtual/range {v0 .. v12}, Lorg/acra/sender/HttpSender;->h(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/lang/String;Ljava/net/URL;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 14
    new-instance p2, Lorg/acra/sender/h;

    iget-object v0, p0, Lorg/acra/sender/HttpSender;->a:Lorg/acra/config/f;

    invoke-virtual {v0}, Lorg/acra/config/f;->x()Lorg/acra/data/StringFormat;

    move-result-object v0

    iget-object v1, p0, Lorg/acra/sender/HttpSender;->d:Lorg/acra/sender/HttpSender$Method;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while sending "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " report via Http "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/acra/sender/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    :goto_3
    throw p2

    :goto_4
    goto :goto_3
.end method

.method public synthetic b()Z
    .locals 1

    invoke-static {p0}, Lorg/acra/sender/f;->a(Lorg/acra/sender/g;)Z

    move-result v0

    return v0
.end method

.method public synthetic c(Landroid/content/Context;Lorg/acra/data/b;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/acra/sender/f;->b(Lorg/acra/sender/g;Landroid/content/Context;Lorg/acra/data/b;Landroid/os/Bundle;)V

    return-void
.end method

.method protected d(Lorg/acra/data/b;Lorg/acra/data/StringFormat;)Ljava/lang/String;
    .locals 7

    const-string v0, "format"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v0, p0, Lorg/acra/sender/HttpSender;->a:Lorg/acra/config/f;

    invoke-virtual {v0}, Lorg/acra/config/f;->w()Ljava/util/List;

    move-result-object v3

    const-string v4, "&"

    const-string v5, "\n"

    const/4 v6, 0x1

    move-object v1, p2

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lorg/acra/data/StringFormat;->toFormattedString(Lorg/acra/data/b;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected f(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/lang/String;Ljava/net/URL;Ljava/util/List;)V
    .locals 13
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
            ">;",
            "Ljava/lang/String;",
            "Ljava/net/URL;",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p9

    move-object/from16 v1, p10

    move-object/from16 v2, p11

    const-string v3, "configuration"

    move-object v5, p1

    invoke-static {p1, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "context"

    move-object v6, p2

    invoke-static {p2, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "contentType"

    move-object/from16 v7, p3

    invoke-static {v7, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "content"

    invoke-static {v0, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "url"

    invoke-static {v1, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "attachments"

    invoke-static {v2, v3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v3, Lorg/acra/e/d;

    move-object v4, v3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move-object/from16 v12, p8

    invoke-direct/range {v4 .. v12}, Lorg/acra/e/d;-><init>(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V

    invoke-static {v0, v2}, Le/k;->a(Ljava/lang/Object;Ljava/lang/Object;)Le/i;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Lorg/acra/e/a;->g(Ljava/net/URL;Ljava/lang/Object;)V

    return-void
.end method

.method protected g(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/net/URL;Landroid/net/Uri;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/acra/config/f;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/net/URL;",
            "Landroid/net/Uri;",
            ")V"
        }
    .end annotation

    move-object v0, p2

    move-object/from16 v9, p9

    const-string v1, "configuration"

    move-object v2, p1

    invoke-static {p1, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "context"

    invoke-static {p2, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "url"

    move-object/from16 v3, p8

    invoke-static {v3, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "attachment"

    invoke-static {v9, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    new-instance v10, Ljava/net/URL;

    invoke-virtual/range {p8 .. p8}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lorg/acra/i/m;->a:Lorg/acra/i/m;

    invoke-virtual {v3, p2, v9}, Lorg/acra/i/m;->b(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 2
    new-instance v11, Lorg/acra/e/b;

    move-object v1, v11

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lorg/acra/e/b;-><init>(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V

    invoke-virtual {v11, v10, v9}, Lorg/acra/e/a;->g(Ljava/net/URL;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3
    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    const-string v2, "Not sending attachment"

    invoke-interface {v1, v2, v0}, Lorg/acra/f/a;->d(Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method protected h(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/lang/String;Ljava/net/URL;Ljava/util/List;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/acra/config/f;",
            "Landroid/content/Context;",
            "Lorg/acra/sender/HttpSender$Method;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/net/URL;",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    const-string v0, "configuration"

    move-object/from16 v11, p1

    invoke-static {v11, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    move-object/from16 v12, p2

    invoke-static {v12, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "method"

    move-object/from16 v1, p3

    invoke-static {v1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    move-object/from16 v4, p4

    invoke-static {v4, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "content"

    move-object/from16 v10, p10

    invoke-static {v10, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    move-object/from16 v13, p11

    invoke-static {v13, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attachments"

    move-object/from16 v14, p12

    invoke-static {v14, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lorg/acra/sender/HttpSender$a;->a:[I

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 2
    :cond_0
    invoke-virtual/range {p0 .. p11}, Lorg/acra/sender/HttpSender;->i(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/lang/String;Ljava/net/URL;)V

    .line 3
    invoke-interface/range {p12 .. p12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/net/Uri;

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p11

    .line 4
    invoke-virtual/range {v1 .. v10}, Lorg/acra/sender/HttpSender;->g(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/net/URL;Landroid/net/Uri;)V

    goto :goto_0

    .line 5
    :cond_1
    invoke-interface/range {p12 .. p12}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6
    invoke-virtual/range {p0 .. p11}, Lorg/acra/sender/HttpSender;->i(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/lang/String;Ljava/net/URL;)V

    goto :goto_1

    :cond_2
    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    .line 7
    invoke-virtual/range {v1 .. v12}, Lorg/acra/sender/HttpSender;->f(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/lang/String;Ljava/net/URL;Ljava/util/List;)V

    :cond_3
    :goto_1
    return-void
.end method

.method protected i(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;Ljava/lang/String;Ljava/net/URL;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/acra/config/f;",
            "Landroid/content/Context;",
            "Lorg/acra/sender/HttpSender$Method;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/net/URL;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p10

    move-object/from16 v1, p11

    const-string v2, "configuration"

    move-object v4, p1

    invoke-static {p1, v2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "context"

    move-object v5, p2

    invoke-static {p2, v2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "method"

    move-object/from16 v6, p3

    invoke-static {v6, v2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "contentType"

    move-object/from16 v7, p4

    invoke-static {v7, v2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "content"

    invoke-static {v0, v2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "url"

    invoke-static {v1, v2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v2, Lorg/acra/e/c;

    move-object v3, v2

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move-object/from16 v12, p9

    invoke-direct/range {v3 .. v12}, Lorg/acra/e/c;-><init>(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V

    invoke-virtual {v2, v1, v0}, Lorg/acra/e/a;->g(Ljava/net/URL;Ljava/lang/Object;)V

    return-void
.end method

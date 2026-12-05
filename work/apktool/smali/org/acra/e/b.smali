.class public final Lorg/acra/e/b;
.super Lorg/acra/e/a;
.source "BinaryHttpRequest.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/acra/e/a<",
        "Landroid/net/Uri;",
        ">;"
    }
.end annotation


# instance fields
.field private final j:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lorg/acra/config/f;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V
    .locals 10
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
            ">;)V"
        }
    .end annotation

    move-object v9, p2

    const-string v0, "config"

    move-object v1, p1

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v3, Lorg/acra/sender/HttpSender$Method;->PUT:Lorg/acra/sender/HttpSender$Method;

    move-object v0, p0

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lorg/acra/e/a;-><init>(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V

    .line 2
    iput-object v9, v0, Lorg/acra/e/b;->j:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public bridge synthetic e(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 1
    check-cast p2, Landroid/net/Uri;

    invoke-virtual {p0, p1, p2}, Lorg/acra/e/b;->j(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic h(Ljava/io/OutputStream;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p2, Landroid/net/Uri;

    invoke-virtual {p0, p1, p2}, Lorg/acra/e/b;->k(Ljava/io/OutputStream;Landroid/net/Uri;)V

    return-void
.end method

.method protected j(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lorg/acra/i/m;->a:Lorg/acra/i/m;

    invoke-virtual {v0, p1, p2}, Lorg/acra/i/m;->c(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected k(Ljava/io/OutputStream;Landroid/net/Uri;)V
    .locals 2

    const-string v0, "outputStream"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "content"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lorg/acra/i/m;->a:Lorg/acra/i/m;

    iget-object v1, p0, Lorg/acra/e/b;->j:Landroid/content/Context;

    invoke-virtual {v0, v1, p1, p2}, Lorg/acra/i/m;->a(Landroid/content/Context;Ljava/io/OutputStream;Landroid/net/Uri;)V

    return-void
.end method

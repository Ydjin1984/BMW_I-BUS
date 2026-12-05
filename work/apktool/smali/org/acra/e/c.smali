.class public final Lorg/acra/e/c;
.super Lorg/acra/e/a;
.source "DefaultHttpRequest.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/acra/e/a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V
    .locals 11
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
            ">;)V"
        }
    .end annotation

    move-object v0, p4

    const-string v1, "config"

    move-object v3, p1

    invoke-static {p1, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "context"

    move-object v4, p2

    invoke-static {p2, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "method"

    move-object v5, p3

    invoke-static {p3, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "contentType"

    invoke-static {p4, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p0

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    .line 1
    invoke-direct/range {v2 .. v10}, Lorg/acra/e/a;-><init>(Lorg/acra/config/f;Landroid/content/Context;Lorg/acra/sender/HttpSender$Method;Ljava/lang/String;Ljava/lang/String;IILjava/util/Map;)V

    move-object v1, p0

    .line 2
    iput-object v0, v1, Lorg/acra/e/c;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic e(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 1
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/acra/e/c;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic h(Ljava/io/OutputStream;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/acra/e/c;->k(Ljava/io/OutputStream;Ljava/lang/String;)V

    return-void
.end method

.method protected j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "t"

    invoke-static {p2, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lorg/acra/e/c;->j:Ljava/lang/String;

    return-object p1
.end method

.method protected k(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 1

    const-string v0, "outputStream"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "content"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Le/y/c;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    const-string v0, "this as java.lang.String).getBytes(charset)"

    invoke-static {p2, v0}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

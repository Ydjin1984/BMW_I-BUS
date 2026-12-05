.class public final Lorg/acra/file/a;
.super Ljava/lang/Object;
.source "BulkReportDeleter.kt"


# instance fields
.field private final a:Lorg/acra/file/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lorg/acra/file/d;

    invoke-direct {v0, p1}, Lorg/acra/file/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/acra/file/a;->a:Lorg/acra/file/d;

    return-void
.end method


# virtual methods
.method public final a(ZI)V
    .locals 6

    if-eqz p1, :cond_0

    .line 1
    iget-object p1, p0, Lorg/acra/file/a;->a:Lorg/acra/file/d;

    invoke-virtual {p1}, Lorg/acra/file/d;->b()[Ljava/io/File;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/acra/file/a;->a:Lorg/acra/file/d;

    invoke-virtual {p1}, Lorg/acra/file/d;->d()[Ljava/io/File;

    move-result-object p1

    .line 2
    :goto_0
    new-instance v0, Lorg/acra/file/a$a;

    invoke-direct {v0}, Lorg/acra/file/a$a;-><init>()V

    invoke-static {p1, v0}, Le/p/b;->h([Ljava/lang/Object;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    .line 3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, p2

    :goto_1
    if-ge v0, v1, :cond_2

    .line 4
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result p2

    if-nez p2, :cond_1

    .line 5
    sget-object p2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 6
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not delete report : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v2, v3}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

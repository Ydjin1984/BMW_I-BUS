.class public final Lorg/acra/c/c;
.super Ljava/lang/Object;
.source "ReportBuilder.kt"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/Thread;

.field private c:Ljava/lang/Throwable;

.field private final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Z

.field private f:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/acra/c/c;->d:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final a(Lorg/acra/c/d;)V
    .locals 1

    const-string v0, "reportExecutor"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/c/c;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/acra/c/c;->c:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    const-string v0, "Report requested by developer"

    .line 2
    iput-object v0, p0, Lorg/acra/c/c;->a:Ljava/lang/String;

    .line 3
    :cond_0
    invoke-virtual {p1, p0}, Lorg/acra/c/d;->b(Lorg/acra/c/c;)V

    return-void
.end method

.method public final b(Ljava/util/Map;)Lorg/acra/c/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/acra/c/c;"
        }
    .end annotation

    const-string v0, "customData"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/c/c;->d:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object p0
.end method

.method public final c()Lorg/acra/c/c;
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lorg/acra/c/c;->f:Z

    return-object p0
.end method

.method public final d(Ljava/lang/Throwable;)Lorg/acra/c/c;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/acra/c/c;->c:Ljava/lang/Throwable;

    return-object p0
.end method

.method public final e()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lorg/acra/c/c;->d:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public final f()Ljava/lang/Throwable;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/c/c;->c:Ljava/lang/Throwable;

    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/c/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final h()Ljava/lang/Thread;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/c/c;->b:Ljava/lang/Thread;

    return-object v0
.end method

.method public final i()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/c/c;->f:Z

    return v0
.end method

.method public final j()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/c/c;->e:Z

    return v0
.end method

.method public final k(Ljava/lang/Thread;)Lorg/acra/c/c;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/acra/c/c;->b:Ljava/lang/Thread;

    return-object p0
.end method

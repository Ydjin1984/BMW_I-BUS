.class public Li/b/h/b;
.super Ljava/lang/Object;
.source "Headers.java"


# instance fields
.field protected a:Li/b/a/b;

.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Li/b/a/b;

    invoke-direct {v0}, Li/b/a/b;-><init>()V

    iput-object v0, p0, Li/b/h/b;->a:Li/b/a/b;

    .line 3
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Li/b/h/b;->b:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Li/b/h/b;->d:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0}, Li/b/h/b;->b()Ljava/lang/String;

    move-result-object v0

    .line 3
    iget-object v1, p0, Li/b/h/b;->a:Li/b/a/b;

    invoke-virtual {v1, v0}, Li/b/a/b;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Li/b/h/b;->d:Ljava/lang/String;

    .line 4
    :cond_0
    iget-object v0, p0, Li/b/h/b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/b;->c:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Li/b/h/b;->b:Ljava/util/Map;

    invoke-static {v0}, Li/b/b/a;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Li/b/h/b;->c:Ljava/lang/String;

    .line 3
    :cond_0
    iget-object v0, p0, Li/b/h/b;->c:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/b;->b:Ljava/util/Map;

    invoke-static {v0, p1}, Li/b/j/i;->a(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method d(Ljava/lang/String;)V
    .locals 1

    .line 1
    iput-object p1, p0, Li/b/h/b;->d:Ljava/lang/String;

    .line 2
    iget-object v0, p0, Li/b/h/b;->a:Li/b/a/b;

    invoke-virtual {v0, p1}, Li/b/a/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Li/b/h/b;->e(Ljava/lang/String;)V

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Li/b/h/b;->d:Ljava/lang/String;

    .line 2
    iput-object p1, p0, Li/b/h/b;->c:Ljava/lang/String;

    .line 3
    invoke-static {p1}, Li/b/b/a;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Li/b/h/b;->b:Ljava/util/Map;

    return-void
.end method

.method public f(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Li/b/h/b;->b:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Li/b/h/b;->c:Ljava/lang/String;

    .line 3
    iput-object p1, p0, Li/b/h/b;->d:Ljava/lang/String;

    return-void
.end method

.method public g(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Li/b/h/b;->f(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

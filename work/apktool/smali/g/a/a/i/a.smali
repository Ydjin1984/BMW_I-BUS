.class Lg/a/a/i/a;
.super Ljava/lang/Thread;
.source "ZipEngine.java"


# instance fields
.field final synthetic b:Lg/a/a/i/b;

.field private final synthetic c:Ljava/util/ArrayList;

.field private final synthetic d:Lg/a/a/e/m;

.field private final synthetic e:Lg/a/a/f/a;


# direct methods
.method constructor <init>(Lg/a/a/i/b;Ljava/lang/String;Ljava/util/ArrayList;Lg/a/a/e/m;Lg/a/a/f/a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 2
    iput-object p1, p0, Lg/a/a/i/a;->b:Lg/a/a/i/b;

    iput-object p3, p0, Lg/a/a/i/a;->c:Ljava/util/ArrayList;

    iput-object p4, p0, Lg/a/a/i/a;->d:Lg/a/a/e/m;

    iput-object p5, p0, Lg/a/a/i/a;->e:Lg/a/a/f/a;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lg/a/a/i/a;->b:Lg/a/a/i/b;

    iget-object v1, p0, Lg/a/a/i/a;->c:Ljava/util/ArrayList;

    iget-object v2, p0, Lg/a/a/i/a;->d:Lg/a/a/e/m;

    iget-object v3, p0, Lg/a/a/i/a;->e:Lg/a/a/f/a;

    invoke-static {v0, v1, v2, v3}, Lg/a/a/i/b;->a(Lg/a/a/i/b;Ljava/util/ArrayList;Lg/a/a/e/m;Lg/a/a/f/a;)V
    :try_end_0
    .catch Lg/a/a/c/a; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.class Lg/a/a/g/a;
.super Ljava/lang/Thread;
.source "Unzip.java"


# instance fields
.field final synthetic b:Lg/a/a/g/b;

.field private final synthetic c:Lg/a/a/e/f;

.field private final synthetic d:Ljava/lang/String;

.field private final synthetic e:Lg/a/a/e/h;

.field private final synthetic f:Ljava/lang/String;

.field private final synthetic g:Lg/a/a/f/a;


# direct methods
.method constructor <init>(Lg/a/a/g/b;Ljava/lang/String;Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 2
    iput-object p1, p0, Lg/a/a/g/a;->b:Lg/a/a/g/b;

    iput-object p3, p0, Lg/a/a/g/a;->c:Lg/a/a/e/f;

    iput-object p4, p0, Lg/a/a/g/a;->d:Ljava/lang/String;

    iput-object p6, p0, Lg/a/a/g/a;->f:Ljava/lang/String;

    iput-object p7, p0, Lg/a/a/g/a;->g:Lg/a/a/f/a;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :try_start_0
    iget-object v0, p0, Lg/a/a/g/a;->b:Lg/a/a/g/b;

    iget-object v1, p0, Lg/a/a/g/a;->c:Lg/a/a/e/f;

    iget-object v2, p0, Lg/a/a/g/a;->d:Ljava/lang/String;

    iget-object v3, p0, Lg/a/a/g/a;->e:Lg/a/a/e/h;

    iget-object v4, p0, Lg/a/a/g/a;->f:Ljava/lang/String;

    iget-object v5, p0, Lg/a/a/g/a;->g:Lg/a/a/f/a;

    invoke-static/range {v0 .. v5}, Lg/a/a/g/b;->a(Lg/a/a/g/b;Lg/a/a/e/f;Ljava/lang/String;Lg/a/a/e/h;Ljava/lang/String;Lg/a/a/f/a;)V

    .line 2
    iget-object v0, p0, Lg/a/a/g/a;->g:Lg/a/a/f/a;

    invoke-virtual {v0}, Lg/a/a/f/a;->b()V
    :try_end_0
    .catch Lg/a/a/c/a; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

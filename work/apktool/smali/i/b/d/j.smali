.class public Li/b/d/j;
.super Li/b/c/f;
.source "DirectKeyManagementAlgorithm.java"

# interfaces
.implements Li/b/d/m;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Li/b/c/f;-><init>()V

    const-string v0, "dir"

    .line 2
    invoke-virtual {p0, v0}, Li/b/c/f;->h(Ljava/lang/String;)V

    .line 3
    sget-object v0, Li/b/i/g;->c:Li/b/i/g;

    invoke-virtual {p0, v0}, Li/b/c/f;->j(Li/b/i/g;)V

    const-string v0, "oct"

    .line 4
    invoke-virtual {p0, v0}, Li/b/c/f;->k(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public c()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

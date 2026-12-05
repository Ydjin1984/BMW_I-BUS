.class public abstract Lc/a/a/a/k/c;
.super Lc/a/a/a/k/d;
.source "BarLineScatterCandleBubbleRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/a/a/a/k/c$a;
    }
.end annotation


# instance fields
.field protected g:Lc/a/a/a/k/c$a;


# direct methods
.method public constructor <init>(Lc/a/a/a/a/a;Lc/a/a/a/l/i;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lc/a/a/a/k/d;-><init>(Lc/a/a/a/a/a;Lc/a/a/a/l/i;)V

    .line 2
    new-instance p1, Lc/a/a/a/k/c$a;

    invoke-direct {p1, p0}, Lc/a/a/a/k/c$a;-><init>(Lc/a/a/a/k/c;)V

    iput-object p1, p0, Lc/a/a/a/k/c;->g:Lc/a/a/a/k/c$a;

    return-void
.end method


# virtual methods
.method protected h(Lc/a/a/a/d/j;Lc/a/a/a/g/b/b;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1
    :cond_0
    invoke-interface {p2, p1}, Lc/a/a/a/g/b/d;->F(Lc/a/a/a/d/j;)I

    move-result p1

    int-to-float p1, p1

    .line 2
    invoke-interface {p2}, Lc/a/a/a/g/b/d;->u()I

    move-result p2

    int-to-float p2, p2

    iget-object v1, p0, Lc/a/a/a/k/d;->b:Lc/a/a/a/a/a;

    invoke-virtual {v1}, Lc/a/a/a/a/a;->c()F

    move-result v1

    mul-float p2, p2, v1

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_1

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method protected i(Lc/a/a/a/g/b/d;)Z
    .locals 1

    .line 1
    invoke-interface {p1}, Lc/a/a/a/g/b/d;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Lc/a/a/a/g/b/d;->m()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Lc/a/a/a/g/b/d;->P()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

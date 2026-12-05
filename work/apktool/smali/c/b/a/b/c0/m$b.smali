.class Lc/b/a/b/c0/m$b;
.super Lc/b/a/b/c0/m$g;
.source "ShapePath.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/b/a/b/c0/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field private final b:Lc/b/a/b/c0/m$d;


# direct methods
.method public constructor <init>(Lc/b/a/b/c0/m$d;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/b/a/b/c0/m$g;-><init>()V

    .line 2
    iput-object p1, p0, Lc/b/a/b/c0/m$b;->b:Lc/b/a/b/c0/m$d;

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Matrix;Lc/b/a/b/b0/a;ILandroid/graphics/Canvas;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lc/b/a/b/c0/m$b;->b:Lc/b/a/b/c0/m$d;

    invoke-static {v0}, Lc/b/a/b/c0/m$d;->h(Lc/b/a/b/c0/m$d;)F

    move-result v6

    .line 2
    iget-object v0, p0, Lc/b/a/b/c0/m$b;->b:Lc/b/a/b/c0/m$d;

    invoke-static {v0}, Lc/b/a/b/c0/m$d;->i(Lc/b/a/b/c0/m$d;)F

    move-result v7

    .line 3
    new-instance v4, Landroid/graphics/RectF;

    iget-object v0, p0, Lc/b/a/b/c0/m$b;->b:Lc/b/a/b/c0/m$d;

    .line 4
    invoke-static {v0}, Lc/b/a/b/c0/m$d;->b(Lc/b/a/b/c0/m$d;)F

    move-result v0

    iget-object v1, p0, Lc/b/a/b/c0/m$b;->b:Lc/b/a/b/c0/m$d;

    invoke-static {v1}, Lc/b/a/b/c0/m$d;->c(Lc/b/a/b/c0/m$d;)F

    move-result v1

    iget-object v2, p0, Lc/b/a/b/c0/m$b;->b:Lc/b/a/b/c0/m$d;

    invoke-static {v2}, Lc/b/a/b/c0/m$d;->d(Lc/b/a/b/c0/m$d;)F

    move-result v2

    iget-object v3, p0, Lc/b/a/b/c0/m$b;->b:Lc/b/a/b/c0/m$d;

    invoke-static {v3}, Lc/b/a/b/c0/m$d;->e(Lc/b/a/b/c0/m$d;)F

    move-result v3

    invoke-direct {v4, v0, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v1, p2

    move-object v2, p4

    move-object v3, p1

    move v5, p3

    .line 5
    invoke-virtual/range {v1 .. v7}, Lc/b/a/b/b0/a;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;IFF)V

    return-void
.end method

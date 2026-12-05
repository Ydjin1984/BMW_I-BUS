.class Lcom/e39/ak/e39ibus/app/gl/c;
.super Ljava/lang/Object;
.source "cameraCB.java"

# interfaces
.implements Lcom/e39/ak/e39ibus/app/f3/e/a;


# instance fields
.field final a:Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/c;->a:Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;

    return-void
.end method


# virtual methods
.method public a(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/c;->a:Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->b:Z

    const/4 v1, 0x0

    .line 2
    iput v1, v0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->c:I

    .line 3
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->b()V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/c;->a:Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/c;->a:Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->e:Lcom/e39/ak/e39ibus/app/gl/b;

    if-eqz v0, :cond_0

    .line 6
    invoke-interface {v0, p1}, Lcom/e39/ak/e39ibus/app/gl/b;->a(Z)V

    :cond_0
    return-void
.end method

.method public b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/c;->a:Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->b:Z

    .line 2
    iput v1, v0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->c:I

    .line 3
    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    return-void
.end method

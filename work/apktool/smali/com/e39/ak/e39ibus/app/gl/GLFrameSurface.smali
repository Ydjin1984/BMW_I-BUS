.class public Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;
.super Landroid/opengl/GLSurfaceView;
.source "GLFrameSurface.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field b:Z

.field c:I

.field d:Lcom/e39/ak/e39ibus/app/f3/e/a;

.field e:Lcom/e39/ak/e39ibus/app/gl/b;

.field private f:Lcom/e39/ak/e39ibus/app/f3/e/b;

.field private g:Ljava/lang/String;

.field private h:Lcom/e39/ak/e39ibus/app/f3/b;

.field private i:Landroid/content/Context;

.field private j:Lcom/e39/ak/e39ibus/app/gl/a;

.field private k:Z

.field private l:Landroid/graphics/SurfaceTexture;

.field private m:I

.field private n:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 2
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->b:Z

    .line 3
    iput p2, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->c:I

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/gl/c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/gl/c;-><init>(Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->d:Lcom/e39/ak/e39ibus/app/f3/e/a;

    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->g:Ljava/lang/String;

    .line 6
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->k:Z

    const/4 v0, -0x1

    .line 7
    iput v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->m:I

    const/4 v0, 0x1

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->n:Z

    .line 9
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->i:Landroid/content/Context;

    const/4 p1, 0x2

    .line 10
    invoke-virtual {p0, p1}, Landroid/opengl/GLSurfaceView;->setEGLContextClientVersion(I)V

    .line 11
    invoke-virtual {p0, p0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 12
    invoke-virtual {p0, p2}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    .line 13
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->a()I

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->m:I

    .line 14
    new-instance p1, Landroid/graphics/SurfaceTexture;

    iget p2, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->m:I

    invoke-direct {p1, p2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->l:Landroid/graphics/SurfaceTexture;

    .line 15
    new-instance p1, Lcom/e39/ak/e39ibus/app/f3/e/b;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->i:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/f3/e/b;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->f:Lcom/e39/ak/e39ibus/app/f3/e/b;

    return-void
.end method

.method private a()I
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 1
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 2
    aget v0, v1, v2

    const v3, 0x8d65

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v0, 0x2801

    const v4, 0x46180400    # 9729.0f

    .line 3
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    .line 4
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v4, 0x812f

    .line 5
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    .line 6
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 7
    aget v0, v1, v2

    return v0
.end method


# virtual methods
.method b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->g:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->j:Lcom/e39/ak/e39ibus/app/gl/a;

    if-eqz v1, :cond_2

    const-string v1, "view_back"

    .line 2
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->k:Z

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->j:Lcom/e39/ak/e39ibus/app/gl/a;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/gl/a;->c(Z)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->h:Lcom/e39/ak/e39ibus/app/f3/b;

    const-string v2, "show_mirror"

    invoke-virtual {v0, v2}, Lcom/e39/ak/e39ibus/app/f3/b;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "true"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->j:Lcom/e39/ak/e39ibus/app/gl/a;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/gl/a;->c(Z)V

    goto :goto_0

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->j:Lcom/e39/ak/e39ibus/app/gl/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/gl/a;->c(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->l:Landroid/graphics/SurfaceTexture;

    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 2
    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->n:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->b:Z

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->c:I

    const/4 v0, 0x4

    if-le p1, v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->j:Lcom/e39/ak/e39ibus/app/gl/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/gl/a;->a()V

    return-void

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 4
    invoke-static {v0, v0, v0, p1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p1, 0x4100

    .line 5
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    return-void
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 1
    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->b:Z

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->c:I

    const/4 v0, 0x5

    if-gt p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 2
    iput p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->c:I

    .line 3
    :cond_0
    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    const/4 p1, 0x0

    .line 1
    invoke-static {p1, p1, p2, p3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->l:Landroid/graphics/SurfaceTexture;

    invoke-virtual {p1, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/gl/a;

    iget p2, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->m:I

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/gl/a;-><init>(I)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->j:Lcom/e39/ak/e39ibus/app/gl/a;

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/gl/GLFrameSurface;->b()V

    return-void
.end method

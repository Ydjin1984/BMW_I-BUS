.class public Lcom/e39/ak/e39ibus/app/f3/e/b;
.super Ljava/lang/Object;
.source "CameraManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/f3/e/b$c;,
        Lcom/e39/ak/e39ibus/app/f3/e/b$b;,
        Lcom/e39/ak/e39ibus/app/f3/e/b$a;
    }
.end annotation


# instance fields
.field a:Landroid/hardware/Camera$CameraInfo;

.field private b:[Ljava/lang/String;

.field private c:[I

.field private d:Z

.field private e:I

.field private f:Z

.field private g:I

.field private h:Lcom/e39/ak/e39ibus/app/f3/e/a;

.field private i:Landroid/hardware/Camera;

.field private j:I

.field private k:I

.field private l:Lcom/e39/ak/e39ibus/app/f3/e/c;

.field private m:Ljava/lang/String;

.field private n:Landroid/content/Context;

.field private o:Ljava/lang/Boolean;

.field private p:I

.field private q:Landroid/os/Handler;

.field private r:Ljava/util/concurrent/locks/Lock;

.field private s:I

.field private t:Landroid/media/CamcorderProfile;

.field private u:Landroid/content/BroadcastReceiver;

.field private v:Ljava/lang/Runnable;

.field private w:Landroid/graphics/SurfaceTexture;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    .line 1
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "backview"

    const-string v2, "backview_cvbs"

    const-string v3, "backview_usb"

    const-string v4, "frontview"

    const-string v5, "rightview"

    const-string v6, "avin"

    const-string v7, "dtv"

    const-string v8, "dvr"

    const-string v9, "dvd"

    const-string v10, "view_back"

    const-string v11, "view_back_cvbs"

    const-string v12, "view_back_usb"

    const-string v13, "view_front"

    const-string v14, "view_right"

    const-string v15, "front"

    .line 2
    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->b:[Ljava/lang/String;

    const/16 v1, 0x2d

    new-array v1, v1, [I

    .line 3
    fill-array-data v1, :array_0

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->c:[I

    const/4 v1, 0x0

    .line 4
    iput v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->p:I

    .line 5
    iput v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->s:I

    const/4 v2, 0x7

    .line 6
    iput v2, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->e:I

    .line 7
    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->d:Z

    .line 8
    iput v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->j:I

    .line 9
    iput v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    .line 10
    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->f:Z

    .line 11
    iput v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->g:I

    .line 12
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    const/4 v1, 0x0

    .line 13
    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->t:Landroid/media/CamcorderProfile;

    .line 14
    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->m:Ljava/lang/String;

    .line 15
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->o:Ljava/lang/Boolean;

    .line 16
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->q:Landroid/os/Handler;

    .line 17
    new-instance v1, Lcom/e39/ak/e39ibus/app/f3/e/b$a;

    invoke-direct {v1, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b$a;-><init>(Lcom/e39/ak/e39ibus/app/f3/e/b;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->v:Ljava/lang/Runnable;

    .line 18
    new-instance v1, Lcom/e39/ak/e39ibus/app/f3/e/b$b;

    invoke-direct {v1, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b$b;-><init>(Lcom/e39/ak/e39ibus/app/f3/e/b;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->u:Landroid/content/BroadcastReceiver;

    .line 19
    new-instance v1, Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/f3/b;-><init>()V

    const-string v2, "cvbs_available"

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/f3/b;->d(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->o:Ljava/lang/Boolean;

    move-object/from16 v1, p1

    .line 20
    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/f3/e/b;->n:Landroid/content/Context;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x80
        0x1
        0x0
        0x1
        0x1
        0x0
        0x2
        0x0
        0x0
        0x1
        0x6
        0x0
        0x1
        0x7
        0x1
        0x1
        0x2
        0x2
        0x1
        0x3
        0x6
        0x1
        0x4
        0x3
        0x1
        0x5
        0x4
        0x80
        0x1
        0x4
        0x1
        0x1
        0x4
        0x2
        0x1
        0x4
        0x1
        0x6
        0x4
        0x1
        0x7
        0x5
        0x2
        0x0
    .end array-data
.end method

.method private a()V
    .locals 9

    .line 1
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ge v2, v0, :cond_4

    .line 2
    new-instance v5, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v5}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 3
    invoke-static {v2, v5}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 4
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->o:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    const-string v7, "camera"

    if-eqz v6, :cond_0

    if-eqz v2, :cond_2

    .line 5
    :cond_0
    iget v5, v5, Landroid/hardware/Camera$CameraInfo;->facing:I

    const/4 v6, 0x2

    if-eqz v5, :cond_1

    .line 6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ":FRONT"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 7
    iget v5, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-ne v5, v6, :cond_1

    iget v5, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->e:I

    const/4 v8, 0x5

    if-ne v5, v8, :cond_1

    goto :goto_1

    .line 8
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ":BACK"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 9
    iget v5, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-ne v5, v6, :cond_2

    iget v5, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->e:I

    if-eqz v5, :cond_5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_2

    goto :goto_1

    .line 10
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ":CVBS"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 11
    iget v5, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-ne v5, v4, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 v2, -0x1

    .line 12
    :cond_5
    :goto_1
    iput v2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->j:I

    if-eq v2, v3, :cond_7

    .line 13
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->d:Z

    if-nez v0, :cond_7

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open camera "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->j:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 15
    :try_start_0
    iget v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->j:I

    invoke-static {v0}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    const-string v0, "Camera Open fail!! "

    .line 17
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 18
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    if-eqz v0, :cond_7

    .line 19
    invoke-virtual {v0}, Landroid/hardware/Camera;->lock()V

    .line 20
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f3/e/b$c;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f3/e/b$c;-><init>(Lcom/e39/ak/e39ibus/app/f3/e/b;)V

    invoke-virtual {v0, v2}, Landroid/hardware/Camera;->setErrorCallback(Landroid/hardware/Camera$ErrorCallback;)V

    .line 21
    iget v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-ne v0, v4, :cond_6

    .line 22
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    iget v2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->j:I

    invoke-direct {p0, v0, v2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->q(Landroid/hardware/Camera;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 23
    :cond_6
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->a:Landroid/hardware/Camera$CameraInfo;

    .line 24
    iget v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->j:I

    invoke-static {v1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 25
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->a:Landroid/hardware/Camera$CameraInfo;

    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->m(Landroid/hardware/Camera$CameraInfo;)I

    move-result v1

    .line 26
    :try_start_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    iget v2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->j:I

    invoke-direct {p0, v0, v2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->p(Landroid/hardware/Camera;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 27
    :catch_1
    :goto_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    :cond_7
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method static synthetic c(Lcom/e39/ak/e39ibus/app/f3/e/b;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->g:I

    return p0
.end method

.method static synthetic d(Lcom/e39/ak/e39ibus/app/f3/e/b;I)I
    .locals 0

    .line 1
    iput p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->g:I

    return p1
.end method

.method static synthetic e(Lcom/e39/ak/e39ibus/app/f3/e/b;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->l(Z)V

    return-void
.end method

.method static synthetic f(Lcom/e39/ak/e39ibus/app/f3/e/b;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->q:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic g(Lcom/e39/ak/e39ibus/app/f3/e/b;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic h(Lcom/e39/ak/e39ibus/app/f3/e/b;)Ljava/lang/Runnable;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->v:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic i(Lcom/e39/ak/e39ibus/app/f3/e/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->j()V

    return-void
.end method

.method private j()V
    .locals 2

    const-string v0, "Camera.release Exception"

    .line 1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    if-eqz v1, :cond_2

    .line 3
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->d:Z

    if-eqz v1, :cond_1

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->h:Lcom/e39/ak/e39ibus/app/f3/e/a;

    if-eqz v1, :cond_0

    .line 5
    :try_start_0
    invoke-interface {v1}, Lcom/e39/ak/e39ibus/app/f3/e/a;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    :catch_0
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/hardware/Camera;->stopPreview()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    const-string v1, "Camera.stopGLPreview Exception"

    .line 7
    invoke-direct {p0, v1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 8
    :cond_1
    :goto_0
    :try_start_2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/hardware/Camera;->lock()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    .line 9
    :catch_2
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 10
    :goto_1
    :try_start_3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/hardware/Camera;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    .line 11
    :catch_3
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    :goto_2
    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->d:Z

    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    .line 14
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method

.method private k()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    if-nez v0, :cond_2

    .line 3
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->a()V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    if-eqz v0, :cond_2

    .line 5
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->w:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 6
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->startPreview()V

    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->d:Z

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->h:Lcom/e39/ak/e39ibus/app/f3/e/a;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v1, :cond_1

    .line 9
    :try_start_2
    iget v2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-eq v2, v0, :cond_0

    const/4 v0, 0x0

    .line 10
    :cond_0
    invoke-interface {v1, v0}, Lcom/e39/ak/e39ibus/app/f3/e/a;->a(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 11
    :catch_0
    :cond_1
    :try_start_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-void

    :catch_1
    :try_start_4
    const-string v0, "Camera.startPreview Exception"

    .line 12
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    return-void

    :catch_2
    const-string v0, "Camera.setPreviewTexture Exception"

    .line 14
    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 16
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->r:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method

.method private l(Z)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->f:Z

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    iget v3, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-ne v3, v1, :cond_0

    .line 2
    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->n(I)I

    move-result p1

    if-ltz p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->q:Landroid/os/Handler;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->v:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->n:Landroid/content/Context;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->u:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 5
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->j()V

    .line 6
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->l:Lcom/e39/ak/e39ibus/app/f3/e/c;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->e:I

    const/16 v1, 0x82

    invoke-interface {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/f3/e/c;->h(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 7
    iget v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 8
    invoke-direct {p0, v1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->n(I)I

    move-result p1

    if-ltz p1, :cond_2

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->q:Landroid/os/Handler;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->v:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->n:Landroid/content/Context;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->u:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 11
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->j()V

    .line 12
    :try_start_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->l:Lcom/e39/ak/e39ibus/app/f3/e/c;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->e:I

    const/16 v1, 0x81

    invoke-interface {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/f3/e/c;->h(II)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 13
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->i:Landroid/hardware/Camera;

    if-nez p1, :cond_2

    iget p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->k:I

    if-ne p1, v2, :cond_2

    .line 14
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->k()V

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private m(Landroid/hardware/Camera$CameraInfo;)I
    .locals 2

    .line 1
    iget v0, p1, Landroid/hardware/Camera$CameraInfo;->facing:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 2
    iget p1, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/lit8 p1, p1, 0x0

    rem-int/lit16 p1, p1, 0x168

    rsub-int p1, p1, 0x168

    rem-int/lit16 p1, p1, 0x168

    return p1

    .line 3
    :cond_0
    iget p1, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/lit8 p1, p1, 0x0

    add-int/lit16 p1, p1, 0x168

    rem-int/lit16 p1, p1, 0x168

    return p1
.end method

.method private n(I)I
    .locals 5

    .line 1
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 2
    new-instance v2, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v2}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 3
    invoke-static {v1, v2}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 4
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->o:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const-string v4, "camera"

    if-eqz v3, :cond_0

    if-nez v1, :cond_0

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ":CVBS"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    const/4 v2, 0x1

    if-ne p1, v2, :cond_3

    return v1

    .line 6
    :cond_0
    iget v2, v2, Landroid/hardware/Camera$CameraInfo;->facing:I

    const/4 v3, 0x2

    if-nez v2, :cond_2

    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ":BACK"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    if-ne p1, v3, :cond_3

    .line 8
    iget v2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->e:I

    if-eqz v2, :cond_1

    const/4 v3, 0x4

    if-ne v2, v3, :cond_3

    :cond_1
    return v1

    .line 9
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ":FRONT"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->b(Ljava/lang/String;)V

    if-ne p1, v3, :cond_3

    .line 10
    iget v2, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->e:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_3

    return v1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, -0x1

    return p1
.end method

.method private o(Ljava/lang/String;Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 1
    invoke-interface {p2, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private p(Landroid/hardware/Camera;I)V
    .locals 13

    if-eqz p1, :cond_d

    .line 1
    invoke-virtual {p1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    const-string v1, "video-frame-format"

    .line 2
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 3
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedPictureSizes()Ljava/util/List;

    move-result-object v1

    .line 4
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v2

    .line 5
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFormats()Ljava/util/List;

    move-result-object v3

    .line 6
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFrameRates()Ljava/util/List;

    move-result-object v4

    .line 7
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFpsRange()Ljava/util/List;

    move-result-object v5

    .line 8
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v1, :cond_0

    .line 9
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_0

    .line 10
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/Camera$Size;

    iget v8, v8, Landroid/hardware/Camera$Size;->width:I

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/Camera$Size;

    iget v9, v9, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v0, v8, v9}, Landroid/hardware/Camera$Parameters;->setPictureSize(II)V

    const/4 v8, 0x0

    .line 11
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_0

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    const-string v1, "picture-size-values"

    .line 12
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "picture-size-value"

    .line 13
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    :cond_1
    const/4 v1, 0x1

    if-eqz v2, :cond_4

    .line 14
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_4

    .line 15
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/Camera$Size;

    const/4 v9, 0x1

    .line 16
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_3

    .line 17
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/Camera$Size;

    iget v10, v10, Landroid/hardware/Camera$Size;->height:I

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/hardware/Camera$Size;

    iget v11, v11, Landroid/hardware/Camera$Size;->width:I

    mul-int v10, v10, v11

    iget v11, v8, Landroid/hardware/Camera$Size;->width:I

    iget v12, v8, Landroid/hardware/Camera$Size;->height:I

    mul-int v11, v11, v12

    if-le v10, v11, :cond_2

    .line 18
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/Camera$Size;

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 19
    :cond_3
    iget v2, v8, Landroid/hardware/Camera$Size;->width:I

    iget v8, v8, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v0, v2, v8}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    :cond_4
    const-string v2, "preview-size-values"

    .line 20
    invoke-virtual {v0, v2}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    const-string v2, "preview-size-value"

    .line 21
    invoke-virtual {v0, v2}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    :cond_5
    if-eqz v3, :cond_6

    .line 22
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_6

    .line 23
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/hardware/Camera$Parameters;->setPreviewFormat(I)V

    const/4 v2, 0x0

    .line 24
    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    if-ge v2, v8, :cond_6

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    if-eqz v5, :cond_7

    .line 25
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_7

    .line 26
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 27
    array-length v3, v2

    if-lez v3, :cond_8

    .line 28
    aget v3, v2, v7

    aget v1, v2, v1

    invoke-virtual {v0, v3, v1}, Landroid/hardware/Camera$Parameters;->setPreviewFpsRange(II)V

    :cond_7
    const/4 v1, 0x0

    :cond_8
    if-eqz v4, :cond_a

    .line 29
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_a

    if-eqz v1, :cond_9

    .line 30
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->setPreviewFrameRate(I)V

    .line 31
    :cond_9
    :goto_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_a

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_a
    const-string v1, "continuous-video"

    .line 32
    invoke-direct {p0, v1, v6}, Lcom/e39/ak/e39ibus/app/f3/e/b;->o(Ljava/lang/String;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 33
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    :cond_b
    const-string v1, "video-stabilization-supported"

    .line 34
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v1, "video-stabilization"

    .line 35
    invoke-virtual {v0, v1, v2}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    const/4 v1, 0x2

    .line 36
    invoke-static {p2, v1}, Landroid/media/CameraProfile;->getJpegEncodingQualityParameter(II)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/hardware/Camera$Parameters;->setJpegQuality(I)V

    const-string p2, "watermark-en"

    .line 37
    invoke-virtual {v0, p2, v2}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "recording-hint"

    .line 38
    invoke-virtual {v0, p2, v2}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    invoke-virtual {p1, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    :cond_d
    return-void
.end method

.method private q(Landroid/hardware/Camera;I)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object p2

    const/16 v0, 0x2d0

    const/16 v1, 0x1e0

    .line 2
    invoke-virtual {p2, v0, v1}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ProxyInfo.LOCAL_EXCL_LIST"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b;->p:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "soc_camera_channel"

    invoke-virtual {p2, v1, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    invoke-virtual {p1, p2}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    :cond_0
    return-void
.end method

.class public Lcom/e39/ak/e39ibus/app/gl/a;
.super Ljava/lang/Object;
.source "GLParams.java"


# static fields
.field static a:[F

.field static b:[F

.field static c:[F


# instance fields
.field private final d:I

.field private final e:I

.field private f:Ljava/nio/ShortBuffer;

.field private g:[S

.field private h:Z

.field private i:I

.field private j:I

.field private k:I

.field private l:Ljava/nio/FloatBuffer;

.field private m:Ljava/nio/FloatBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 1
    fill-array-data v1, :array_0

    sput-object v1, Lcom/e39/ak/e39ibus/app/gl/a;->a:[F

    new-array v1, v0, [F

    .line 2
    fill-array-data v1, :array_1

    sput-object v1, Lcom/e39/ak/e39ibus/app/gl/a;->b:[F

    new-array v0, v0, [F

    .line 3
    fill-array-data v0, :array_2

    sput-object v0, Lcom/e39/ak/e39ibus/app/gl/a;->c:[F

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->e:I

    const/4 v0, 0x6

    new-array v0, v0, [S

    .line 3
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->g:[S

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->h:Z

    .line 5
    iput p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->k:I

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/gl/a;->a:[F

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 7
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 8
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->m:Ljava/nio/FloatBuffer;

    .line 9
    sget-object v1, Lcom/e39/ak/e39ibus/app/gl/a;->a:[F

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->m:Ljava/nio/FloatBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->g:[S

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x2

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 12
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 13
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->f:Ljava/nio/ShortBuffer;

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->g:[S

    invoke-virtual {p1, v1}, Ljava/nio/ShortBuffer;->put([S)Ljava/nio/ShortBuffer;

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->f:Ljava/nio/ShortBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    .line 16
    sget-object p1, Lcom/e39/ak/e39ibus/app/gl/a;->c:[F

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 17
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 18
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->l:Ljava/nio/FloatBuffer;

    .line 19
    sget-object v1, Lcom/e39/ak/e39ibus/app/gl/a;->c:[F

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->l:Ljava/nio/FloatBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const p1, 0x8b31

    const-string v0, "attribute vec4 vPosition;attribute vec2 inputTextureCoordinate;varying vec2 textureCoordinate;void main(){gl_Position = vPosition;textureCoordinate = inputTextureCoordinate;}"

    .line 21
    invoke-direct {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/gl/a;->b(ILjava/lang/String;)I

    move-result p1

    const v0, 0x8b30

    const-string v1, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;varying vec2 textureCoordinate;\nuniform samplerExternalOES s_texture;\nvoid main() {  gl_FragColor = texture2D( s_texture, textureCoordinate );\n}"

    .line 22
    invoke-direct {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/gl/a;->b(ILjava/lang/String;)I

    move-result v0

    .line 23
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    iput v1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->d:I

    .line 24
    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 25
    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 26
    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    return-void

    :array_0
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x0s
        0x2s
        0x3s
    .end array-data
.end method

.method private b(ILjava/lang/String;)I
    .locals 0

    .line 1
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p1

    .line 2
    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 3
    invoke-static {p1}, Landroid/opengl/GLES20;->glCompileShader(I)V

    return p1
.end method


# virtual methods
.method public a()V
    .locals 7

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->d:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const v0, 0x84c0

    .line 2
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 3
    iget v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->k:I

    const v1, 0x8d65

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 4
    iget v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->d:I

    const-string v1, "vPosition"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->i:I

    .line 5
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 6
    iget v1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->i:I

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/gl/a;->m:Ljava/nio/FloatBuffer;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    const/16 v5, 0x8

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 7
    iget v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->d:I

    const-string v1, "inputTextureCoordinate"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->j:I

    .line 8
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 9
    iget v1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->j:I

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/gl/a;->l:Ljava/nio/FloatBuffer;

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->g:[S

    array-length v0, v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->f:Ljava/nio/ShortBuffer;

    const/4 v2, 0x4

    const/16 v3, 0x1403

    invoke-static {v2, v0, v3, v1}, Landroid/opengl/GLES20;->glDrawElements(IIILjava/nio/Buffer;)V

    .line 11
    iget v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->i:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 12
    iget v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->j:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    return-void
.end method

.method public c(Z)V
    .locals 1

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->h:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/gl/a;->m:Ljava/nio/FloatBuffer;

    if-eqz p1, :cond_0

    sget-object p1, Lcom/e39/ak/e39ibus/app/gl/a;->b:[F

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/gl/a;->a:[F

    :goto_0
    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/gl/a;->m:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

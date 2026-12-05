.class public abstract Lcom/github/anastr/speedviewlib/e/d/a;
.super Ljava/lang/Object;
.source "Note.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/anastr/speedviewlib/e/d/a$c;,
        Lcom/github/anastr/speedviewlib/e/d/a$a;,
        Lcom/github/anastr/speedviewlib/e/d/a$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<N:",
        "Lcom/github/anastr/speedviewlib/e/d/a<",
        "+TN;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final a:Lcom/github/anastr/speedviewlib/e/d/a$b;


# instance fields
.field private final b:Landroid/graphics/Paint;

.field private c:F

.field private d:F

.field private e:Landroid/graphics/Bitmap;

.field private f:Lcom/github/anastr/speedviewlib/e/d/a$c;

.field private g:Lcom/github/anastr/speedviewlib/e/d/a$a;

.field private h:I

.field private i:I

.field private j:I

.field private k:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/github/anastr/speedviewlib/e/d/a$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/github/anastr/speedviewlib/e/d/a$b;-><init>(Le/t/d/g;)V

    sput-object v0, Lcom/github/anastr/speedviewlib/e/d/a;->a:Lcom/github/anastr/speedviewlib/e/d/a$b;

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Canvas;FF)V
    .locals 5

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->g:Lcom/github/anastr/speedviewlib/e/d/a$a;

    sget-object v1, Lcom/github/anastr/speedviewlib/e/d/b;->b:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->e:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/github/anastr/speedviewlib/e/d/a;->h:I

    int-to-float v1, v1

    div-float/2addr v1, v2

    sub-float v1, p2, v1

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/e/d/a;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, p3, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 3
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->j:I

    int-to-float v0, v0

    div-float/2addr v0, v2

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->k:F

    add-float/2addr p3, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->d:F

    add-float/2addr p3, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/e/d/a;->b(Landroid/graphics/Canvas;FF)V

    goto :goto_0

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->e:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/github/anastr/speedviewlib/e/d/a;->i:I

    int-to-float v1, v1

    div-float/2addr v1, v2

    sub-float v1, p3, v1

    iget-object v3, p0, Lcom/github/anastr/speedviewlib/e/d/a;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 5
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->k:F

    add-float/2addr p2, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->c:F

    add-float/2addr p2, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->i:I

    int-to-float v0, v0

    div-float/2addr v0, v2

    sub-float/2addr p3, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->d:F

    add-float/2addr p3, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/e/d/a;->b(Landroid/graphics/Canvas;FF)V

    goto :goto_0

    .line 6
    :cond_2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->e:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/github/anastr/speedviewlib/e/d/a;->h:I

    int-to-float v1, v1

    div-float/2addr v1, v2

    sub-float v1, p2, v1

    iget v3, p0, Lcom/github/anastr/speedviewlib/e/d/a;->i:I

    int-to-float v3, v3

    sub-float v3, p3, v3

    iget-object v4, p0, Lcom/github/anastr/speedviewlib/e/d/a;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 7
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->j:I

    int-to-float v0, v0

    div-float/2addr v0, v2

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->i:I

    int-to-float v0, v0

    sub-float/2addr p3, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->d:F

    add-float/2addr p3, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/e/d/a;->b(Landroid/graphics/Canvas;FF)V

    goto :goto_0

    .line 8
    :cond_3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->e:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/github/anastr/speedviewlib/e/d/a;->h:I

    int-to-float v1, v1

    sub-float v1, p2, v1

    iget v3, p0, Lcom/github/anastr/speedviewlib/e/d/a;->i:I

    int-to-float v3, v3

    div-float/2addr v3, v2

    sub-float v3, p3, v3

    iget-object v4, p0, Lcom/github/anastr/speedviewlib/e/d/a;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 9
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->h:I

    int-to-float v0, v0

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->c:F

    add-float/2addr p2, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->i:I

    int-to-float v0, v0

    div-float/2addr v0, v2

    sub-float/2addr p3, v0

    iget v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->d:F

    add-float/2addr p3, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/github/anastr/speedviewlib/e/d/a;->b(Landroid/graphics/Canvas;FF)V

    :goto_0
    return-void
.end method

.method protected abstract b(Landroid/graphics/Canvas;FF)V
.end method

.method public final c()Lcom/github/anastr/speedviewlib/e/d/a$c;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/d/a;->f:Lcom/github/anastr/speedviewlib/e/d/a$c;

    return-object v0
.end method

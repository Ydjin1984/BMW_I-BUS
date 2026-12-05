.class public final Lcom/jetradarmobile/snowfall/d;
.super Ljava/lang/Object;
.source "Snowflake.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jetradarmobile/snowfall/d$a;
    }
.end annotation


# static fields
.field static final synthetic a:[Le/w/f;


# instance fields
.field private b:I

.field private c:I

.field private d:Landroid/graphics/Bitmap;

.field private e:D

.field private f:D

.field private g:D

.field private h:D

.field private final i:Le/d;

.field private final j:Le/d;

.field private k:Z

.field private l:Z

.field private final m:Lcom/jetradarmobile/snowfall/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-class v0, Lcom/jetradarmobile/snowfall/d;

    const/4 v1, 0x2

    new-array v1, v1, [Le/w/f;

    new-instance v2, Le/t/d/p;

    invoke-static {v0}, Le/t/d/t;->a(Ljava/lang/Class;)Le/w/b;

    move-result-object v3

    const-string v4, "paint"

    const-string v5, "getPaint()Landroid/graphics/Paint;"

    invoke-direct {v2, v3, v4, v5}, Le/t/d/p;-><init>(Le/w/c;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Le/t/d/t;->d(Le/t/d/o;)Le/w/e;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Le/t/d/p;

    invoke-static {v0}, Le/t/d/t;->a(Ljava/lang/Class;)Le/w/b;

    move-result-object v0

    const-string v3, "randomizer"

    const-string v4, "getRandomizer()Lcom/jetradarmobile/snowfall/Randomizer;"

    invoke-direct {v2, v0, v3, v4}, Le/t/d/p;-><init>(Le/w/c;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Le/t/d/t;->d(Le/t/d/o;)Le/w/e;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    sput-object v1, Lcom/jetradarmobile/snowfall/d;->a:[Le/w/f;

    return-void
.end method

.method public constructor <init>(Lcom/jetradarmobile/snowfall/d$a;)V
    .locals 1

    const-string v0, "params"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    const/16 p1, 0xff

    .line 2
    iput p1, p0, Lcom/jetradarmobile/snowfall/d;->c:I

    .line 3
    sget-object p1, Lcom/jetradarmobile/snowfall/d$b;->c:Lcom/jetradarmobile/snowfall/d$b;

    invoke-static {p1}, Le/e;->a(Le/t/c/a;)Le/d;

    move-result-object p1

    iput-object p1, p0, Lcom/jetradarmobile/snowfall/d;->i:Le/d;

    .line 4
    sget-object p1, Lcom/jetradarmobile/snowfall/d$c;->c:Lcom/jetradarmobile/snowfall/d$c;

    invoke-static {p1}, Le/e;->a(Le/t/c/a;)Le/d;

    move-result-object p1

    iput-object p1, p0, Lcom/jetradarmobile/snowfall/d;->j:Le/d;

    const/4 p1, 0x1

    .line 5
    iput-boolean p1, p0, Lcom/jetradarmobile/snowfall/d;->k:Z

    const/4 v0, 0x0

    .line 6
    invoke-static {p0, v0, p1, v0}, Lcom/jetradarmobile/snowfall/d;->f(Lcom/jetradarmobile/snowfall/d;Ljava/lang/Double;ILjava/lang/Object;)V

    return-void
.end method

.method private final b()Landroid/graphics/Paint;
    .locals 3

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->i:Le/d;

    sget-object v1, Lcom/jetradarmobile/snowfall/d;->a:[Le/w/f;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Le/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Paint;

    return-object v0
.end method

.method private final c()Lcom/jetradarmobile/snowfall/c;
    .locals 3

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->j:Le/d;

    sget-object v1, Lcom/jetradarmobile/snowfall/d;->a:[Le/w/f;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0}, Le/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jetradarmobile/snowfall/c;

    return-object v0
.end method

.method public static bridge synthetic f(Lcom/jetradarmobile/snowfall/d;Ljava/lang/Double;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 1
    :cond_0
    invoke-virtual {p0, p1}, Lcom/jetradarmobile/snowfall/d;->e(Ljava/lang/Double;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Canvas;)V
    .locals 4

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->d:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 2
    iget-wide v1, p0, Lcom/jetradarmobile/snowfall/d;->g:D

    double-to-float v1, v1

    iget-wide v2, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    double-to-float v2, v2

    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->b()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->g:D

    double-to-float v0, v0

    iget-wide v1, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    double-to-float v1, v1

    iget v2, p0, Lcom/jetradarmobile/snowfall/d;->b:I

    int-to-float v2, v2

    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->b()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method public final d()Z
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/jetradarmobile/snowfall/d;->k:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-wide v2, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    int-to-double v4, v1

    cmpl-double v0, v2, v4

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->g()I

    move-result v0

    int-to-double v4, v0

    cmpg-double v0, v2, v4

    if-gez v0, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public final e(Ljava/lang/Double;)V
    .locals 11

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/jetradarmobile/snowfall/d;->k:Z

    .line 2
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->c()Lcom/jetradarmobile/snowfall/c;

    move-result-object v1

    iget-object v2, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v2}, Lcom/jetradarmobile/snowfall/d$a;->j()I

    move-result v2

    iget-object v3, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v3}, Lcom/jetradarmobile/snowfall/d$a;->i()I

    move-result v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/jetradarmobile/snowfall/c;->d(IIZ)I

    move-result v0

    iput v0, p0, Lcom/jetradarmobile/snowfall/d;->b:I

    .line 3
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->f()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->f()Landroid/graphics/Bitmap;

    move-result-object v0

    iget v1, p0, Lcom/jetradarmobile/snowfall/d;->b:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/jetradarmobile/snowfall/d;->d:Landroid/graphics/Bitmap;

    .line 5
    :cond_0
    iget v0, p0, Lcom/jetradarmobile/snowfall/d;->b:I

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v1}, Lcom/jetradarmobile/snowfall/d$a;->j()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v1}, Lcom/jetradarmobile/snowfall/d$a;->i()I

    move-result v1

    iget-object v2, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v2}, Lcom/jetradarmobile/snowfall/d$a;->j()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 6
    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v1}, Lcom/jetradarmobile/snowfall/d$a;->k()I

    move-result v1

    iget-object v2, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v2}, Lcom/jetradarmobile/snowfall/d$a;->l()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float v0, v0, v1

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v1}, Lcom/jetradarmobile/snowfall/d$a;->l()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 7
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->c()Lcom/jetradarmobile/snowfall/c;

    move-result-object v1

    iget-object v2, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v2}, Lcom/jetradarmobile/snowfall/d$a;->d()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/jetradarmobile/snowfall/c;->b(I)D

    move-result-wide v1

    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->c()Lcom/jetradarmobile/snowfall/c;

    move-result-object v3

    invoke-virtual {v3}, Lcom/jetradarmobile/snowfall/c;->g()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    float-to-double v3, v0

    .line 8
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v3

    iput-wide v5, p0, Lcom/jetradarmobile/snowfall/d;->e:D

    .line 9
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v0

    iput-wide v3, p0, Lcom/jetradarmobile/snowfall/d;->f:D

    .line 10
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->c()Lcom/jetradarmobile/snowfall/c;

    move-result-object v5

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->b()I

    move-result v6

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->a()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lcom/jetradarmobile/snowfall/c;->f(Lcom/jetradarmobile/snowfall/c;IIZILjava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/jetradarmobile/snowfall/d;->c:I

    .line 11
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->b()Landroid/graphics/Paint;

    move-result-object v0

    iget v1, p0, Lcom/jetradarmobile/snowfall/d;->c:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 12
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->c()Lcom/jetradarmobile/snowfall/c;

    move-result-object v0

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v1}, Lcom/jetradarmobile/snowfall/d$a;->h()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jetradarmobile/snowfall/c;->b(I)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->g:D

    if-eqz p1, :cond_1

    .line 13
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    goto :goto_0

    .line 14
    :cond_1
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->c()Lcom/jetradarmobile/snowfall/c;

    move-result-object p1

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/jetradarmobile/snowfall/c;->b(I)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    .line 15
    iget-object p1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {p1}, Lcom/jetradarmobile/snowfall/d$a;->c()Z

    move-result p1

    if-nez p1, :cond_2

    .line 16
    iget-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    iget-object p1, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {p1}, Lcom/jetradarmobile/snowfall/d$a;->g()I

    move-result p1

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    iget p1, p0, Lcom/jetradarmobile/snowfall/d;->b:I

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    :cond_2
    :goto_0
    return-void
.end method

.method public final g()V
    .locals 6

    .line 1
    iget-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->g:D

    iget-wide v2, p0, Lcom/jetradarmobile/snowfall/d;->e:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->g:D

    .line 2
    iget-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    iget-wide v2, p0, Lcom/jetradarmobile/snowfall/d;->f:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    .line 3
    iget-object v2, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v2}, Lcom/jetradarmobile/snowfall/d$a;->g()I

    move-result v2

    int-to-double v2, v2

    cmpl-double v4, v0, v2

    if-lez v4, :cond_2

    .line 4
    iget-boolean v0, p0, Lcom/jetradarmobile/snowfall/d;->k:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 5
    iget-boolean v0, p0, Lcom/jetradarmobile/snowfall/d;->l:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lcom/jetradarmobile/snowfall/d;->l:Z

    const/4 v0, 0x0

    .line 7
    invoke-static {p0, v0, v1, v0}, Lcom/jetradarmobile/snowfall/d;->f(Lcom/jetradarmobile/snowfall/d;Ljava/lang/Double;ILjava/lang/Object;)V

    goto :goto_0

    .line 8
    :cond_0
    iget v0, p0, Lcom/jetradarmobile/snowfall/d;->b:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    neg-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jetradarmobile/snowfall/d;->e(Ljava/lang/Double;)V

    goto :goto_0

    .line 9
    :cond_1
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->g()I

    move-result v0

    int-to-double v2, v0

    iget v0, p0, Lcom/jetradarmobile/snowfall/d;->b:I

    int-to-double v4, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v4

    iput-wide v2, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    .line 10
    iput-boolean v1, p0, Lcom/jetradarmobile/snowfall/d;->l:Z

    .line 11
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v0}, Lcom/jetradarmobile/snowfall/d$a;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 12
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/d;->b()Landroid/graphics/Paint;

    move-result-object v0

    iget v1, p0, Lcom/jetradarmobile/snowfall/d;->c:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v2}, Lcom/jetradarmobile/snowfall/d$a;->g()I

    move-result v2

    int-to-double v2, v2

    iget-wide v4, p0, Lcom/jetradarmobile/snowfall/d;->h:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v4

    double-to-float v2, v2

    iget-object v3, p0, Lcom/jetradarmobile/snowfall/d;->m:Lcom/jetradarmobile/snowfall/d$a;

    invoke-virtual {v3}, Lcom/jetradarmobile/snowfall/d$a;->g()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_3
    return-void
.end method

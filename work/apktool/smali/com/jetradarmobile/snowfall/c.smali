.class public final Lcom/jetradarmobile/snowfall/c;
.super Ljava/lang/Object;
.source "Randomizer.kt"


# static fields
.field static final synthetic a:[Le/w/f;


# instance fields
.field private final b:Le/d;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Le/w/f;

    new-instance v1, Le/t/d/p;

    const-class v2, Lcom/jetradarmobile/snowfall/c;

    invoke-static {v2}, Le/t/d/t;->a(Ljava/lang/Class;)Le/w/b;

    move-result-object v2

    const-string v3, "random"

    const-string v4, "getRandom()Ljava/util/Random;"

    invoke-direct {v1, v2, v3, v4}, Le/t/d/p;-><init>(Le/w/c;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Le/t/d/t;->d(Le/t/d/o;)Le/w/e;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/jetradarmobile/snowfall/c;->a:[Le/w/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget-object v0, Lcom/jetradarmobile/snowfall/c$a;->c:Lcom/jetradarmobile/snowfall/c$a;

    invoke-static {v0}, Le/e;->a(Le/t/c/a;)Le/d;

    move-result-object v0

    iput-object v0, p0, Lcom/jetradarmobile/snowfall/c;->b:Le/d;

    return-void
.end method

.method private final a()Ljava/util/Random;
    .locals 3

    iget-object v0, p0, Lcom/jetradarmobile/snowfall/c;->b:Le/d;

    sget-object v1, Lcom/jetradarmobile/snowfall/c;->a:[Le/w/f;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Le/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Random;

    return-object v0
.end method

.method public static bridge synthetic f(Lcom/jetradarmobile/snowfall/c;IIZILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 1
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/jetradarmobile/snowfall/c;->d(IIZ)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final b(I)D
    .locals 4

    .line 1
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/c;->a()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    add-int/lit8 p1, p1, 0x1

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    return-wide v0
.end method

.method public final c()D
    .locals 5

    .line 1
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/c;->a()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextGaussian()D

    move-result-wide v0

    const/4 v2, 0x3

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    const/4 v2, -0x1

    int-to-double v2, v2

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    const/4 v2, 0x1

    int-to-double v2, v2

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/jetradarmobile/snowfall/c;->c()D

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public final d(IIZ)I
    .locals 0

    sub-int/2addr p2, p1

    .line 1
    invoke-virtual {p0, p2, p3}, Lcom/jetradarmobile/snowfall/c;->e(IZ)I

    move-result p2

    add-int/2addr p2, p1

    return p2
.end method

.method public final e(IZ)I
    .locals 2

    if-eqz p2, :cond_0

    .line 1
    invoke-virtual {p0}, Lcom/jetradarmobile/snowfall/c;->c()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    add-int/lit8 p1, p1, 0x1

    int-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, p1

    double-to-int p1, v0

    return p1

    .line 2
    :cond_0
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/c;->a()Ljava/util/Random;

    move-result-object p2

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    return p1
.end method

.method public final g()I
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/jetradarmobile/snowfall/c;->a()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextBoolean()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

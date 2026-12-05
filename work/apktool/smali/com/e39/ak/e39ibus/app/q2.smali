.class public Lcom/e39/ak/e39ibus/app/q2;
.super Ljava/lang/Object;
.source "PowerScreen.java"


# static fields
.field public static a:I = 0x0

.field public static b:D = 0.0

.field public static c:D = 0.0

.field public static d:D = 0.0

.field public static e:D = 0.0

.field public static f:D = 0.0

.field public static g:D = 0.0

.field public static h:D = 0.0

.field public static i:D = 0.0

.field public static j:D = 0.29

.field public static k:D = 2.17

.field public static l:D = 1.2

.field public static m:D = 0.0

.field public static n:D = 0.015

.field public static o:D = 9.81

.field public static p:Z = true

.field public static q:Z = false

.field public static r:I

.field static s:I

.field static t:J

.field static u:I

.field static v:D


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/e39/ak/e39ibus/app/q2;->t:J

    const/16 v0, 0x69a

    .line 2
    sput v0, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const-wide/16 v0, 0x0

    .line 3
    sput-wide v0, Lcom/e39/ak/e39ibus/app/q2;->v:D

    return-void
.end method

.method static a(D)Ljava/lang/Double;
    .locals 6

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/e39/ak/e39ibus/app/q2;->t:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const-wide/16 v0, 0x3e8

    .line 2
    :cond_0
    sget-wide v2, Lcom/e39/ak/e39ibus/app/q2;->f:D

    sub-double v2, p0, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double v2, v2, v4

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 3
    sput-wide p0, Lcom/e39/ak/e39ibus/app/q2;->f:D

    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/e39/ak/e39ibus/app/q2;->t:J

    return-object v0
.end method

.method public static b(DD)I
    .locals 11

    .line 1
    sget-wide v0, Lcom/e39/ak/e39ibus/app/q2;->j:D

    sget-wide v2, Lcom/e39/ak/e39ibus/app/q2;->k:D

    mul-double v0, v0, v2

    sget-wide v2, Lcom/e39/ak/e39ibus/app/q2;->l:D

    mul-double v0, v0, v2

    mul-double v0, v0, p0

    mul-double v0, v0, p0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    sput-wide v0, Lcom/e39/ak/e39ibus/app/q2;->b:D

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/q2;->q:Z

    const-wide v1, 0x408f400000000000L    # 1000.0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_0

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->v:D

    cmpl-double v0, v5, v3

    if-eqz v0, :cond_0

    sub-double v5, p2, v5

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lcom/e39/ak/e39ibus/app/q2;->t:J

    sub-long/2addr v7, v9

    long-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, p0

    div-double/2addr v7, v1

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->asin(D)D

    move-result-wide v5

    sput-wide v5, Lcom/e39/ak/e39ibus/app/q2;->m:D

    goto :goto_0

    .line 4
    :cond_0
    sput-wide v3, Lcom/e39/ak/e39ibus/app/q2;->m:D

    .line 5
    :goto_0
    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->n:D

    sget v0, Lcom/e39/ak/e39ibus/app/q2;->u:I

    int-to-double v7, v0

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    sget-wide v7, Lcom/e39/ak/e39ibus/app/q2;->o:D

    mul-double v5, v5, v7

    sget-wide v7, Lcom/e39/ak/e39ibus/app/q2;->m:D

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double v5, v5, v7

    sput-wide v5, Lcom/e39/ak/e39ibus/app/q2;->c:D

    .line 6
    sget v0, Lcom/e39/ak/e39ibus/app/q2;->u:I

    int-to-double v5, v0

    sget-wide v7, Lcom/e39/ak/e39ibus/app/q2;->o:D

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    sget-wide v7, Lcom/e39/ak/e39ibus/app/q2;->m:D

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    mul-double v5, v5, v7

    sput-wide v5, Lcom/e39/ak/e39ibus/app/q2;->d:D

    .line 7
    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/q2;->a(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    sput-wide v5, Lcom/e39/ak/e39ibus/app/q2;->g:D

    .line 8
    sget v0, Lcom/e39/ak/e39ibus/app/q2;->u:I

    int-to-double v7, v0

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v5

    sput-wide v7, Lcom/e39/ak/e39ibus/app/q2;->e:D

    .line 9
    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->b:D

    sget-wide v9, Lcom/e39/ak/e39ibus/app/q2;->c:D

    add-double/2addr v5, v9

    sget-wide v9, Lcom/e39/ak/e39ibus/app/q2;->d:D

    add-double/2addr v5, v9

    add-double/2addr v5, v7

    sput-wide v5, Lcom/e39/ak/e39ibus/app/q2;->h:D

    mul-double v5, v5, p0

    .line 10
    sput-wide v5, Lcom/e39/ak/e39ibus/app/q2;->i:D

    div-double p0, v5, v1

    .line 11
    sget v0, Lcom/e39/ak/e39ibus/app/q2;->r:I

    add-int/lit16 v7, v0, 0xc8

    int-to-double v7, v7

    cmpg-double v9, p0, v7

    if-gez v9, :cond_4

    .line 12
    sget-boolean p0, Lcom/e39/ak/e39ibus/app/q2;->p:Z

    if-eqz p0, :cond_1

    const-wide p0, 0x3ff5c28f5c28f5c3L    # 1.36

    mul-double v5, v5, p0

    div-double/2addr v5, v1

    int-to-double p0, v0

    cmpl-double v1, v5, p0

    if-lez v1, :cond_2

    goto :goto_1

    :cond_1
    div-double/2addr v5, v1

    int-to-double p0, v0

    cmpl-double v1, v5, p0

    if-lez v1, :cond_2

    :goto_1
    int-to-double v5, v0

    :cond_2
    cmpg-double p0, v5, v3

    if-gez p0, :cond_3

    goto :goto_2

    :cond_3
    move-wide v3, v5

    .line 13
    :goto_2
    sput-wide p2, Lcom/e39/ak/e39ibus/app/q2;->v:D

    double-to-int p0, v3

    .line 14
    sput p0, Lcom/e39/ak/e39ibus/app/q2;->s:I

    return p0

    .line 15
    :cond_4
    sget p0, Lcom/e39/ak/e39ibus/app/q2;->s:I

    return p0
.end method

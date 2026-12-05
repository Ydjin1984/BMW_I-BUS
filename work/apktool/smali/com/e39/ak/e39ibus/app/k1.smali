.class public Lcom/e39/ak/e39ibus/app/k1;
.super Ljava/lang/Object;
.source "EngineWarmUp.java"


# static fields
.field static a:I = 0x258

.field static b:F = 1.0f

.field static c:F = 1.0f

.field static d:F = 1.1f

.field static e:F = 1.05f

.field static f:F = 1.0f

.field static g:F = 1.09f


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(I)Z
    .locals 6

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-string v1, "\u00b0F"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    int-to-double v2, p0

    const-wide/high16 v4, 0x40b2000000000000L    # 4608.0

    cmpl-double p0, v2, v4

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_0
    const/16 v0, 0x50

    if-lt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method static b()V
    .locals 3

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->e2:I

    const/16 v1, -0x1e

    const/16 v2, -0x32

    if-le v0, v2, :cond_0

    if-gt v0, v1, :cond_0

    const/16 v0, 0x258

    .line 2
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto/16 :goto_0

    :cond_0
    const/16 v2, -0x14

    if-le v0, v1, :cond_1

    if-gt v0, v2, :cond_1

    const/16 v0, 0x190

    .line 3
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto/16 :goto_0

    :cond_1
    if-le v0, v2, :cond_2

    if-gtz v0, :cond_2

    const/16 v0, 0x12c

    .line 4
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto/16 :goto_0

    :cond_2
    const/4 v1, 0x5

    if-lez v0, :cond_3

    if-gt v0, v1, :cond_3

    const/16 v0, 0x127

    .line 5
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto/16 :goto_0

    :cond_3
    const/16 v2, 0xa

    if-le v0, v1, :cond_4

    if-gt v0, v2, :cond_4

    const/16 v0, 0x122

    .line 6
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_4
    const/16 v1, 0xf

    if-le v0, v2, :cond_5

    if-gt v0, v1, :cond_5

    const/16 v0, 0x118

    .line 7
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_5
    const/16 v2, 0x14

    if-le v0, v1, :cond_6

    if-gt v0, v2, :cond_6

    const/16 v0, 0xcd

    .line 8
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_6
    const/16 v1, 0x19

    if-le v0, v2, :cond_7

    if-gt v0, v1, :cond_7

    const/16 v0, 0xbe

    .line 9
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_7
    const/16 v2, 0x1e

    if-le v0, v1, :cond_8

    if-gt v0, v2, :cond_8

    const/16 v0, 0xaa

    .line 10
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_8
    const/16 v1, 0x23

    if-le v0, v2, :cond_9

    if-gt v0, v1, :cond_9

    const/16 v0, 0xa5

    .line 11
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_9
    const/16 v2, 0x28

    if-le v0, v1, :cond_a

    if-gt v0, v2, :cond_a

    const/16 v0, 0xa0

    .line 12
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_a
    const/16 v1, 0x2d

    if-le v0, v2, :cond_b

    if-gt v0, v1, :cond_b

    const/16 v0, 0x96

    .line 13
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    goto :goto_0

    :cond_b
    if-le v0, v1, :cond_c

    const/16 v0, 0x78

    .line 14
    sput v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    :cond_c
    :goto_0
    return-void
.end method

.method public static c()I
    .locals 2

    .line 1
    :try_start_0
    invoke-static {}, Lcom/e39/ak/e39ibus/app/k1;->b()V

    .line 2
    sget v0, Lcom/e39/ak/e39ibus/app/k1;->a:I

    int-to-float v0, v0

    sget v1, Lcom/e39/ak/e39ibus/app/k1;->b:F

    mul-float v0, v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/k1;->c:F

    mul-float v0, v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/k1;->d:F

    mul-float v0, v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/k1;->e:F

    mul-float v0, v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/k1;->f:F

    mul-float v0, v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/k1;->g:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    mul-float v0, v0, v1

    float-to-int v0, v0

    goto :goto_0

    :catch_0
    const/16 v0, 0x1f4

    :goto_0
    return v0
.end method

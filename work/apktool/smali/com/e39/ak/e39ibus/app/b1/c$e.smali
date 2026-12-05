.class public Lcom/e39/ak/e39ibus/app/b1/c$e;
.super Ljava/lang/Object;
.source "CodingDataLCM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/b1/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# static fields
.field public static a:I

.field public static b:I

.field public static c:I

.field public static d:I

.field public static e:I

.field public static f:I

.field public static g:I

.field public static h:I

.field public static i:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method static a()I
    .locals 1

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    return v0
.end method

.method public static b()I
    .locals 2

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->b:I

    sget v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    add-int/2addr v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    add-int/2addr v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->f:I

    add-int/2addr v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    add-int/2addr v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->c:I

    add-int/2addr v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->d:I

    add-int/2addr v0, v1

    sget v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->g:I

    add-int/2addr v0, v1

    return v0
.end method

.method public static c(I)Z
    .locals 3

    add-int/lit8 v0, p0, -0x80

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    const/16 v0, 0xff

    if-gt p0, v0, :cond_0

    const/16 v0, 0x80

    .line 1
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->g:I

    goto :goto_0

    .line 2
    :cond_0
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->g:I

    .line 3
    :goto_0
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->g:I

    sub-int/2addr p0, v0

    add-int/lit8 v0, p0, -0x40

    if-ltz v0, :cond_1

    const/16 v0, 0x40

    .line 4
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    goto :goto_1

    .line 5
    :cond_1
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    .line 6
    :goto_1
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    sub-int/2addr p0, v0

    add-int/lit8 v0, p0, -0x20

    if-ltz v0, :cond_2

    const/16 v0, 0x20

    .line 7
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->d:I

    goto :goto_2

    .line 8
    :cond_2
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->d:I

    .line 9
    :goto_2
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->d:I

    sub-int/2addr p0, v0

    add-int/lit8 v0, p0, -0x10

    if-ltz v0, :cond_3

    const/16 v0, 0x10

    .line 10
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    goto :goto_3

    .line 11
    :cond_3
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    .line 12
    :goto_3
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    sub-int/2addr p0, v0

    add-int/lit8 v0, p0, -0x8

    if-ltz v0, :cond_4

    const/16 v0, 0x8

    .line 13
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->c:I

    goto :goto_4

    .line 14
    :cond_4
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->c:I

    .line 15
    :goto_4
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->c:I

    sub-int/2addr p0, v0

    add-int/lit8 v0, p0, -0x4

    if-ltz v0, :cond_5

    const/4 v0, 0x4

    .line 16
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    goto :goto_5

    .line 17
    :cond_5
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    .line 18
    :goto_5
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    sub-int/2addr p0, v0

    add-int/lit8 v0, p0, -0x2

    if-ltz v0, :cond_6

    const/4 v0, 0x2

    .line 19
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->b:I

    goto :goto_6

    .line 20
    :cond_6
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->b:I

    .line 21
    :goto_6
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->b:I

    sub-int/2addr p0, v0

    add-int/lit8 v0, p0, -0x1

    const/4 v2, 0x1

    if-ltz v0, :cond_7

    .line 22
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->f:I

    goto :goto_7

    .line 23
    :cond_7
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->f:I

    .line 24
    :goto_7
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->f:I

    sub-int/2addr p0, v0

    if-nez p0, :cond_8

    const/4 v1, 0x1

    :cond_8
    return v1
.end method

.method public static d(I)V
    .locals 0

    .line 1
    sput p0, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    return-void
.end method

.class public Lcom/e39/ak/e39ibus/app/d3/a/a;
.super Ljava/lang/Object;
.source "CH34xIds.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/d3/a/a$a;
    }
.end annotation


# static fields
.field private static final a:[Lcom/e39/ak/e39ibus/app/d3/a/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/d3/a/a$a;

    .line 1
    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/a/a$a;

    const/16 v2, 0x4348

    const/16 v3, 0x5523

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/d3/a/a$a;-><init>(II)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/a/a$a;

    const/16 v2, 0x1a86

    const/16 v4, 0x7523

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/d3/a/a$a;-><init>(II)V

    const/4 v4, 0x1

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/a/a$a;

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/d3/a/a$a;-><init>(II)V

    const/4 v3, 0x2

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/d3/a/a$a;

    const/16 v3, 0x445

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/d3/a/a$a;-><init>(II)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/d3/a/a;->a:[Lcom/e39/ak/e39ibus/app/d3/a/a$a;

    return-void
.end method

.method public static a(II)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    sget-object v2, Lcom/e39/ak/e39ibus/app/d3/a/a;->a:[Lcom/e39/ak/e39ibus/app/d3/a/a$a;

    array-length v3, v2

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-gt v1, v3, :cond_1

    .line 2
    aget-object v3, v2, v1

    iget v3, v3, Lcom/e39/ak/e39ibus/app/d3/a/a$a;->a:I

    if-ne v3, p0, :cond_0

    aget-object v2, v2, v1

    iget v2, v2, Lcom/e39/ak/e39ibus/app/d3/a/a$a;->b:I

    if-ne v2, p1, :cond_0

    return v4

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

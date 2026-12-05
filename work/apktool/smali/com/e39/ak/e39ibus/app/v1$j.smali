.class Lcom/e39/ak/e39ibus/app/v1$j;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->m2(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Z

.field final synthetic c:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;Z)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$j;->c:Lcom/e39/ak/e39ibus/app/v1;

    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/v1$j;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const/4 v0, 0x0

    .line 1
    sput v0, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    .line 2
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/v1$j;->b:Z

    if-nez v1, :cond_0

    const/16 v1, 0x20

    goto :goto_0

    :cond_0
    const/16 v1, 0x10

    :goto_0
    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x50

    if-ge v2, v3, :cond_5

    .line 3
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v1$j;->c:Lcom/e39/ak/e39ibus/app/v1;

    iput v2, v3, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    .line 4
    sput v0, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    .line 5
    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->B(II)V

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x0

    .line 7
    :cond_1
    :goto_2
    sget v6, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    if-nez v6, :cond_2

    const/4 v7, 0x3

    if-ge v5, v7, :cond_2

    const-wide/16 v6, 0x64

    add-long/2addr v6, v3

    .line 8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    cmp-long v10, v6, v8

    if-gez v10, :cond_1

    .line 9
    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->B(II)V

    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_2
    if-nez v6, :cond_3

    .line 11
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1$j;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    const-wide v2, 0x2d5edc6a38230125L    # 3.7874878176161625E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const v3, 0xffff

    if-ne v6, v3, :cond_4

    .line 12
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1$j;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    const-wide v2, 0x2d5edc2d38230125L    # 3.787373584713108E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 13
    :cond_5
    :goto_3
    sput v0, Lcom/e39/ak/e39ibus/app/t1/d;->g0:I

    return-void
.end method

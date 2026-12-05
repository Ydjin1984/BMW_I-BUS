.class Lcom/e39/ak/e39ibus/app/g3/a$a;
.super Ljava/lang/Object;
.source "VolumeLevelManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/g3/a;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/g3/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/g3/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    const-wide/16 v2, 0x0

    .line 3
    :cond_0
    :goto_0
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v4}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/g3/a;->c()I

    move-result v5

    if-eq v4, v5, :cond_3

    .line 4
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v4}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v4

    if-ne v0, v4, :cond_3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    if-eq v4, v1, :cond_1

    goto :goto_2

    .line 5
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x96

    add-long/2addr v6, v2

    cmp-long v8, v4, v6

    if-lez v8, :cond_0

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/g3/a;->c()I

    move-result v2

    if-le v1, v2, :cond_2

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/g3/a;->c()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    goto :goto_1

    .line 8
    :cond_2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/g3/a;->c()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    .line 9
    :goto_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/g3/a$a;->b:Lcom/e39/ak/e39ibus/app/g3/a;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

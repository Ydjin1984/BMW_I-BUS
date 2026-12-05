.class Lcom/e39/ak/e39ibus/app/v1$b;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->U1(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$b;->c:Lcom/e39/ak/e39ibus/app/v1;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/v1$b;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$b;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$b$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v1$b$a;-><init>(Lcom/e39/ak/e39ibus/app/v1$b;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    move-wide v7, v5

    const/4 v9, 0x1

    .line 4
    :goto_0
    sget-object v10, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    iget v11, p0, Lcom/e39/ak/e39ibus/app/v1$b;->b:I

    aget v10, v10, v11

    mul-int/lit8 v10, v10, 0x64

    int-to-long v12, v10

    cmp-long v10, v7, v12

    if-ltz v10, :cond_0

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$b;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/v1;->n2()V

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->C2:[I

    invoke-static {v0, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$b;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$b$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v1$b$b;-><init>(Lcom/e39/ak/e39ibus/app/v1$b;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_0
    cmp-long v10, v7, v5

    if-nez v10, :cond_1

    if-eqz v9, :cond_1

    .line 8
    sget-object v7, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v7, v7, v11

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/o1;->y([Z)V

    .line 9
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/v1$b;->c:Lcom/e39/ak/e39ibus/app/v1;

    sget-object v8, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    iget v9, p0, Lcom/e39/ak/e39ibus/app/v1$b;->b:I

    aget-object v8, v8, v9

    invoke-virtual {v7, v8}, Lcom/e39/ak/e39ibus/app/v1;->t2([Z)V

    const/4 v9, 0x0

    .line 10
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v0

    const-wide/16 v10, 0x7d0

    cmp-long v12, v7, v10

    if-nez v12, :cond_2

    .line 11
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    iget v1, p0, Lcom/e39/ak/e39ibus/app/v1$b;->b:I

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->y([Z)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$b;->c:Lcom/e39/ak/e39ibus/app/v1;

    sget-object v1, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    iget v7, p0, Lcom/e39/ak/e39ibus/app/v1$b;->b:I

    aget-object v1, v1, v7

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/v1;->t2([Z)V

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 14
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v7, v2

    goto :goto_0

    :catch_0
    :goto_1
    return-void
.end method

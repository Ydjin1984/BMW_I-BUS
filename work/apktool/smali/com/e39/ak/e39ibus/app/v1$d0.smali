.class Lcom/e39/ak/e39ibus/app/v1$d0;
.super Ljava/lang/Thread;
.source "LightControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/v1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "d0"
.end annotation


# instance fields
.field b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    :cond_0
    :goto_0
    const/4 v1, 0x0

    .line 2
    :try_start_0
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-eqz v2, :cond_7

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/v1$d0$a;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/v1$d0$a;-><init>(Lcom/e39/ak/e39ibus/app/v1$d0;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    move-wide v8, v6

    const/4 v10, 0x1

    .line 7
    :goto_1
    sget-boolean v11, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-eqz v11, :cond_5

    .line 8
    sget-object v11, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    iget v12, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    aget v11, v11, v12

    mul-int/lit8 v11, v11, 0x64

    int-to-long v13, v11

    cmp-long v11, v8, v13

    if-ltz v11, :cond_2

    goto :goto_2

    :cond_2
    cmp-long v11, v8, v6

    if-nez v11, :cond_3

    if-eqz v10, :cond_3

    .line 9
    sget-object v8, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v8, v8, v12

    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/o1;->y([Z)V

    .line 10
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    sget-object v9, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    iget v10, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    aget-object v9, v9, v10

    invoke-virtual {v8, v9}, Lcom/e39/ak/e39ibus/app/v1;->t2([Z)V

    const/4 v10, 0x0

    .line 11
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v2

    const-wide/16 v11, 0x7d0

    cmp-long v13, v8, v11

    if-nez v13, :cond_4

    .line 12
    sget-object v2, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    iget v3, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    aget-object v2, v2, v3

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->y([Z)V

    .line 13
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    sget-object v3, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    iget v8, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    aget-object v3, v3, v8

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/v1;->t2([Z)V

    .line 14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 15
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v4

    goto :goto_1

    .line 16
    :cond_5
    :goto_2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/v1;->n2()V

    .line 17
    iget v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget v4, v3, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    if-ne v2, v4, :cond_6

    .line 18
    iput v1, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    .line 19
    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 20
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/v1$d0$b;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/v1$d0$b;-><init>(Lcom/e39/ak/e39ibus/app/v1$d0;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_3

    :cond_6
    add-int/lit8 v2, v2, 0x1

    .line 21
    iput v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    .line 22
    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 23
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/v1$d0$c;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/v1$d0$c;-><init>(Lcom/e39/ak/e39ibus/app/v1$d0;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 24
    :catch_0
    :cond_7
    :goto_3
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->C2:[I

    invoke-static {v2, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 25
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    return-void
.end method

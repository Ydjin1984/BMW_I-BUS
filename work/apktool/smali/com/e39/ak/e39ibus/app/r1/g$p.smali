.class public Lcom/e39/ak/e39ibus/app/r1/g$p;
.super Ljava/lang/Thread;
.source "VehicleInfoFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/r1/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "p"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    const/4 v1, 0x0

    iput v1, v0, Lcom/e39/ak/e39ibus/app/r1/g;->v0:I

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/r1/g;->Z1()V

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_5

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/r1/g;->Z1()V

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    :cond_0
    :goto_1
    const-wide/16 v4, 0x1f4

    add-long/2addr v4, v2

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-lez v8, :cond_3

    .line 7
    :try_start_0
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->a0()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    iget-boolean v4, v4, Lcom/e39/ak/e39ibus/app/r1/g;->t0:Z

    if-nez v4, :cond_2

    :cond_1
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    iget-boolean v5, v4, Lcom/e39/ak/e39ibus/app/r1/g;->u0:Z

    if-eqz v5, :cond_0

    iget-boolean v4, v4, Lcom/e39/ak/e39ibus/app/r1/g;->t0:Z

    if-eqz v4, :cond_0

    .line 8
    :cond_2
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 9
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/g$p;->b:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    new-instance v5, Lcom/e39/ak/e39ibus/app/r1/g$p$a;

    invoke-direct {v5, p0}, Lcom/e39/ak/e39ibus/app/r1/g$p$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/g$p;)V

    invoke-virtual {v4, v5}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_2

    :catch_0
    move-exception v4

    .line 10
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :cond_3
    :goto_2
    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    :goto_3
    return-void
.end method

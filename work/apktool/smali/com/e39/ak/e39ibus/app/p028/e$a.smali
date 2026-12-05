.class Lcom/e39/ak/e39ibus/app/p028/e$a;
.super Ljava/lang/Object;
.source "FirmwareUpdateCheck.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/e;->n()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$a;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->w()V

    const-wide/16 v2, 0x32

    .line 3
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 4
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 5
    :goto_1
    sget-object v2, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 6
    :cond_1
    :goto_2
    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/e$h;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/e$a;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/p028/e$h;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;Lcom/e39/ak/e39ibus/app/p028/e$a;)V

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

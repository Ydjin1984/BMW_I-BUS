.class Lcom/e39/ak/e39ibus/app/t1/d$p$a;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d$p;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d$p;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d$p;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$p$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v0, 0x1

    .line 2
    :try_start_1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->d0:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 4
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->z()V

    const-wide/16 v0, 0x32

    .line 5
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 6
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->p()V

    .line 7
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 8
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->t()V

    .line 9
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    .line 10
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/t1/c;->A(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 11
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 12
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 13
    :cond_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v0, :cond_1

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$p$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$p;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$p;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f120166

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_2

    .line 15
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$p$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$p;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$p;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f120167

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 16
    :goto_2
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 17
    monitor-exit p0

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    .line 18
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_3
    return-void
.end method

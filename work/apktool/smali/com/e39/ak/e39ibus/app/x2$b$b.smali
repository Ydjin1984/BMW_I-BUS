.class Lcom/e39/ak/e39ibus/app/x2$b$b;
.super Ljava/lang/Object;
.source "TabFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/x2$b;->c(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b2;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/x2$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/x2$b;Lcom/e39/ak/e39ibus/app/b2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b$b;->c:Lcom/e39/ak/e39ibus/app/x2$b;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/x2$b$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/b2;->a:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 3
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x2$b$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b2;->r()V

    const-wide/16 v0, 0x12c

    .line 4
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 5
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 6
    :goto_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/x2$b$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/b2;->m()V

    .line 7
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 9
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x2$b$b;->b:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b2;->n()V

    return-void
.end method

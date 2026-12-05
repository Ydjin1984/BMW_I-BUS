.class Lcom/e39/ak/e39ibus/app/j2/a$t1;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->q2(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$t1;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const-wide/16 v0, 0x12c

    .line 3
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 4
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 5
    :goto_1
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->W0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/b2;->i()V

    .line 6
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 8
    :goto_2
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->W0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b2;->f()V

    .line 9
    :try_start_3
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->W2()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    .line 10
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    return-void
.end method

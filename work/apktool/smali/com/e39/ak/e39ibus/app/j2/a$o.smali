.class Lcom/e39/ak/e39ibus/app/j2/a$o;
.super Ljava/util/TimerTask;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->V2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->I0:Z

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/e39/ak/e39ibus/app/o1$n;->c:J

    const-wide/16 v4, 0x7d0

    add-long/2addr v2, v4

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-lez v5, :cond_0

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->k0:[I

    invoke-static {v0, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_1

    .line 4
    :cond_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    if-nez v0, :cond_4

    .line 5
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-eqz v0, :cond_1

    goto :goto_1

    .line 6
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v1, 0x2d5e042438230125L    # 3.683805540394607E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    const/16 v1, -0x1f4

    if-eq v0, v1, :cond_2

    .line 8
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    goto :goto_0

    .line 9
    :cond_2
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    .line 10
    :cond_3
    :goto_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v1, 0x2d5e041c38230125L    # 3.683790559030272E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 11
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->B(I)V

    :cond_4
    :goto_1
    return-void
.end method

.class public Lcom/e39/ak/e39ibus/app/o1$m;
.super Ljava/lang/Thread;
.source "IBUS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/o1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "m"
.end annotation


# instance fields
.field b:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/o1$m;->b:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_3

    const-wide/16 v1, 0x190

    .line 1
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 3
    :goto_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v2, 0x2d5ea5f338230125L    # 3.761377172250773E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const-wide/16 v2, 0x12c

    const/4 v4, 0x1

    if-nez v1, :cond_2

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v5, 0x2d5ea5ef38230125L    # 3.7613696815686056E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    .line 4
    :cond_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v5, 0x2d5ea5eb38230125L    # 3.761362190886438E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5
    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/b;->k0:[I

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v1

    invoke-static {v1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 6
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    .line 7
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 8
    :goto_2
    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/b;->i0:[I

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v1

    invoke-static {v1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_6

    .line 9
    :cond_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/b;->o0:[I

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v1

    invoke-static {v1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 10
    :try_start_2
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v1

    .line 11
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 12
    :goto_3
    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/b;->m0:[I

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v1

    invoke-static {v1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_6

    .line 13
    :cond_2
    :goto_4
    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/b;->g0:[I

    invoke-static {v1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 14
    :try_start_3
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_5

    :catch_3
    move-exception v1

    .line 15
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 16
    :goto_5
    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/b;->e0:[I

    invoke-static {v1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

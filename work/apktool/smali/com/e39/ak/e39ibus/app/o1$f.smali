.class Lcom/e39/ak/e39ibus/app/o1$f;
.super Ljava/util/TimerTask;
.source "IBUS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/o1;->l1(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/o1$f;->b:Z

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/o1$f;->b:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 2
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->o2:Z

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->n2:[I

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 4
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->n2:[I

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v3, 0x64

    .line 5
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 7
    :cond_0
    :goto_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v3, 0x2d5ea6e038230125L    # 3.761820995169198E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 8
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const/4 v3, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x2

    sparse-switch v4, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-wide v7, 0x2d5ea6d138230125L    # 3.76179290511107E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :sswitch_1
    const-wide v7, 0x2d5ea6c138230125L    # 3.7617629423823998E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v3, 0x3

    goto :goto_1

    :sswitch_2
    const-wide v7, 0x2d5ea6db38230125L    # 3.7618116318164886E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :sswitch_3
    const-wide v7, 0x2d5ea6c938230125L    # 3.761777923746735E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v3, 0x2

    :cond_1
    :goto_1
    if-eqz v3, :cond_6

    if-eq v3, v1, :cond_5

    if-eq v3, v6, :cond_3

    if-eq v3, v5, :cond_2

    goto :goto_2

    .line 9
    :cond_2
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->d1:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->B(I)V

    goto :goto_2

    .line 10
    :cond_3
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->c1:I

    const/16 v1, -0x1f4

    if-ne v0, v1, :cond_4

    .line 11
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    goto :goto_2

    .line 12
    :cond_4
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->n(I)V

    goto :goto_2

    .line 13
    :cond_5
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->b1:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->d(I)V

    goto :goto_2

    .line 14
    :cond_6
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->K4:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->v(I)V

    goto :goto_2

    .line 15
    :cond_7
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->n2:[I

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 16
    :goto_2
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x56d7475a -> :sswitch_3
        0x6890047 -> :sswitch_2
        0x25b15b5e -> :sswitch_1
        0x38c199fe -> :sswitch_0
    .end sparse-switch
.end method

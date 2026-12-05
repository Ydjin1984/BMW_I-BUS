.class public Lcom/e39/ak/e39ibus/app/m2$f;
.super Ljava/lang/Thread;
.source "PDCCoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/m2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/m2;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/m2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m2$f;->b:Lcom/e39/ak/e39ibus/app/m2;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    .line 1
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2$f;->b:Lcom/e39/ak/e39ibus/app/m2;

    const/4 v1, 0x0

    iput v1, v0, Lcom/e39/ak/e39ibus/app/m2;->h:I

    .line 3
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const-string v3, "PDC_LAST_CODING_DATA"

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/m2;->g(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "/"

    .line 4
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 5
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_c

    aget-object v4, v0, v3

    .line 6
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "3F006009"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "00"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 7
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v5

    .line 8
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/m2$f;->b:Lcom/e39/ak/e39ibus/app/m2;

    iget-boolean v7, v6, Lcom/e39/ak/e39ibus/app/m2;->t:Z

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-nez v7, :cond_9

    .line 9
    sget v7, Lcom/e39/ak/e39ibus/app/m2;->c:I

    if-lt v7, v9, :cond_9

    const/4 v10, 0x3

    if-gt v7, v10, :cond_9

    const/4 v11, 0x4

    aget v12, v5, v11

    if-nez v12, :cond_9

    array-length v12, v5

    const/16 v13, 0x16

    if-le v12, v13, :cond_9

    .line 10
    iget-boolean v12, v6, Lcom/e39/ak/e39ibus/app/m2;->p:Z

    const/4 v14, 0x6

    if-eqz v12, :cond_1

    .line 11
    aget v12, v5, v14

    or-int/2addr v12, v8

    aput v12, v5, v14

    goto :goto_1

    .line 12
    :cond_1
    aget v12, v5, v14

    and-int/lit8 v12, v12, -0x3

    aput v12, v5, v14

    .line 13
    :goto_1
    iget-boolean v12, v6, Lcom/e39/ak/e39ibus/app/m2;->l:Z

    if-eqz v12, :cond_2

    .line 14
    aget v12, v5, v14

    or-int/2addr v12, v11

    aput v12, v5, v14

    goto :goto_2

    .line 15
    :cond_2
    aget v12, v5, v14

    and-int/lit8 v12, v12, -0x5

    aput v12, v5, v14

    .line 16
    :goto_2
    iget-boolean v12, v6, Lcom/e39/ak/e39ibus/app/m2;->m:Z

    if-eqz v12, :cond_3

    .line 17
    aget v12, v5, v14

    or-int/lit8 v12, v12, 0x8

    aput v12, v5, v14

    goto :goto_3

    .line 18
    :cond_3
    aget v12, v5, v14

    and-int/lit8 v12, v12, -0x9

    aput v12, v5, v14

    .line 19
    :goto_3
    iget-boolean v12, v6, Lcom/e39/ak/e39ibus/app/m2;->n:Z

    if-eqz v12, :cond_4

    .line 20
    aget v12, v5, v14

    or-int/lit8 v12, v12, 0x10

    aput v12, v5, v14

    goto :goto_4

    .line 21
    :cond_4
    aget v12, v5, v14

    and-int/lit8 v12, v12, -0x11

    aput v12, v5, v14

    .line 22
    :goto_4
    iget-boolean v12, v6, Lcom/e39/ak/e39ibus/app/m2;->o:Z

    if-eqz v12, :cond_5

    .line 23
    aget v12, v5, v14

    or-int/lit8 v12, v12, 0x20

    aput v12, v5, v14

    goto :goto_5

    .line 24
    :cond_5
    aget v12, v5, v14

    and-int/lit8 v12, v12, -0x21

    aput v12, v5, v14

    :goto_5
    if-ne v7, v10, :cond_9

    .line 25
    iget v6, v6, Lcom/e39/ak/e39ibus/app/m2;->q:I

    .line 26
    invoke-static {v6, v9, v10}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v7

    if-ne v7, v9, :cond_6

    .line 27
    aget v7, v5, v13

    or-int/2addr v7, v9

    aput v7, v5, v13

    goto :goto_6

    .line 28
    :cond_6
    aget v7, v5, v13

    and-int/lit8 v7, v7, -0x2

    aput v7, v5, v13

    .line 29
    :goto_6
    invoke-static {v6, v9, v8}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v7

    if-ne v7, v9, :cond_7

    .line 30
    aget v7, v5, v13

    or-int/2addr v7, v8

    aput v7, v5, v13

    goto :goto_7

    .line 31
    :cond_7
    aget v7, v5, v13

    and-int/lit8 v7, v7, -0x3

    aput v7, v5, v13

    .line 32
    :goto_7
    invoke-static {v6, v9, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v6

    if-ne v6, v9, :cond_8

    .line 33
    aget v6, v5, v13

    or-int/2addr v6, v11

    aput v6, v5, v13

    goto :goto_8

    .line 34
    :cond_8
    aget v6, v5, v13

    and-int/lit8 v6, v6, -0x5

    aput v6, v5, v13

    .line 35
    :cond_9
    :goto_8
    array-length v6, v5

    sub-int/2addr v6, v8

    aput v6, v5, v9

    .line 36
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v5

    invoke-static {v5, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v5, 0x64

    .line 37
    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_9

    :catch_0
    move-exception v5

    .line 38
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 39
    :goto_9
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/m2$f;->b:Lcom/e39/ak/e39ibus/app/m2;

    iget v6, v5, Lcom/e39/ak/e39ibus/app/m2;->h:I

    add-int/2addr v6, v9

    iput v6, v5, Lcom/e39/ak/e39ibus/app/m2;->h:I

    const/16 v7, 0xa

    if-ne v6, v7, :cond_a

    .line 40
    iget-object v4, v5, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const v6, 0x7f12046b

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    .line 41
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/m2$f;->b:Lcom/e39/ak/e39ibus/app/m2;

    iput v1, v4, Lcom/e39/ak/e39ibus/app/m2;->h:I

    .line 42
    iput-boolean v1, v4, Lcom/e39/ak/e39ibus/app/m2;->t:Z

    goto :goto_a

    .line 43
    :cond_a
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/m2;->a:Z

    if-eqz v5, :cond_0

    .line 44
    :goto_a
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/m2;->a:Z

    if-eqz v4, :cond_b

    .line 45
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/m2$f;->b:Lcom/e39/ak/e39ibus/app/m2;

    iput-boolean v1, v4, Lcom/e39/ak/e39ibus/app/m2;->t:Z

    .line 46
    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const v6, 0x7f12046c

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    :cond_b
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_c
    return-void
.end method

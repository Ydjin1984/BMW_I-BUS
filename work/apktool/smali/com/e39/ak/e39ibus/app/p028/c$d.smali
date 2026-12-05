.class public Lcom/e39/ak/e39ibus/app/p028/c$d;
.super Ljava/lang/Thread;
.source "c.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/p028/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/c;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/p028/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->i:I

    const/16 v2, 0xa

    const/4 v3, 0x0

    if-lt v1, v2, :cond_2

    .line 2
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v1, :cond_1

    .line 3
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    const v2, 0x7f120331

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->q(Ljava/lang/String;)V

    goto :goto_0

    .line 5
    :cond_1
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120335

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->q(Ljava/lang/String;)V

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e36ad38230125L    # 3.7080322791948684E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    const v4, 0x7f120333

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 8
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->a()V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iput v3, v0, Lcom/e39/ak/e39ibus/app/p028/c;->i:I

    goto :goto_2

    .line 10
    :cond_2
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->n()V

    const-wide/16 v0, 0x12c

    .line 11
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 13
    :goto_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->N0()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->o()V

    .line 15
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->i1(Z)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$d;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iput v3, v0, Lcom/e39/ak/e39ibus/app/p028/c;->i:I

    :goto_2
    return-void
.end method

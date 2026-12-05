.class Lcom/e39/ak/e39ibus/app/p1$a;
.super Landroid/os/CountDownTimer;
.source "IBUSMessageHandling.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/p1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/p1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p1;JJ)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p1$a;->a:Lcom/e39/ak/e39ibus/app/p1;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 4

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 3
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5eb25238230125L    # 3.767307919856897E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5eb22438230125L    # 3.767221777011971E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5eb22038230125L    # 3.7672142863298034E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p1$a;->a:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_0
    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method

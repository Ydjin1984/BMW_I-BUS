.class Lcom/e39/ak/e39ibus/app/s0$e$a;
.super Ljava/lang/Object;
.source "ActiveLights.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s0$e;->onFinish()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/s0$e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s0$e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e;->a:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "indicTimer"

    const-string v1, "end"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->O:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->F:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e;->a:Landroid/view/View;

    const v1, 0x7f09022d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e;->a:Landroid/view/View;

    const v2, 0x7f09022c

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 6
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/s0$e$a$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/s0$e$a$a;-><init>(Lcom/e39/ak/e39ibus/app/s0$e$a;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 7
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    const/4 v0, 0x0

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->w:Z

    .line 10
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1$n;->v:Z

    .line 11
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/s0$e;->b:Lcom/e39/ak/e39ibus/app/s0;

    iput-boolean v0, v1, Lcom/e39/ak/e39ibus/app/s0;->e:Z

    return-void
.end method

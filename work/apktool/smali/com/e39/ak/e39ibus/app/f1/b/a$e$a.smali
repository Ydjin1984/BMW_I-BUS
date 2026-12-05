.class Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a$e;->onProgressChanged(Landroid/widget/SeekBar;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/f1/b/a$e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a$e;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->c:Lcom/e39/ak/e39ibus/app/f1/b/a$e;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.microntek.irkeyDown"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->c:Lcom/e39/ak/e39ibus/app/f1/b/a$e;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/f1/b/a;->E0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v1

    .line 3
    iget v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->b:I

    const/16 v3, 0x119

    const/16 v4, 0x111

    const-string v5, "keyCode"

    if-le v1, v2, :cond_0

    .line 4
    invoke-virtual {v0, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 6
    :goto_0
    iget v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->b:I

    if-eq v1, v2, :cond_2

    if-le v1, v2, :cond_1

    .line 7
    invoke-virtual {v0, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 8
    :cond_1
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 v1, v1, 0x1

    .line 9
    :goto_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->c:Lcom/e39/ak/e39ibus/app/f1/b/a$e;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->c:Lcom/e39/ak/e39ibus/app/f1/b/a$e;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 10
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;->c:Lcom/e39/ak/e39ibus/app/f1/b/a$e;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    const-wide/16 v6, 0x1e

    .line 11
    :try_start_0
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 12
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x64

    .line 13
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_2
    const/4 v0, 0x0

    .line 15
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/u1;->e:Z

    return-void
.end method

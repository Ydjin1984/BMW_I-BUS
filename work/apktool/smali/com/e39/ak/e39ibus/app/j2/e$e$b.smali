.class Lcom/e39/ak/e39ibus/app/j2/e$e$b;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e$e;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/e$e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e$e;Landroid/content/Intent;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->c:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->b:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->c:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->b:Landroid/content/Intent;

    const-string v1, "GearPos"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->c:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->m0:Lcom/e39/ak/e39ibus/app/s0;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->c:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->c:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->m0:Lcom/e39/ak/e39ibus/app/s0;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$b;->c:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V

    :cond_1
    :goto_0
    return-void
.end method

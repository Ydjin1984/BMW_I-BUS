.class Lcom/e39/ak/e39ibus/app/j2/e$e$a;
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
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/e$e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e$e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$e$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$e;->a:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/l2;->a(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

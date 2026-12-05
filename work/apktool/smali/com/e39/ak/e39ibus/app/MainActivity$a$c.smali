.class Lcom/e39/ak/e39ibus/app/MainActivity$a$c;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$a;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/p028/c;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/MainActivity;->V:Lcom/e39/ak/e39ibus/app/p028/c;

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->h0()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity;->V:Lcom/e39/ak/e39ibus/app/p028/c;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->b:Z

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity;->V:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->p()V

    .line 5
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5ee0ab38230125L    # 3.7895271558362664E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->a0()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->w()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

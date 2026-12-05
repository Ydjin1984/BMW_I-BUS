.class Lcom/e39/ak/e39ibus/app/p1$b$b;
.super Ljava/lang/Object;
.source "IBUSMessageHandling.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p1$b;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p1$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p1$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p1$b$b;->b:Lcom/e39/ak/e39ibus/app/p1$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->R2:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1$b$b;->b:Lcom/e39/ak/e39ibus/app/p1$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p1;->K:Landroid/content/Context;

    const v3, 0x7f1204c3

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->S2:Z

    if-nez v0, :cond_0

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o()V

    :cond_0
    const-wide/16 v2, 0x3e8

    .line 3
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p1$b$b;->b:Lcom/e39/ak/e39ibus/app/p1$b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p1$b;->c:Lcom/e39/ak/e39ibus/app/p1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/p1;->M:Landroid/content/SharedPreferences;

    const v3, 0x7f120250

    invoke-static {v0, v3}, Lcom/e39/ak/e39ibus/app/p1;->b(Lcom/e39/ak/e39ibus/app/p1;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    invoke-static {v1}, Ljava/lang/System;->exit(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

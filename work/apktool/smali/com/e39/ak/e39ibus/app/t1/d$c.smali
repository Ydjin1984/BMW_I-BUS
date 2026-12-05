.class Lcom/e39/ak/e39ibus/app/t1/d$c;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d;->Q0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$c;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v0, 0x64

    .line 2
    :try_start_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/d$c;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/d$c;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/t1/d;->V1()V

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/d$c;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/d$c;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const v4, 0x7f1201ca

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 6
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/d$c;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const-wide v3, 0x2d5ed4c638230125L    # 3.7838248740362513E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ed4b538230125L    # 3.7837930386370394E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/t1/d$c;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const-wide v5, 0x2d5ed4b738230125L    # 3.783796783978123E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5ed4ab38230125L    # 3.7837743119316206E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/e39/ak/e39ibus/app/t1/c;->G(DD)V

    .line 8
    :cond_0
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 9
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->z()V

    .line 10
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

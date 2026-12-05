.class Lcom/e39/ak/e39ibus/app/t1/a/a$s0$a;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/a/a$s0;->a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/a/a$s0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a$s0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s0$a;->b:Lcom/e39/ak/e39ibus/app/t1/a/a$s0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    .line 2
    :try_start_1
    invoke-static {v0, v0, v0}, Lcom/e39/ak/e39ibus/app/t1/c;->H(III)V

    const-wide/16 v0, 0x28

    .line 3
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    const-string v0, ""

    const/4 v1, 0x0

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s0$a;->b:Lcom/e39/ak/e39ibus/app/t1/a/a$s0;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/a/a$s0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->D(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    .line 5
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
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

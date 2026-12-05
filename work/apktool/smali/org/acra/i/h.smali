.class public final Lorg/acra/i/h;
.super Ljava/lang/Object;
.source "ProcessFinisher.kt"


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Lorg/acra/config/f;

.field private final c:Lorg/acra/c/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/b;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lastActivityManager"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/i/h;->a:Landroid/content/Context;

    iput-object p2, p0, Lorg/acra/i/h;->b:Lorg/acra/config/f;

    iput-object p3, p0, Lorg/acra/i/h;->c:Lorg/acra/c/b;

    return-void
.end method

.method private static final c(Landroid/app/Activity;)V
    .locals 4

    const-string v0, "$activity"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 2
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Finished "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private final d()V
    .locals 2

    .line 1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    const/16 v0, 0xa

    .line 2
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "System.exit returned normally, while it was supposed to halt JVM."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic e(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lorg/acra/i/h;->c(Landroid/app/Activity;)V

    return-void
.end method

.method private final f()V
    .locals 7

    .line 1
    iget-object v0, p0, Lorg/acra/i/h;->b:Lorg/acra/config/f;

    invoke-virtual {v0}, Lorg/acra/config/f;->D()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2
    :try_start_0
    iget-object v0, p0, Lorg/acra/i/h;->a:Landroid/content/Context;

    invoke-static {v0}, Lorg/acra/i/k;->a(Landroid/content/Context;)Landroid/app/ActivityManager;

    move-result-object v0

    const v1, 0x7fffffff

    .line 3
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v0

    .line 4
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 6
    iget v3, v2, Landroid/app/ActivityManager$RunningServiceInfo;->pid:I

    if-ne v3, v1, :cond_0

    const-class v3, Lorg/acra/sender/LegacySenderService;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-class v3, Lorg/acra/sender/JobSenderService;

    .line 7
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Lorg/acra/i/k$a; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v3, :cond_0

    .line 8
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 9
    iget-object v4, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 10
    iget-object v4, p0, Lorg/acra/i/h;->a:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/acra/i/k$a; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 11
    :catch_0
    :try_start_2
    sget-boolean v3, Lorg/acra/a;->b:Z

    if-eqz v3, :cond_0

    sget-object v3, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v4, Lorg/acra/a;->c:Ljava/lang/String;

    .line 12
    iget-object v2, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to stop Service "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Permission denied"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Lorg/acra/i/k$a; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 13
    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v3, "Unable to stop services"

    .line 14
    invoke-interface {v1, v2, v3, v0}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/acra/i/h;->f()V

    .line 2
    invoke-direct {p0}, Lorg/acra/i/h;->d()V

    return-void
.end method

.method public final b(Ljava/lang/Thread;)V
    .locals 5

    .line 1
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v2, "Finishing activities prior to killing the Process"

    .line 2
    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    .line 3
    iget-object v1, p0, Lorg/acra/i/h;->c:Lorg/acra/c/b;

    invoke-virtual {v1}, Lorg/acra/c/b;->e()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    .line 4
    new-instance v3, Lorg/acra/i/a;

    invoke-direct {v3, v2}, Lorg/acra/i/a;-><init>(Landroid/app/Activity;)V

    .line 5
    invoke-virtual {v2}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v4

    if-ne p1, v4, :cond_1

    .line 6
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 7
    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 8
    iget-object p1, p0, Lorg/acra/i/h;->c:Lorg/acra/c/b;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lorg/acra/c/b;->f(I)V

    .line 9
    :cond_3
    iget-object p1, p0, Lorg/acra/i/h;->c:Lorg/acra/c/b;

    invoke-virtual {p1}, Lorg/acra/c/b;->d()V

    return-void
.end method

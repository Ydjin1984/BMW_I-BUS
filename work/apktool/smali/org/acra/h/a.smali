.class public final Lorg/acra/h/a;
.super Ljava/lang/Object;
.source "ErrorReporterImpl.kt"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Lorg/acra/ErrorReporter;


# instance fields
.field private final b:Landroid/app/Application;

.field private final c:Z

.field private final d:Lorg/acra/c/d;

.field private final e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final f:Lorg/acra/scheduler/b;

.field private final g:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method public constructor <init>(Landroid/app/Application;Lorg/acra/config/f;ZZZ)V
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/h/a;->b:Landroid/app/Application;

    .line 2
    iput-boolean p4, p0, Lorg/acra/h/a;->c:Z

    .line 3
    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    iput-object p4, p0, Lorg/acra/h/a;->e:Ljava/util/Map;

    .line 4
    new-instance v3, Lorg/acra/data/c;

    invoke-direct {v3, p1, p2}, Lorg/acra/data/c;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    .line 5
    invoke-virtual {v3}, Lorg/acra/data/c;->d()V

    .line 6
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v4

    iput-object v4, p0, Lorg/acra/h/a;->g:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 7
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 8
    new-instance v7, Lorg/acra/c/b;

    invoke-direct {v7, p1}, Lorg/acra/c/b;-><init>(Landroid/app/Application;)V

    .line 9
    new-instance v5, Lorg/acra/i/h;

    invoke-direct {v5, p1, p2, v7}, Lorg/acra/i/h;-><init>(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/b;)V

    .line 10
    new-instance p4, Lorg/acra/scheduler/b;

    invoke-direct {p4, p1, p2}, Lorg/acra/scheduler/b;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    iput-object p4, p0, Lorg/acra/h/a;->f:Lorg/acra/scheduler/b;

    .line 11
    new-instance v8, Lorg/acra/c/d;

    move-object v0, v8

    move-object v1, p1

    move-object v2, p2

    move-object v6, p4

    invoke-direct/range {v0 .. v7}, Lorg/acra/c/d;-><init>(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/data/c;Ljava/lang/Thread$UncaughtExceptionHandler;Lorg/acra/i/h;Lorg/acra/scheduler/b;Lorg/acra/c/b;)V

    iput-object v8, p0, Lorg/acra/h/a;->d:Lorg/acra/c/d;

    .line 12
    invoke-virtual {v8, p3}, Lorg/acra/c/d;->j(Z)V

    if-eqz p5, :cond_0

    .line 13
    new-instance p5, Lorg/acra/startup/e;

    invoke-direct {p5, p1, p2, p4}, Lorg/acra/startup/e;-><init>(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/scheduler/b;)V

    invoke-virtual {p5, p3}, Lorg/acra/startup/e;->c(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/h/a;->e:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public b(Z)V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lorg/acra/h/a;->c:Z

    if-eqz v0, :cond_1

    .line 2
    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string v2, "enabled"

    goto :goto_0

    :cond_0
    const-string v2, "disabled"

    .line 3
    :goto_0
    iget-object v3, p0, Lorg/acra/h/a;->b:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACRA is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    iget-object v0, p0, Lorg/acra/h/a;->d:Lorg/acra/c/d;

    invoke-virtual {v0, p1}, Lorg/acra/c/d;->j(Z)V

    goto :goto_1

    .line 5
    :cond_1
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v1, "ACRA requires ICS or greater. ACRA is disabled and will NOT catch crashes or send messages."

    .line 6
    invoke-interface {p1, v0, v1}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public final c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/h/a;->g:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    const-string v0, "sharedPreferences"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "acra.disable"

    .line 1
    invoke-static {v0, p2}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "acra.enable"

    invoke-static {v0, p2}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 2
    :cond_0
    sget-object p2, Lorg/acra/g/a;->a:Lorg/acra/g/a$a;

    invoke-virtual {p2, p1}, Lorg/acra/g/a$a;->a(Landroid/content/SharedPreferences;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lorg/acra/h/a;->b(Z)V

    :cond_1
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 6

    const-string v0, "t"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "e"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/h/a;->d:Lorg/acra/c/d;

    invoke-virtual {v0}, Lorg/acra/c/d;->f()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lorg/acra/h/a;->d:Lorg/acra/c/d;

    invoke-virtual {v0, p1, p2}, Lorg/acra/c/d;->e(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void

    .line 3
    :cond_0
    :try_start_0
    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/acra/h/a;->b:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACRA caught a "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2, p2}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_1

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    const-string v2, "Building report"

    .line 6
    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    :cond_1
    new-instance v0, Lorg/acra/c/c;

    invoke-direct {v0}, Lorg/acra/c/c;-><init>()V

    .line 8
    invoke-virtual {v0, p1}, Lorg/acra/c/c;->k(Ljava/lang/Thread;)Lorg/acra/c/c;

    move-result-object v0

    .line 9
    invoke-virtual {v0, p2}, Lorg/acra/c/c;->d(Ljava/lang/Throwable;)Lorg/acra/c/c;

    move-result-object v0

    .line 10
    iget-object v1, p0, Lorg/acra/h/a;->e:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lorg/acra/c/c;->b(Ljava/util/Map;)Lorg/acra/c/c;

    move-result-object v0

    .line 11
    invoke-virtual {v0}, Lorg/acra/c/c;->c()Lorg/acra/c/c;

    move-result-object v0

    .line 12
    iget-object v1, p0, Lorg/acra/h/a;->d:Lorg/acra/c/d;

    invoke-virtual {v0, v1}, Lorg/acra/c/c;->a(Lorg/acra/c/d;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 13
    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v3, "ACRA failed to capture the error - handing off to native error reporter"

    .line 14
    invoke-interface {v1, v2, v3, v0}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    iget-object v0, p0, Lorg/acra/h/a;->d:Lorg/acra/c/d;

    invoke-virtual {v0, p1, p2}, Lorg/acra/c/d;->e(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.class public final Lorg/acra/c/d;
.super Ljava/lang/Object;
.source "ReportExecutor.kt"


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Lorg/acra/config/f;

.field private final c:Lorg/acra/data/c;

.field private final d:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private final e:Lorg/acra/i/h;

.field private final f:Lorg/acra/scheduler/b;

.field private final g:Lorg/acra/c/b;

.field private final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/acra/config/ReportingAdministrator;",
            ">;"
        }
    .end annotation
.end field

.field private i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/data/c;Ljava/lang/Thread$UncaughtExceptionHandler;Lorg/acra/i/h;Lorg/acra/scheduler/b;Lorg/acra/c/b;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "crashReportDataFactory"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "processFinisher"

    invoke-static {p5, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "schedulerStarter"

    invoke-static {p6, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lastActivityManager"

    invoke-static {p7, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    iput-object p2, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    iput-object p3, p0, Lorg/acra/c/d;->c:Lorg/acra/data/c;

    .line 2
    iput-object p4, p0, Lorg/acra/c/d;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    iput-object p5, p0, Lorg/acra/c/d;->e:Lorg/acra/i/h;

    .line 3
    iput-object p6, p0, Lorg/acra/c/d;->f:Lorg/acra/scheduler/b;

    .line 4
    iput-object p7, p0, Lorg/acra/c/d;->g:Lorg/acra/c/b;

    .line 5
    invoke-virtual {p2}, Lorg/acra/config/f;->v()Lorg/acra/plugins/c;

    move-result-object p1

    .line 6
    const-class p3, Lorg/acra/config/ReportingAdministrator;

    invoke-interface {p1, p2, p3}, Lorg/acra/plugins/c;->e(Lorg/acra/config/f;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 7
    iput-object p1, p0, Lorg/acra/c/d;->h:Ljava/util/List;

    return-void
.end method

.method private final a(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    invoke-virtual {v0}, Lorg/acra/config/f;->d()Z

    move-result v0

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lorg/acra/c/d;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    .line 3
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v2, "Handing Exception on to default ExceptionHandler"

    .line 4
    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 5
    :cond_0
    iget-object v0, p0, Lorg/acra/c/d;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 6
    :cond_1
    iget-object p1, p0, Lorg/acra/c/d;->e:Lorg/acra/i/h;

    invoke-virtual {p1}, Lorg/acra/i/h;->a()V

    :goto_0
    return-void
.end method

.method private static final c(Lorg/acra/c/d;Ljava/lang/String;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$warning"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 2
    iget-object p0, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lorg/acra/i/l;->a(Landroid/content/Context;Ljava/lang/String;I)V

    .line 3
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method

.method private final d(Lorg/acra/data/b;)Ljava/io/File;
    .locals 2

    .line 1
    sget-object v0, Lorg/acra/ReportField;->USER_CRASH_DATE:Lorg/acra/ReportField;

    invoke-virtual {p1, v0}, Lorg/acra/data/b;->b(Lorg/acra/ReportField;)Ljava/lang/String;

    move-result-object v0

    .line 2
    sget-object v1, Lorg/acra/ReportField;->IS_SILENT:Lorg/acra/ReportField;

    invoke-virtual {p1, v1}, Lorg/acra/data/b;->b(Lorg/acra/ReportField;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lorg/acra/b;->b:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".stacktrace"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4
    new-instance v0, Lorg/acra/file/d;

    iget-object v1, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lorg/acra/file/d;-><init>(Landroid/content/Context;)V

    .line 5
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lorg/acra/file/d;->c()Ljava/io/File;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method public static synthetic g(Lorg/acra/c/d;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lorg/acra/c/d;->c(Lorg/acra/c/d;Ljava/lang/String;)V

    return-void
.end method

.method private final h(Ljava/io/File;Lorg/acra/data/b;)V
    .locals 4

    .line 1
    :try_start_0
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Writing crash report file "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :cond_0
    new-instance v0, Lorg/acra/file/c;

    invoke-direct {v0}, Lorg/acra/file/c;-><init>()V

    invoke-virtual {v0, p2, p1}, Lorg/acra/file/c;->b(Lorg/acra/data/b;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 4
    sget-object p2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v1, "An error occurred while writing the report file..."

    .line 5
    invoke-interface {p2, v0, v1, p1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private final i(Ljava/io/File;Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/c/d;->i:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lorg/acra/c/d;->f:Lorg/acra/scheduler/b;

    invoke-virtual {v0, p1, p2}, Lorg/acra/scheduler/b;->a(Ljava/io/File;Z)V

    goto :goto_0

    .line 3
    :cond_0
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object p2, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v0, "Would be sending reports, but ACRA is disabled"

    .line 4
    invoke-interface {p1, p2, v0}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public final b(Lorg/acra/c/c;)V
    .locals 13

    const-string v0, "reportBuilder"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-boolean v0, p0, Lorg/acra/c/d;->i:Z

    if-nez v0, :cond_0

    .line 2
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v1, "ACRA is disabled. Report not sent."

    .line 3
    invoke-interface {p1, v0, v1}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4
    :cond_0
    iget-object v0, p0, Lorg/acra/c/d;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, " threw exception"

    const-string v5, "ReportingAdministrator "

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/acra/config/ReportingAdministrator;

    .line 5
    :try_start_0
    iget-object v6, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    iget-object v7, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    invoke-interface {v3, v6, v7, p1}, Lorg/acra/config/ReportingAdministrator;->shouldStartCollecting(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/c;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v4, :cond_1

    move-object v2, v3

    goto :goto_0

    :catch_0
    move-exception v6

    .line 6
    sget-object v7, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v8, Lorg/acra/a;->c:Ljava/lang/String;

    .line 7
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v8, v3, v6}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :cond_2
    if-nez v2, :cond_4

    .line 8
    iget-object v0, p0, Lorg/acra/c/d;->c:Lorg/acra/data/c;

    invoke-virtual {v0, p1}, Lorg/acra/data/c;->e(Lorg/acra/c/c;)Lorg/acra/data/b;

    move-result-object v1

    .line 9
    iget-object v0, p0, Lorg/acra/c/d;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/acra/config/ReportingAdministrator;

    .line 10
    :try_start_1
    iget-object v6, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    iget-object v7, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    invoke-interface {v3, v6, v7, v1}, Lorg/acra/config/ReportingAdministrator;->shouldSendReport(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/data/b;)Z

    move-result v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v6, :cond_3

    move-object v2, v3

    goto :goto_1

    :catch_1
    move-exception v6

    .line 11
    sget-object v7, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v8, Lorg/acra/a;->c:Ljava/lang/String;

    .line 12
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v7, v8, v3, v6}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 13
    :cond_4
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_5

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    .line 14
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Not collecting crash report because of ReportingAdministrator "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v3, v6}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    :cond_5
    invoke-virtual {p1}, Lorg/acra/c/c;->i()Z

    move-result v0

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_8

    .line 16
    iget-object v0, p0, Lorg/acra/c/d;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v7, 0x1

    :cond_6
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/acra/config/ReportingAdministrator;

    .line 17
    :try_start_2
    iget-object v9, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    iget-object v10, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    iget-object v11, p0, Lorg/acra/c/d;->g:Lorg/acra/c/b;

    invoke-interface {v8, v9, v10, v11}, Lorg/acra/config/ReportingAdministrator;->shouldFinishActivity(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/b;)Z

    move-result v8
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-nez v8, :cond_6

    const/4 v7, 0x0

    goto :goto_2

    :catch_2
    move-exception v9

    .line 18
    sget-object v10, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v11, Lorg/acra/a;->c:Ljava/lang/String;

    .line 19
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v10, v11, v8, v9}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    :cond_7
    if-eqz v7, :cond_8

    .line 20
    iget-object v0, p0, Lorg/acra/c/d;->e:Lorg/acra/i/h;

    invoke-virtual {p1}, Lorg/acra/c/c;->h()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v0, v7}, Lorg/acra/i/h;->b(Ljava/lang/Thread;)V

    :cond_8
    if-nez v2, :cond_b

    .line 21
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskWrites()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v0

    .line 22
    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lorg/acra/c/d;->d(Lorg/acra/data/b;)Ljava/io/File;

    move-result-object v2

    .line 23
    invoke-direct {p0, v2, v1}, Lorg/acra/c/d;->h(Ljava/io/File;Lorg/acra/data/b;)V

    .line 24
    new-instance v7, Lorg/acra/interaction/c;

    iget-object v8, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    iget-object v9, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    invoke-direct {v7, v8, v9}, Lorg/acra/interaction/c;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    .line 25
    invoke-virtual {p1}, Lorg/acra/c/c;->j()Z

    move-result v8

    if-eqz v8, :cond_9

    .line 26
    invoke-virtual {v7}, Lorg/acra/interaction/c;->a()Z

    move-result v7

    invoke-direct {p0, v2, v7}, Lorg/acra/c/d;->i(Ljava/io/File;Z)V

    goto :goto_3

    .line 27
    :cond_9
    invoke-virtual {v7, v2}, Lorg/acra/interaction/c;->c(Ljava/io/File;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 28
    invoke-direct {p0, v2, v6}, Lorg/acra/c/d;->i(Ljava/io/File;Z)V

    .line 29
    :cond_a
    :goto_3
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    goto :goto_4

    .line 30
    :cond_b
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_c

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v7, Lorg/acra/a;->c:Ljava/lang/String;

    .line 31
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Not sending crash report because of ReportingAdministrator "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v7, v8}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    :cond_c
    :try_start_3
    iget-object v0, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    iget-object v7, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    invoke-interface {v2, v0, v7}, Lorg/acra/config/ReportingAdministrator;->notifyReportDropped(Landroid/content/Context;Lorg/acra/config/f;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :catch_3
    move-exception v0

    .line 33
    sget-object v7, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v8, Lorg/acra/a;->c:Ljava/lang/String;

    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " threw exeption"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v7, v8, v2, v0}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    :goto_4
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_d

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 36
    invoke-virtual {p1}, Lorg/acra/c/c;->i()Z

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Wait for Interactions + worker ended. Kill Application ? "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v2, v7}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    :cond_d
    invoke-virtual {p1}, Lorg/acra/c/c;->i()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 38
    iget-object v0, p0, Lorg/acra/c/d;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/acra/config/ReportingAdministrator;

    .line 39
    :try_start_4
    iget-object v7, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    iget-object v8, p0, Lorg/acra/c/d;->b:Lorg/acra/config/f;

    invoke-interface {v2, v7, v8, p1, v1}, Lorg/acra/config/ReportingAdministrator;->shouldKillApplication(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/c/c;Lorg/acra/data/b;)Z

    move-result v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    if-nez v2, :cond_e

    const/4 v3, 0x0

    goto :goto_5

    :catch_4
    move-exception v7

    .line 40
    sget-object v8, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v9, Lorg/acra/a;->c:Ljava/lang/String;

    .line 41
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v8, v9, v2, v7}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5

    :cond_f
    if-eqz v3, :cond_12

    .line 42
    invoke-static {}, Landroid/os/Debug;->isDebuggerConnected()Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "Warning: Acra may behave differently with a debugger attached"

    .line 43
    new-instance v0, Ljava/lang/Thread;

    .line 44
    new-instance v1, Lorg/acra/c/a;

    invoke-direct {v1, p0, p1}, Lorg/acra/c/a;-><init>(Lorg/acra/c/d;Ljava/lang/String;)V

    .line 45
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 46
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 47
    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 48
    invoke-interface {v0, v1, p1}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 49
    :cond_10
    invoke-virtual {p1}, Lorg/acra/c/c;->h()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p1}, Lorg/acra/c/c;->f()Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_11

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    :cond_11
    invoke-direct {p0, v0, p1}, Lorg/acra/c/d;->a(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_12
    :goto_6
    return-void
.end method

.method public final e(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 5

    const-string v0, "t"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "e"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/c/d;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    const-string v1, "ACRA is disabled for "

    if-eqz v0, :cond_0

    .line 2
    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 3
    iget-object v3, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - forwarding uncaught Exception on to default ExceptionHandler"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Lorg/acra/f/a;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    iget-object v0, p0, Lorg/acra/c/d;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 5
    :cond_0
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    .line 6
    iget-object v2, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - no default ExceptionHandler"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lorg/acra/f/a;->c(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    .line 8
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/acra/c/d;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACRA caught a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1, p2}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public final f()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/acra/c/d;->i:Z

    return v0
.end method

.method public final j(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/acra/c/d;->i:Z

    return-void
.end method

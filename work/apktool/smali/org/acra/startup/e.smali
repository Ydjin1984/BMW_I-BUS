.class public final Lorg/acra/startup/e;
.super Ljava/lang/Object;
.source "StartupProcessorExecutor.kt"


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Lorg/acra/config/f;

.field private final c:Lorg/acra/scheduler/b;

.field private final d:Lorg/acra/file/d;

.field private final e:Lorg/acra/file/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/acra/config/f;Lorg/acra/scheduler/b;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "schedulerStarter"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/startup/e;->a:Landroid/content/Context;

    iput-object p2, p0, Lorg/acra/startup/e;->b:Lorg/acra/config/f;

    iput-object p3, p0, Lorg/acra/startup/e;->c:Lorg/acra/scheduler/b;

    .line 2
    new-instance p2, Lorg/acra/file/d;

    invoke-direct {p2, p1}, Lorg/acra/file/d;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lorg/acra/startup/e;->d:Lorg/acra/file/d;

    .line 3
    new-instance p1, Lorg/acra/file/b;

    invoke-direct {p1}, Lorg/acra/file/b;-><init>()V

    iput-object p1, p0, Lorg/acra/startup/e;->e:Lorg/acra/file/b;

    return-void
.end method

.method public static synthetic a(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/acra/startup/e;->d(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V

    return-void
.end method

.method public static synthetic b(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/acra/startup/e;->e(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V

    return-void
.end method

.method private static final d(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    new-instance v1, Lorg/acra/startup/b;

    invoke-direct {v1, p0, p1, p2}, Lorg/acra/startup/b;-><init>(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V

    .line 3
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final e(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V
    .locals 9

    const-string v0, "this$0"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/startup/e;->d:Lorg/acra/file/d;

    invoke-virtual {v0}, Lorg/acra/file/d;->d()[Ljava/io/File;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 3
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v0, v4

    .line 4
    new-instance v6, Lorg/acra/startup/c;

    invoke-direct {v6, v5, v3}, Lorg/acra/startup/c;-><init>(Ljava/io/File;Z)V

    invoke-interface {v1, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/acra/startup/e;->d:Lorg/acra/file/d;

    invoke-virtual {v0}, Lorg/acra/file/d;->b()[Ljava/io/File;

    move-result-object v0

    .line 5
    new-instance v2, Ljava/util/ArrayList;

    array-length v4, v0

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 6
    array-length v4, v0

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x1

    if-ge v5, v4, :cond_1

    aget-object v7, v0, v5

    .line 7
    new-instance v8, Lorg/acra/startup/c;

    invoke-direct {v8, v7, v6}, Lorg/acra/startup/c;-><init>(Ljava/io/File;Z)V

    invoke-interface {v2, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    invoke-static {v1, v2}, Le/p/h;->r(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 8
    iget-object v1, p0, Lorg/acra/startup/e;->b:Lorg/acra/config/f;

    invoke-virtual {v1}, Lorg/acra/config/f;->v()Lorg/acra/plugins/c;

    move-result-object v1

    iget-object v2, p0, Lorg/acra/startup/e;->b:Lorg/acra/config/f;

    .line 9
    const-class v4, Lorg/acra/startup/StartupProcessor;

    invoke-interface {v1, v2, v4}, Lorg/acra/plugins/c;->e(Lorg/acra/config/f;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    .line 10
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/acra/startup/StartupProcessor;

    .line 11
    iget-object v4, p0, Lorg/acra/startup/e;->a:Landroid/content/Context;

    iget-object v5, p0, Lorg/acra/startup/e;->b:Lorg/acra/config/f;

    invoke-interface {v2, v4, v5, v0}, Lorg/acra/startup/StartupProcessor;->processReports(Landroid/content/Context;Lorg/acra/config/f;Ljava/util/List;)V

    goto :goto_2

    .line 12
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_3
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/acra/startup/c;

    .line 13
    iget-object v4, p0, Lorg/acra/startup/e;->e:Lorg/acra/file/b;

    invoke-virtual {v2}, Lorg/acra/startup/c;->d()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v7, "report.file.name"

    invoke-static {v5, v7}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Lorg/acra/file/b;->a(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 14
    invoke-virtual {v2}, Lorg/acra/startup/c;->c()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v2}, Lorg/acra/startup/c;->d()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_3

    .line 15
    sget-object v4, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v5, Lorg/acra/a;->c:Ljava/lang/String;

    .line 16
    invoke-virtual {v2}, Lorg/acra/startup/c;->d()Ljava/io/File;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Could not delete report "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v5, v2}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 17
    :cond_4
    invoke-virtual {v2}, Lorg/acra/startup/c;->b()Z

    move-result v4

    if-eqz v4, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    .line 18
    :cond_5
    invoke-virtual {v2}, Lorg/acra/startup/c;->a()Z

    move-result v4

    if-eqz v4, :cond_3

    if-eqz p2, :cond_3

    .line 19
    new-instance v4, Lorg/acra/interaction/c;

    iget-object v5, p0, Lorg/acra/startup/e;->a:Landroid/content/Context;

    iget-object v7, p0, Lorg/acra/startup/e;->b:Lorg/acra/config/f;

    invoke-direct {v4, v5, v7}, Lorg/acra/interaction/c;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    invoke-virtual {v2}, Lorg/acra/startup/c;->d()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/acra/interaction/c;->c(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 20
    iget-object v4, p0, Lorg/acra/startup/e;->c:Lorg/acra/scheduler/b;

    invoke-virtual {v2}, Lorg/acra/startup/c;->d()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v4, v2, v3}, Lorg/acra/scheduler/b;->a(Ljava/io/File;Z)V

    goto :goto_3

    :cond_6
    if-eqz v1, :cond_7

    if-eqz p2, :cond_7

    .line 21
    iget-object p0, p0, Lorg/acra/startup/e;->c:Lorg/acra/scheduler/b;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v3}, Lorg/acra/scheduler/b;->a(Ljava/io/File;Z)V

    :cond_7
    return-void
.end method


# virtual methods
.method public final c(Z)V
    .locals 3

    .line 1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 2
    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Lorg/acra/startup/e;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lorg/acra/startup/a;

    invoke-direct {v2, p0, v0, p1}, Lorg/acra/startup/a;-><init>(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

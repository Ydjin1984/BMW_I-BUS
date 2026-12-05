.class public final Lorg/acra/sender/JobSenderService;
.super Landroid/app/job/JobService;
.source "JobSenderService.kt"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method

.method public static synthetic a(Lorg/acra/sender/JobSenderService;Lorg/acra/config/f;Landroid/os/PersistableBundle;Landroid/app/job/JobParameters;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/acra/sender/JobSenderService;->b(Lorg/acra/sender/JobSenderService;Lorg/acra/config/f;Landroid/os/PersistableBundle;Landroid/app/job/JobParameters;)V

    return-void
.end method

.method private static final b(Lorg/acra/sender/JobSenderService;Lorg/acra/config/f;Landroid/os/PersistableBundle;Landroid/app/job/JobParameters;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$extras"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$params"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lorg/acra/sender/j;

    invoke-direct {v0, p0, p1}, Lorg/acra/sender/j;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1, p2}, Landroid/os/Bundle;-><init>(Landroid/os/PersistableBundle;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1}, Lorg/acra/sender/j;->c(ZLandroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0, p3, p2}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void
.end method


# virtual methods
.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 4

    const-string v0, "params"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v0

    const-string v1, "params.extras"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v1, Lorg/acra/i/d;->a:Lorg/acra/i/d;

    const-class v2, Lorg/acra/config/f;

    const-string v3, "acraConfig"

    invoke-virtual {v0, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/acra/i/d;->b(Ljava/lang/Class;Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lorg/acra/config/f;

    if-eqz v1, :cond_0

    .line 3
    new-instance v2, Ljava/lang/Thread;

    .line 4
    new-instance v3, Lorg/acra/sender/a;

    invoke-direct {v3, p0, v1, v0, p1}, Lorg/acra/sender/a;-><init>(Lorg/acra/sender/JobSenderService;Lorg/acra/config/f;Landroid/os/PersistableBundle;Landroid/app/job/JobParameters;)V

    .line 5
    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 1

    const-string v0, "params"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

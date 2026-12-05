.class public Lorg/acra/scheduler/a;
.super Ljava/lang/Object;
.source "DefaultSenderScheduler.kt"

# interfaces
.implements Lorg/acra/scheduler/c;


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Lorg/acra/config/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/acra/config/f;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lorg/acra/scheduler/a;->a:Landroid/content/Context;

    iput-object p2, p0, Lorg/acra/scheduler/a;->b:Lorg/acra/config/f;

    return-void
.end method


# virtual methods
.method public a(Z)V
    .locals 8

    .line 1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2
    sget-object v1, Lorg/acra/i/d;->a:Lorg/acra/i/d;

    iget-object v2, p0, Lorg/acra/scheduler/a;->b:Lorg/acra/config/f;

    invoke-virtual {v1, v2}, Lorg/acra/i/d;->c(Ljava/io/Serializable;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "acraConfig"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "onlySendSilentReports"

    .line 3
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 4
    invoke-virtual {p0, v0}, Lorg/acra/scheduler/a;->b(Landroid/os/Bundle;)V

    .line 5
    new-instance p1, Lorg/acra/sender/j;

    iget-object v1, p0, Lorg/acra/scheduler/a;->a:Landroid/content/Context;

    iget-object v2, p0, Lorg/acra/scheduler/a;->b:Lorg/acra/config/f;

    invoke-direct {p1, v1, v2}, Lorg/acra/sender/j;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    const/4 v1, 0x0

    .line 6
    invoke-virtual {p1, v1}, Lorg/acra/sender/j;->a(Z)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-eqz v2, :cond_1

    .line 7
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x16

    if-lt v2, v4, :cond_0

    .line 8
    iget-object v2, p0, Lorg/acra/scheduler/a;->a:Landroid/content/Context;

    const-string v4, "jobscheduler"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "null cannot be cast to non-null type android.app.job.JobScheduler"

    invoke-static {v2, v4}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/app/job/JobScheduler;

    .line 9
    new-instance v4, Landroid/app/job/JobInfo$Builder;

    new-instance v5, Landroid/content/ComponentName;

    iget-object v6, p0, Lorg/acra/scheduler/a;->a:Landroid/content/Context;

    const-class v7, Lorg/acra/sender/JobSenderService;

    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {v4, v1, v5}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    invoke-static {v0}, Lorg/acra/i/c;->c(Landroid/os/Bundle;)Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    const-string v4, "builder"

    .line 10
    invoke-static {v1, v4}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lorg/acra/scheduler/a;->c(Landroid/app/job/JobInfo$Builder;)V

    .line 11
    invoke-virtual {v1}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    goto :goto_0

    .line 12
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 13
    invoke-virtual {v1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 14
    new-instance v2, Landroid/content/ComponentName;

    iget-object v4, p0, Lorg/acra/scheduler/a;->a:Landroid/content/Context;

    const-class v5, Lorg/acra/sender/LegacySenderService;

    invoke-direct {v2, v4, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 15
    iget-object v2, p0, Lorg/acra/scheduler/a;->a:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 16
    :cond_1
    :goto_0
    invoke-virtual {p1, v3}, Lorg/acra/sender/j;->a(Z)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v3

    if-eqz v1, :cond_2

    .line 17
    invoke-virtual {p1, v3, v0}, Lorg/acra/sender/j;->c(ZLandroid/os/Bundle;)V

    :cond_2
    return-void
.end method

.method protected final b(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "extras"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method protected c(Landroid/app/job/JobInfo$Builder;)V
    .locals 2

    const-string v0, "job"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    .line 1
    invoke-virtual {p1, v0, v1}, Landroid/app/job/JobInfo$Builder;->setOverrideDeadline(J)Landroid/app/job/JobInfo$Builder;

    return-void
.end method

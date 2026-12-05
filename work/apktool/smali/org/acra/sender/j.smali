.class public final Lorg/acra/sender/j;
.super Ljava/lang/Object;
.source "SendingConductor.kt"


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Lorg/acra/config/f;

.field private final c:Lorg/acra/file/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/acra/config/f;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/sender/j;->a:Landroid/content/Context;

    iput-object p2, p0, Lorg/acra/sender/j;->b:Lorg/acra/config/f;

    .line 2
    new-instance p2, Lorg/acra/file/d;

    invoke-direct {p2, p1}, Lorg/acra/file/d;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lorg/acra/sender/j;->c:Lorg/acra/file/d;

    return-void
.end method

.method public static synthetic b(Lorg/acra/sender/j;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lorg/acra/sender/j;->d(Lorg/acra/sender/j;Ljava/lang/String;)V

    return-void
.end method

.method private static final d(Lorg/acra/sender/j;Ljava/lang/String;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p0, p0, Lorg/acra/sender/j;->a:Landroid/content/Context;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lorg/acra/i/l;->a(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a(Z)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lorg/acra/sender/g;",
            ">;"
        }
    .end annotation

    .line 1
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v2, "Using PluginLoader to find ReportSender factories"

    .line 2
    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :cond_0
    iget-object v0, p0, Lorg/acra/sender/j;->b:Lorg/acra/config/f;

    invoke-virtual {v0}, Lorg/acra/config/f;->v()Lorg/acra/plugins/c;

    move-result-object v0

    iget-object v1, p0, Lorg/acra/sender/j;->b:Lorg/acra/config/f;

    .line 4
    const-class v2, Lorg/acra/sender/ReportSenderFactory;

    invoke-interface {v0, v1, v2}, Lorg/acra/plugins/c;->e(Lorg/acra/config/f;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 5
    sget-boolean v1, Lorg/acra/a;->b:Z

    if-eqz v1, :cond_1

    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "reportSenderFactories : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Le/p/h;->i(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 8
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 9
    check-cast v2, Lorg/acra/sender/ReportSenderFactory;

    .line 10
    iget-object v3, p0, Lorg/acra/sender/j;->a:Landroid/content/Context;

    iget-object v4, p0, Lorg/acra/sender/j;->b:Lorg/acra/config/f;

    invoke-interface {v2, v3, v4}, Lorg/acra/sender/ReportSenderFactory;->create(Landroid/content/Context;Lorg/acra/config/f;)Lorg/acra/sender/g;

    move-result-object v2

    .line 11
    sget-boolean v3, Lorg/acra/a;->b:Z

    if-eqz v3, :cond_2

    sget-object v3, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v4, Lorg/acra/a;->c:Ljava/lang/String;

    .line 12
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Adding reportSender : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 13
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lorg/acra/sender/g;

    .line 15
    invoke-interface {v3}, Lorg/acra/sender/g;->b()Z

    move-result v3

    if-ne p1, v3, :cond_5

    const/4 v3, 0x1

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_4

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    return-object v0
.end method

.method public final c(ZLandroid/os/Bundle;)V
    .locals 11

    const-string v0, "extras"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v2, "About to start sending reports from SenderService"

    .line 2
    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/acra/sender/j;->a(Z)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Le/p/h;->z(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    .line 4
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_1

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v2, "No ReportSenders configured - adding NullSender"

    .line 6
    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    :cond_1
    new-instance v0, Lorg/acra/sender/d;

    invoke-direct {v0}, Lorg/acra/sender/d;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 8
    :cond_2
    iget-object v0, p0, Lorg/acra/sender/j;->c:Lorg/acra/file/d;

    invoke-virtual {v0}, Lorg/acra/file/d;->b()[Ljava/io/File;

    move-result-object v0

    .line 9
    new-instance v1, Lorg/acra/sender/e;

    iget-object v2, p0, Lorg/acra/sender/j;->a:Landroid/content/Context;

    iget-object v3, p0, Lorg/acra/sender/j;->b:Lorg/acra/config/f;

    invoke-direct {v1, v2, v3, p1, p2}, Lorg/acra/sender/e;-><init>(Landroid/content/Context;Lorg/acra/config/f;Ljava/util/List;Landroid/os/Bundle;)V

    .line 10
    new-instance p1, Lorg/acra/file/b;

    invoke-direct {p1}, Lorg/acra/file/b;-><init>()V

    .line 11
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x1

    if-ge v4, v2, :cond_7

    aget-object v8, v0, v4

    .line 12
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "report.name"

    invoke-static {v9, v10}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v9}, Lorg/acra/file/b;->b(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_3

    const/4 v9, 0x1

    goto :goto_1

    :cond_3
    const/4 v9, 0x0

    :goto_1
    const-string v10, "onlySendSilentReports"

    .line 13
    invoke-virtual {p2, v10}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    if-eqz v9, :cond_4

    goto :goto_2

    :cond_4
    or-int/2addr v6, v9

    const/4 v9, 0x5

    if-lt v5, v9, :cond_5

    goto :goto_3

    .line 14
    :cond_5
    invoke-virtual {v1, v8}, Lorg/acra/sender/e;->a(Ljava/io/File;)Z

    move-result v7

    if-eqz v7, :cond_6

    add-int/lit8 v5, v5, 0x1

    :cond_6
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    :goto_3
    if-lez v5, :cond_8

    .line 15
    iget-object p1, p0, Lorg/acra/sender/j;->b:Lorg/acra/config/f;

    invoke-virtual {p1}, Lorg/acra/config/f;->z()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_8
    iget-object p1, p0, Lorg/acra/sender/j;->b:Lorg/acra/config/f;

    invoke-virtual {p1}, Lorg/acra/config/f;->y()Ljava/lang/String;

    move-result-object p1

    :goto_4
    if-eqz v6, :cond_c

    if-eqz p1, :cond_c

    .line 16
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_9

    const/4 v3, 0x1

    :cond_9
    if-eqz v3, :cond_c

    .line 17
    sget-boolean p2, Lorg/acra/a;->b:Z

    if-eqz p2, :cond_b

    sget-object p2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    if-lez v5, :cond_a

    const-string v1, "success"

    goto :goto_5

    :cond_a
    const-string v1, "failure"

    .line 18
    :goto_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "About to show "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " toast"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    :cond_b
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lorg/acra/sender/c;

    invoke-direct {v0, p0, p1}, Lorg/acra/sender/c;-><init>(Lorg/acra/sender/j;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    .line 20
    sget-object p2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v1, ""

    .line 21
    invoke-interface {p2, v0, v1, p1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 22
    :cond_c
    :goto_6
    sget-boolean p1, Lorg/acra/a;->b:Z

    if-eqz p1, :cond_d

    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object p2, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v0, "Finished sending reports from SenderService"

    .line 23
    invoke-interface {p1, p2, v0}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

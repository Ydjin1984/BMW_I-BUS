.class public final Lorg/acra/sender/e;
.super Ljava/lang/Object;
.source "ReportDistributor.kt"


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Lorg/acra/config/f;

.field private final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/acra/sender/g;",
            ">;"
        }
    .end annotation
.end field

.field private final d:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lorg/acra/config/f;Ljava/util/List;Landroid/os/Bundle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/acra/config/f;",
            "Ljava/util/List<",
            "+",
            "Lorg/acra/sender/g;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportSenders"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extras"

    invoke-static {p4, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lorg/acra/sender/e;->a:Landroid/content/Context;

    .line 3
    iput-object p2, p0, Lorg/acra/sender/e;->b:Lorg/acra/config/f;

    .line 4
    iput-object p3, p0, Lorg/acra/sender/e;->c:Ljava/util/List;

    .line 5
    iput-object p4, p0, Lorg/acra/sender/e;->d:Landroid/os/Bundle;

    return-void
.end method

.method private final b()Z
    .locals 3

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lorg/acra/sender/e;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lorg/acra/sender/e;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit8 v1, v1, 0x2

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method private final c(Lorg/acra/data/b;)V
    .locals 12

    .line 1
    invoke-direct {p0}, Lorg/acra/sender/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/acra/sender/e;->b:Lorg/acra/config/f;

    invoke-virtual {v0}, Lorg/acra/config/f;->B()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2
    :cond_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 3
    iget-object v1, p0, Lorg/acra/sender/e;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/acra/sender/g;

    .line 4
    :try_start_0
    sget-boolean v3, Lorg/acra/a;->b:Z

    if-eqz v3, :cond_2

    sget-object v3, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v4, Lorg/acra/a;->c:Ljava/lang/String;

    .line 5
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Sending report using "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    :cond_2
    iget-object v3, p0, Lorg/acra/sender/e;->a:Landroid/content/Context;

    iget-object v4, p0, Lorg/acra/sender/e;->d:Landroid/os/Bundle;

    invoke-interface {v2, v3, p1, v4}, Lorg/acra/sender/g;->c(Landroid/content/Context;Lorg/acra/data/b;Landroid/os/Bundle;)V

    .line 7
    sget-boolean v3, Lorg/acra/a;->b:Z

    if-eqz v3, :cond_1

    sget-object v3, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v4, Lorg/acra/a;->c:Ljava/lang/String;

    .line 8
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Sent report using "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/acra/sender/h; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 9
    new-instance v4, Lorg/acra/config/n$a;

    invoke-direct {v4, v2, v3}, Lorg/acra/config/n$a;-><init>(Lorg/acra/sender/g;Lorg/acra/sender/h;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 10
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 11
    sget-boolean p1, Lorg/acra/a;->b:Z

    if-eqz p1, :cond_5

    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v1, "Report was sent by all senders"

    .line 12
    invoke-interface {p1, v0, v1}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 13
    :cond_4
    iget-object p1, p0, Lorg/acra/sender/e;->b:Lorg/acra/config/f;

    invoke-virtual {p1}, Lorg/acra/config/f;->A()Ljava/lang/Class;

    move-result-object p1

    sget-object v1, Lorg/acra/sender/e$a;->c:Lorg/acra/sender/e$a;

    invoke-static {p1, v1}, Lorg/acra/i/f;->b(Ljava/lang/Class;Le/t/c/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/acra/config/n;

    iget-object v1, p0, Lorg/acra/sender/e;->c:Ljava/util/List;

    invoke-interface {p1, v1, v0}, Lorg/acra/config/n;->a(Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 14
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v10, Lorg/acra/a;->c:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 15
    sget-object v7, Lorg/acra/sender/e$b;->c:Lorg/acra/sender/e$b;

    const/16 v8, 0x1f

    const/4 v9, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v9}, Le/p/h;->p(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Le/t/c/l;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 16
    sget-object v7, Lorg/acra/sender/e$c;->c:Lorg/acra/sender/e$c;

    const/16 v8, 0x1e

    const-string v2, "\n"

    invoke-static/range {v1 .. v9}, Le/p/h;->p(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Le/t/c/l;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ReportSenders of classes ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] failed, but Policy marked this task as complete. ACRA will not send this report again.\nSuppressed:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 17
    invoke-interface {p1, v10, v0}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    return-void

    .line 18
    :cond_6
    new-instance p1, Lorg/acra/sender/h;

    const/4 v1, 0x0

    .line 19
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/acra/config/n$a;

    invoke-virtual {v0}, Lorg/acra/config/n$a;->a()Lorg/acra/sender/h;

    move-result-object v0

    const-string v1, "Policy marked this task as incomplete. ACRA will try to send this report again."

    .line 20
    invoke-direct {p1, v1, v0}, Lorg/acra/sender/h;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public final a(Ljava/io/File;)Z
    .locals 5

    const-string v0, "Failed to send crash reports for "

    const-string v1, "reportFile"

    invoke-static {p1, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sending report "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/acra/f/a;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    new-instance v1, Lorg/acra/file/c;

    invoke-direct {v1}, Lorg/acra/file/c;-><init>()V

    .line 4
    invoke-virtual {v1, p1}, Lorg/acra/file/c;->a(Ljava/io/File;)Lorg/acra/data/b;

    move-result-object v1

    .line 5
    invoke-direct {p0, v1}, Lorg/acra/sender/e;->c(Lorg/acra/data/b;)V

    .line 6
    invoke-static {p1}, Lorg/acra/i/d;->a(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/acra/sender/h; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception v1

    .line 7
    sget-object v2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    .line 8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, v3, p1, v1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception v1

    .line 9
    sget-object v2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    .line 10
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v3, v0, v1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 11
    invoke-static {p1}, Lorg/acra/i/d;->a(Ljava/io/File;)V

    goto :goto_0

    :catch_2
    move-exception v1

    .line 12
    sget-object v2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    .line 13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v3, v0, v1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 14
    invoke-static {p1}, Lorg/acra/i/d;->a(Ljava/io/File;)V

    goto :goto_0

    :catch_3
    move-exception v1

    .line 15
    sget-object v2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    .line 16
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v3, v0, v1}, Lorg/acra/f/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    invoke-static {p1}, Lorg/acra/i/d;->a(Ljava/io/File;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

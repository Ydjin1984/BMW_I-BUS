.class public final Lorg/acra/dialog/d;
.super Ljava/lang/Object;
.source "CrashReportDialogHelper.kt"


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Ljava/io/File;

.field private final c:Lorg/acra/config/f;

.field private final d:Le/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/dialog/d;->a:Landroid/content/Context;

    const-string p1, "REPORT_CONFIG"

    .line 2
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    const-string v0, "REPORT_FILE"

    .line 3
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    .line 4
    instance-of v0, p1, Lorg/acra/config/f;

    if-eqz v0, :cond_0

    instance-of v0, p2, Ljava/io/File;

    if-eqz v0, :cond_0

    .line 5
    check-cast p1, Lorg/acra/config/f;

    iput-object p1, p0, Lorg/acra/dialog/d;->c:Lorg/acra/config/f;

    .line 6
    check-cast p2, Ljava/io/File;

    iput-object p2, p0, Lorg/acra/dialog/d;->b:Ljava/io/File;

    .line 7
    new-instance p1, Lorg/acra/dialog/d$a;

    invoke-direct {p1, p0}, Lorg/acra/dialog/d$a;-><init>(Lorg/acra/dialog/d;)V

    invoke-static {p1}, Le/e;->a(Le/t/c/a;)Le/d;

    move-result-object p1

    iput-object p1, p0, Lorg/acra/dialog/d;->d:Le/d;

    return-void

    .line 8
    :cond_0
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object p2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 9
    const-class v0, Lorg/acra/dialog/d;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal or incomplete call of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lorg/acra/f/a;->c(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static final synthetic a(Lorg/acra/dialog/d;)Ljava/io/File;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/acra/dialog/d;->b:Ljava/io/File;

    return-object p0
.end method

.method private static final c(Lorg/acra/dialog/d;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lorg/acra/file/a;

    iget-object p0, p0, Lorg/acra/dialog/d;->a:Landroid/content/Context;

    invoke-direct {v0, p0}, Lorg/acra/file/a;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0, p0}, Lorg/acra/file/a;->a(ZI)V

    return-void
.end method

.method public static synthetic f(Lorg/acra/dialog/d;)V
    .locals 0

    invoke-static {p0}, Lorg/acra/dialog/d;->c(Lorg/acra/dialog/d;)V

    return-void
.end method

.method public static synthetic g(Lorg/acra/dialog/d;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/acra/dialog/d;->i(Lorg/acra/dialog/d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static final i(Lorg/acra/dialog/d;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v0, "User comment not added: "

    const-string v1, "this$0"

    invoke-static {p0, v1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    sget-boolean v1, Lorg/acra/a;->b:Z

    if-eqz v1, :cond_0

    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 2
    iget-object v3, p0, Lorg/acra/dialog/d;->b:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Add user comment to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :cond_0
    invoke-virtual {p0}, Lorg/acra/dialog/d;->e()Lorg/acra/data/b;

    move-result-object v1

    .line 4
    sget-object v2, Lorg/acra/ReportField;->USER_COMMENT:Lorg/acra/ReportField;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, ""

    if-nez p1, :cond_1

    move-object p1, v3

    :cond_1
    :try_start_1
    invoke-virtual {v1, v2, p1}, Lorg/acra/data/b;->j(Lorg/acra/ReportField;Ljava/lang/String;)V

    .line 5
    sget-object p1, Lorg/acra/ReportField;->USER_EMAIL:Lorg/acra/ReportField;

    if-nez p2, :cond_2

    move-object p2, v3

    :cond_2
    invoke-virtual {v1, p1, p2}, Lorg/acra/data/b;->j(Lorg/acra/ReportField;Ljava/lang/String;)V

    .line 6
    new-instance p1, Lorg/acra/file/c;

    invoke-direct {p1}, Lorg/acra/file/c;-><init>()V

    iget-object p2, p0, Lorg/acra/dialog/d;->b:Ljava/io/File;

    invoke-virtual {p1, v1, p2}, Lorg/acra/file/c;->b(Lorg/acra/data/b;Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 7
    sget-object p2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 8
    invoke-interface {p2, v1, v0, p1}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p1

    .line 9
    sget-object p2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 10
    invoke-interface {p2, v1, v0, p1}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 11
    :goto_0
    new-instance p1, Lorg/acra/scheduler/b;

    iget-object p2, p0, Lorg/acra/dialog/d;->a:Landroid/content/Context;

    iget-object v0, p0, Lorg/acra/dialog/d;->c:Lorg/acra/config/f;

    invoke-direct {p1, p2, v0}, Lorg/acra/scheduler/b;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    iget-object p0, p0, Lorg/acra/dialog/d;->b:Ljava/io/File;

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Lorg/acra/scheduler/b;->a(Ljava/io/File;Z)V

    return-void
.end method


# virtual methods
.method public final b()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lorg/acra/dialog/b;

    invoke-direct {v1, p0}, Lorg/acra/dialog/b;-><init>(Lorg/acra/dialog/d;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final d()Lorg/acra/config/f;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/dialog/d;->c:Lorg/acra/config/f;

    return-object v0
.end method

.method public final e()Lorg/acra/data/b;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/dialog/d;->d:Le/d;

    invoke-interface {v0}, Le/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/acra/data/b;

    return-object v0
.end method

.method public final h(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    new-instance v1, Lorg/acra/dialog/c;

    invoke-direct {v1, p0, p1, p2}, Lorg/acra/dialog/c;-><init>(Lorg/acra/dialog/d;Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

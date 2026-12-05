.class public final Lorg/acra/a;
.super Ljava/lang/Object;
.source "ACRA.kt"


# static fields
.field public static final a:Lorg/acra/a;

.field public static b:Z

.field public static final c:Ljava/lang/String;

.field public static d:Lorg/acra/f/a;

.field private static e:Lorg/acra/ErrorReporter;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/a;

    invoke-direct {v0}, Lorg/acra/a;-><init>()V

    sput-object v0, Lorg/acra/a;->a:Lorg/acra/a;

    .line 1
    const-class v0, Lorg/acra/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ACRA::class.java.simpleName"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lorg/acra/a;->c:Ljava/lang/String;

    .line 2
    new-instance v0, Lorg/acra/f/b;

    invoke-direct {v0}, Lorg/acra/f/b;-><init>()V

    sput-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    .line 3
    sget-object v0, Lorg/acra/i/j;->a:Lorg/acra/i/j;

    invoke-virtual {v0}, Lorg/acra/i/j;->a()Lorg/acra/ErrorReporter;

    move-result-object v0

    sput-object v0, Lorg/acra/a;->e:Lorg/acra/ErrorReporter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()Ljava/lang/String;
    .locals 8

    .line 1
    :try_start_0
    new-instance v0, Lorg/acra/i/i;

    const-string v1, "/proc/self/cmdline"

    invoke-direct {v0, v1}, Lorg/acra/i/i;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/acra/i/i;->a()Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-gt v4, v1, :cond_5

    if-nez v5, :cond_0

    move v6, v4

    goto :goto_1

    :cond_0
    move v6, v1

    .line 3
    :goto_1
    invoke-interface {v0, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    .line 4
    invoke-static {v6, v7}, Le/t/d/i;->h(II)I

    move-result v6

    if-gtz v6, :cond_1

    const/4 v6, 0x1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    :goto_2
    if-nez v5, :cond_3

    if-nez v6, :cond_2

    const/4 v5, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-nez v6, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_5
    :goto_3
    add-int/2addr v1, v2

    .line 5
    invoke-interface {v0, v4, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    const/4 v0, 0x0

    :goto_4
    return-object v0
.end method

.method public static final b()Lorg/acra/ErrorReporter;
    .locals 1

    .line 1
    sget-object v0, Lorg/acra/a;->e:Lorg/acra/ErrorReporter;

    return-object v0
.end method

.method public static final c(Landroid/app/Application;Lorg/acra/config/f;Z)V
    .locals 12

    const-string v0, "app"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lorg/acra/a;->a:Lorg/acra/a;

    invoke-static {}, Lorg/acra/a;->g()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2
    sget-boolean v2, Lorg/acra/a;->b:Z

    if-eqz v2, :cond_0

    sget-object v2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v4, "Not initialising ACRA to listen for uncaught Exceptions as this is the SendWorker process and we only send reports, we don\'t capture them to avoid infinite loops"

    .line 3
    invoke-interface {v2, v3, v4}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xe

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lt v2, v3, :cond_1

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    :goto_0
    if-nez v10, :cond_2

    .line 5
    sget-object v2, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v3, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v6, "ACRA 5.1.0+ requires ICS or greater. ACRA is disabled and will NOT catch crashes or send messages."

    .line 6
    invoke-interface {v2, v3, v6}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    :cond_2
    invoke-virtual {v0}, Lorg/acra/a;->h()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 8
    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v3, "ACRA#init called more than once. This might have unexpected side effects. Doing this outside of tests is discouraged."

    .line 9
    invoke-interface {v0, v2, v3}, Lorg/acra/f/a;->f(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_3

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    const-string v3, "Removing old ACRA config..."

    .line 11
    invoke-interface {v0, v2, v3}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    :cond_3
    sget-object v0, Lorg/acra/a;->e:Lorg/acra/ErrorReporter;

    const-string v2, "null cannot be cast to non-null type org.acra.reporter.ErrorReporterImpl"

    invoke-static {v0, v2}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/acra/h/a;

    invoke-virtual {v0}, Lorg/acra/h/a;->c()V

    .line 13
    sget-object v0, Lorg/acra/i/j;->a:Lorg/acra/i/j;

    invoke-virtual {v0}, Lorg/acra/i/j;->a()Lorg/acra/ErrorReporter;

    move-result-object v0

    sput-object v0, Lorg/acra/a;->e:Lorg/acra/ErrorReporter;

    .line 14
    :cond_4
    new-instance v0, Lorg/acra/g/a;

    invoke-direct {v0, p0, p1}, Lorg/acra/g/a;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    invoke-virtual {v0}, Lorg/acra/g/a;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v1, :cond_7

    if-eqz v10, :cond_5

    .line 15
    sget-object v1, Lorg/acra/g/a;->a:Lorg/acra/g/a$a;

    invoke-virtual {v1, v0}, Lorg/acra/g/a$a;->a(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v9, 0x1

    goto :goto_1

    :cond_5
    const/4 v9, 0x0

    .line 16
    :goto_1
    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    if-eqz v9, :cond_6

    const-string v3, "enabled"

    goto :goto_2

    :cond_6
    const-string v3, "disabled"

    .line 17
    :goto_2
    invoke-virtual {p0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ACRA is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", initializing..."

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/acra/f/a;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    new-instance v1, Lorg/acra/h/a;

    move-object v6, v1

    move-object v7, p0

    move-object v8, p1

    move v11, p2

    invoke-direct/range {v6 .. v11}, Lorg/acra/h/a;-><init>(Landroid/app/Application;Lorg/acra/config/f;ZZZ)V

    .line 19
    sput-object v1, Lorg/acra/a;->e:Lorg/acra/ErrorReporter;

    .line 20
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_7
    return-void
.end method

.method public static final d(Landroid/app/Application;Lorg/acra/config/g;)V
    .locals 3

    const-string v0, "app"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "builder"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lorg/acra/a;->f(Landroid/app/Application;Lorg/acra/config/g;ZILjava/lang/Object;)V

    return-void
.end method

.method public static final e(Landroid/app/Application;Lorg/acra/config/g;Z)V
    .locals 1

    const-string v0, "app"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "builder"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    invoke-virtual {p1}, Lorg/acra/config/g;->c()Lorg/acra/config/f;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lorg/acra/a;->c(Landroid/app/Application;Lorg/acra/config/f;Z)V
    :try_end_0
    .catch Lorg/acra/config/a; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 2
    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object p2, Lorg/acra/a;->c:Ljava/lang/String;

    const-string v0, "Configuration Error - ACRA not started."

    .line 3
    invoke-interface {p1, p2, v0, p0}, Lorg/acra/f/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static synthetic f(Landroid/app/Application;Lorg/acra/config/g;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p3, 0x2

    if-eqz p4, :cond_0

    .line 1
    new-instance p1, Lorg/acra/config/g;

    invoke-direct {p1}, Lorg/acra/config/g;-><init>()V

    :cond_0
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_1

    const/4 p2, 0x1

    :cond_1
    invoke-static {p0, p1, p2}, Lorg/acra/a;->e(Landroid/app/Application;Lorg/acra/config/g;Z)V

    return-void
.end method

.method public static final g()Z
    .locals 5

    .line 1
    sget-object v0, Lorg/acra/a;->a:Lorg/acra/a;

    invoke-direct {v0}, Lorg/acra/a;->a()Ljava/lang/String;

    move-result-object v0

    .line 2
    sget-boolean v1, Lorg/acra/a;->b:Z

    if-eqz v1, :cond_0

    sget-object v1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v2, Lorg/acra/a;->c:Ljava/lang/String;

    .line 3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACRA processName=\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const-string v4, ":acra"

    .line 4
    invoke-static {v0, v4, v1, v2, v3}, Le/y/f;->c(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method


# virtual methods
.method public final h()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/acra/a;->e:Lorg/acra/ErrorReporter;

    instance-of v0, v0, Lorg/acra/h/a;

    return v0
.end method

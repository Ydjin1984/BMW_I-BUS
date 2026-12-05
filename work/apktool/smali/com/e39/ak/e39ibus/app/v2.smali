.class public Lcom/e39/ak/e39ibus/app/v2;
.super Ljava/lang/Object;
.source "StartAppAtStart.java"


# instance fields
.field public a:Z

.field b:Landroid/content/Context;

.field c:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/v2;->a:Z

    .line 3
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    .line 4
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 12

    const/4 v6, 0x1

    .line 1
    iput-boolean v6, p0, Lcom/e39/ak/e39ibus/app/v2;->a:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const v2, 0x7f120176

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const v4, 0x7f120177

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const v5, 0x7f1201cb

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const v5, 0x7f1201cc

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x5

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "App: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Delay: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v8, "AppStarter"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    invoke-static {v3, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 8
    new-instance v9, Ljava/util/Timer;

    invoke-direct {v9}, Ljava/util/Timer;-><init>()V

    .line 9
    new-instance v10, Lcom/e39/ak/e39ibus/app/v2$a;

    move-object v0, v10

    move-object v1, p0

    move-object v2, v3

    move-object v3, v4

    move v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/e39/ak/e39ibus/app/v2$a;-><init>(Lcom/e39/ak/e39ibus/app/v2;Ljava/lang/String;Ljava/lang/String;II)V

    .line 10
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->j0:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const v2, 0x7f120173

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Wait for Dim status..."

    .line 11
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->I0:Z

    .line 13
    new-instance v11, Lcom/e39/ak/e39ibus/app/v2$b;

    const-wide/16 v2, 0x2710

    const-wide/16 v4, 0x12c

    move-object v0, v11

    move-object v1, p0

    move v6, v7

    move-object v7, v9

    move-object v8, v10

    invoke-direct/range {v0 .. v8}, Lcom/e39/ak/e39ibus/app/v2$b;-><init>(Lcom/e39/ak/e39ibus/app/v2;JJILjava/util/Timer;Ljava/util/TimerTask;)V

    .line 14
    invoke-virtual {v11}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    goto :goto_1

    :cond_1
    :goto_0
    mul-int/lit16 v7, v7, 0x3e8

    int-to-long v0, v7

    .line 15
    invoke-virtual {v9, v10, v0, v1}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :cond_2
    :goto_1
    return-void
.end method

.method b(I)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const v2, 0x7f120178

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/v2$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v2$c;-><init>(Lcom/e39/ak/e39ibus/app/v2;)V

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v2, p1

    .line 4
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    :cond_0
    return-void
.end method

.method c()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v2;->c:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v2;->b:Landroid/content/Context;

    const v2, 0x7f120178

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Landroid/os/Looper;->prepare()V

    const-string v0, "AppStarter"

    const-string v1, "Wait for Deep OBD data..."

    .line 3
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/v2$d;

    const-wide/16 v4, 0x4e20

    const-wide/16 v6, 0x3e8

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/e39/ak/e39ibus/app/v2$d;-><init>(Lcom/e39/ak/e39ibus/app/v2;JJ)V

    .line 5
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 6
    invoke-static {}, Landroid/os/Looper;->loop()V

    :cond_0
    return-void
.end method

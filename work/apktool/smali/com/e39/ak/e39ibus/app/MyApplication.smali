.class public Lcom/e39/ak/e39ibus/app/MyApplication;
.super Lb/p/b;
.source "MyApplication.java"


# static fields
.field public static b:Ljava/lang/String; = "USBServiceChannel"

.field private static c:Landroid/content/Context;


# instance fields
.field d:Z

.field private e:Ljava/util/Locale;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/p/b;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MyApplication;->d:Z

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/MyApplication;->e:Ljava/util/Locale;

    return-void
.end method

.method private b()V
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 2
    new-instance v0, Landroid/app/NotificationChannel;

    .line 3
    invoke-virtual {p0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120493

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/e39/ak/e39ibus/app/MyApplication;->b:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 4
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 5
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method public static getAppContext()Landroid/content/Context;
    .locals 1

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MyApplication;->c:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const-string v1, ""

    .line 2
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const v2, 0x7f1202ad

    .line 4
    invoke-virtual {p0, v2}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 5
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/MyApplication;->e:Ljava/util/Locale;

    .line 7
    invoke-static {v1}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 8
    new-instance p1, Landroid/content/res/Configuration;

    invoke-direct {p1, v0}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MyApplication;->e:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 10
    invoke-virtual {p0, p1}, Landroid/app/Application;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    .line 11
    invoke-virtual {p0}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 12
    invoke-virtual {p0}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 13
    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    :cond_0
    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 4

    .line 1
    invoke-super {p0, p1}, Lb/p/b;->attachBaseContext(Landroid/content/Context;)V

    .line 2
    :try_start_0
    new-instance p1, Lorg/acra/config/g;

    invoke-direct {p1}, Lorg/acra/config/g;-><init>()V

    const-class v0, Lcom/e39/ak/e39ibus/app/w0;

    .line 3
    invoke-virtual {p1, v0}, Lorg/acra/config/g;->I(Ljava/lang/Class;)Lorg/acra/config/g;

    move-result-object p1

    sget-object v0, Lorg/acra/data/StringFormat;->JSON:Lorg/acra/data/StringFormat;

    .line 4
    invoke-virtual {p1, v0}, Lorg/acra/config/g;->K(Lorg/acra/data/StringFormat;)Lorg/acra/config/g;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/acra/config/c;

    const/4 v1, 0x0

    new-instance v2, Lorg/acra/config/l;

    invoke-direct {v2}, Lorg/acra/config/l;-><init>()V

    const-string v3, "https://report.ibus-app.de/acra.php"

    .line 5
    invoke-virtual {v2, v3}, Lorg/acra/config/l;->t(Ljava/lang/String;)Lorg/acra/config/l;

    move-result-object v2

    sget-object v3, Lorg/acra/sender/HttpSender$Method;->POST:Lorg/acra/sender/HttpSender$Method;

    .line 6
    invoke-virtual {v2, v3}, Lorg/acra/config/l;->s(Lorg/acra/sender/HttpSender$Method;)Lorg/acra/config/l;

    move-result-object v2

    .line 7
    invoke-virtual {v2}, Lorg/acra/config/l;->c()Lorg/acra/config/k;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Lorg/acra/config/j;

    invoke-direct {v2}, Lorg/acra/config/j;-><init>()V

    const v3, 0x7f120490

    .line 8
    invoke-virtual {p0, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/acra/config/j;->D(Ljava/lang/String;)Lorg/acra/config/j;

    move-result-object v2

    const v3, 0x7f120492

    .line 9
    invoke-virtual {p0, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/acra/config/j;->E(Ljava/lang/String;)Lorg/acra/config/j;

    move-result-object v2

    const v3, 0x7f120491

    .line 10
    invoke-virtual {p0, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/acra/config/j;->z(Ljava/lang/String;)Lorg/acra/config/j;

    move-result-object v2

    const/high16 v3, 0x1040000

    .line 11
    invoke-virtual {p0, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/acra/config/j;->y(Ljava/lang/String;)Lorg/acra/config/j;

    move-result-object v2

    const v3, 0x7f1202cd

    .line 12
    invoke-virtual {p0, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/acra/config/j;->w(Ljava/lang/String;)Lorg/acra/config/j;

    move-result-object v2

    const v3, 0x7f1202cf

    .line 13
    invoke-virtual {p0, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/acra/config/j;->x(Ljava/lang/String;)Lorg/acra/config/j;

    move-result-object v2

    const/high16 v3, 0x7f0e0000

    .line 14
    invoke-virtual {v2, v3}, Lorg/acra/config/j;->B(I)Lorg/acra/config/j;

    move-result-object v2

    const v3, 0x7f130012

    .line 15
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/acra/config/j;->C(Ljava/lang/Integer;)Lorg/acra/config/j;

    move-result-object v2

    const-class v3, Lcom/e39/ak/e39ibus/app/DialogActivity;

    .line 16
    invoke-virtual {v2, v3}, Lorg/acra/config/j;->A(Ljava/lang/Class;)Lorg/acra/config/j;

    move-result-object v2

    .line 17
    invoke-virtual {v2}, Lorg/acra/config/j;->c()Lorg/acra/config/i;

    move-result-object v2

    aput-object v2, v0, v1

    .line 18
    invoke-virtual {p1, v0}, Lorg/acra/config/g;->J([Lorg/acra/config/c;)Lorg/acra/config/g;

    move-result-object p1

    .line 19
    invoke-static {p0, p1}, Lorg/acra/a;->d(Landroid/app/Application;Lorg/acra/config/g;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 20
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MyApplication;->e:Ljava/util/Locale;

    if-eqz v0, :cond_0

    .line 3
    invoke-static {v0}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 4
    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MyApplication;->e:Ljava/util/Locale;

    invoke-virtual {v0, p1}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Application;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    .line 7
    invoke-virtual {p0}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 8
    invoke-virtual {p0}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 9
    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    :cond_0
    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    const-string v0, "Application"

    const-string v1, "onCreate"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-virtual {p0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MyApplication;->c:Landroid/content/Context;

    .line 4
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/a1;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/l1;->b(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MyApplication;->d:Z

    .line 5
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/MyApplication;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 7
    :goto_0
    :try_start_1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const v1, 0x7f12024f

    .line 8
    invoke-virtual {p0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-long v1, v1

    .line 9
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    const v1, 0x7f1202ad

    .line 10
    invoke-virtual {p0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 11
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/MyApplication;->a(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public onTerminate()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Application;->onTerminate()V

    const-string v0, "Application"

    const-string v1, "terminated"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

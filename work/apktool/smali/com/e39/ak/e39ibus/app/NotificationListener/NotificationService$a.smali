.class Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;
.super Ljava/lang/Object;
.source "NotificationService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/service/notification/StatusBarNotification;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Landroid/service/notification/StatusBarNotification;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 1
    :try_start_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/MainActivity;->J:Z

    if-eqz v0, :cond_15

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e01b938230125L    # 3.6826463573291854E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    iget-object v1, v1, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-wide v2, 0x2d5e01ae38230125L    # 3.6826257579532247E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    const-wide v2, 0x2d5e019c38230125L    # 3.682592049883471E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 6
    new-instance v2, Landroid/content/Intent;

    const-wide v3, 0x2d5e019338230125L    # 3.682575195848594E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5e007438230125L    # 3.6820377394030754E-90

    .line 7
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e006238230125L    # 3.6820040313333216E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v3, 0x2d5e005138230125L    # 3.6819721959341097E-90

    .line 8
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e003c38230125L    # 3.6819328698527303E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->e:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    const-wide v1, 0x2d5e003238230125L    # 3.6819141431473115E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-wide v1, 0x2d5e001138230125L    # 3.6818523450194296E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-wide v1, 0x2d5e00f538230125L    # 3.6822793139029775E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-wide v1, 0x2d5e00ef38230125L    # 3.6822680778797262E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 11
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-virtual {v1}, Landroid/service/notification/NotificationListenerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-virtual {v2}, Landroid/service/notification/NotificationListenerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120213

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_15

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz v1, :cond_2

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-nez v1, :cond_15

    :cond_2
    const-wide v1, 0x2d5e00d938230125L    # 3.682226879127805E-90

    .line 12
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    .line 13
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v2

    iget-object v2, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const/4 v4, -0x1

    .line 14
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    sparse-switch v5, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-wide v10, 0x2d5e008038230125L    # 3.682060211449578E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v4, 0x4

    goto :goto_0

    :sswitch_1
    const-wide v10, 0x2d5e00bf38230125L    # 3.682178189693716E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v4, 0x1

    goto :goto_0

    :sswitch_2
    const-wide v10, 0x2d5e009038230125L    # 3.682090174178248E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v4, 0x3

    goto :goto_0

    :sswitch_3
    const-wide v10, 0x2d5e00d838230125L    # 3.682225006457263E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v4, 0x0

    goto :goto_0

    :sswitch_4
    const-wide v10, 0x2d5e00a338230125L    # 3.6821257549185436E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v4, 0x2

    :cond_3
    :goto_0
    const/16 v5, 0x14

    if-eqz v4, :cond_7

    if-eq v4, v9, :cond_6

    if-eq v4, v8, :cond_5

    if-eq v4, v7, :cond_5

    if-eq v4, v6, :cond_4

    goto/16 :goto_1

    :cond_4
    const-wide v6, 0x2d5e07bb38230125L    # 3.685526524622592E-90

    .line 15
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_10

    const-wide v6, 0x2d5e07ae38230125L    # 3.6855021799055476E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_10

    const-wide v6, 0x2d5e079c38230125L    # 3.685468471835794E-90

    .line 16
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 17
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-static {v4, v1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e079238230125L    # 3.685449745130375E-90

    .line 18
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    const-wide v6, 0x2d5e078d38230125L    # 3.6854403817776657E-90

    .line 19
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_1

    .line 20
    :cond_5
    :try_start_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v2, v4}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->d(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v1

    .line 21
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10

    .line 22
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_1

    :catch_0
    move-exception v2

    .line 23
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_1

    :cond_6
    const-wide v6, 0x2d5e07d138230125L    # 3.6855677233745133E-90

    .line 24
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_10

    const-wide v6, 0x2d5e07c438230125L    # 3.685543378657469E-90

    .line 25
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1

    :cond_7
    const-wide v6, 0x2d5e077238230125L    # 3.685389819673035E-90

    .line 26
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_8

    .line 27
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->d(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;

    move-result-object v1

    .line 28
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10

    .line 29
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1

    .line 30
    :cond_8
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v5, :cond_d

    .line 31
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Notification;->getGroup()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_b

    const-wide v6, 0x2d5e076038230125L    # 3.6853561116032812E-90

    .line 32
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 33
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget-object v4, v4, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v4, :cond_9

    .line 34
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget-object v4, v4, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    :cond_9
    const-wide v6, 0x2d5e076338230125L    # 3.685361729614907E-90

    .line 35
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    const-wide v6, 0x2d5e076238230125L    # 3.685359856944365E-90

    .line 36
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a

    const-wide v6, 0x2d5e075038230125L    # 3.685326148874611E-90

    .line 37
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e074638230125L    # 3.6853074221691924E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e074038230125L    # 3.685296186145941E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e074338230125L    # 3.685301804157567E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e073d38230125L    # 3.6852905681343155E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 38
    :cond_a
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1

    .line 39
    :cond_b
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Notification;->getGroup()Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x2d5e073c38230125L    # 3.6852886954637737E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    const-wide v6, 0x2d5e071b38230125L    # 3.6852268973358917E-90

    .line 40
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c

    const-wide v6, 0x2d5e070938230125L    # 3.685193189266138E-90

    .line 41
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e07ff38230125L    # 3.6856538662194396E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e07f938230125L    # 3.6856426301961884E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e07f838230125L    # 3.6856407575256465E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e07fa38230125L    # 3.6856445028667303E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 42
    :cond_c
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_d
    const-wide v6, 0x2d5e07f538230125L    # 3.685635139514021E-90

    .line 43
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 44
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget-object v4, v4, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    if-eqz v4, :cond_e

    .line 45
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->b:Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget-object v4, v4, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    :cond_e
    const-wide v6, 0x2d5e07f438230125L    # 3.685633266843479E-90

    .line 46
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    const-wide v6, 0x2d5e07f738230125L    # 3.6856388848551046E-90

    .line 47
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_f

    const-wide v6, 0x2d5e07e538230125L    # 3.685605176785351E-90

    .line 48
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e07db38230125L    # 3.685586450079932E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e07d538230125L    # 3.685575214056681E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e07d438230125L    # 3.685573341386139E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e07d638230125L    # 3.6855770867272227E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 49
    :cond_f
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;->c:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_10
    :goto_1
    const-wide v6, 0x2d5e078038230125L    # 3.6854160370606213E-90

    .line 50
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    const-wide v6, 0x2d5e078338230125L    # 3.685421655072247E-90

    .line 51
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide v6, 0x2d5e067b38230125L    # 3.6849272700491914E-90

    .line 52
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    sput-boolean v9, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b:Z

    .line 54
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v5, :cond_13

    const-wide v6, 0x2d5e067138230125L    # 3.6849085433437726E-90

    .line 55
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const-wide v6, 0x2d5e065438230125L    # 3.684854235898058E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    const-wide v6, 0x2d5e064638230125L    # 3.684828018510472E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2

    .line 56
    :cond_11
    sget-object v0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 57
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->a(Ljava/lang/String;)V

    goto :goto_3

    .line 58
    :cond_12
    :goto_2
    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->b(Ljava/lang/String;)V

    goto :goto_3

    .line 59
    :cond_13
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1;->b(Ljava/lang/String;)V

    .line 60
    :cond_14
    :goto_3
    sput-object v1, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->c:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-exception v0

    .line 61
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_15
    :goto_5
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x39ac2d9d -> :sswitch_4
        0x26d532c -> :sswitch_3
        0x493cf8f -> :sswitch_2
        0x3e723d19 -> :sswitch_1
        0x5c8a88d5 -> :sswitch_0
    .end sparse-switch
.end method

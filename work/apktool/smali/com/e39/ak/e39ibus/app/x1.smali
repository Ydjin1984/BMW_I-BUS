.class public Lcom/e39/ak/e39ibus/app/x1;
.super Ljava/lang/Object;
.source "LocationHandler.java"

# interfaces
.implements Landroid/location/LocationListener;


# static fields
.field public static a:Z = false

.field private static b:Z = true


# instance fields
.field c:Landroid/content/Context;

.field d:Landroid/content/SharedPreferences;

.field e:Landroid/location/LocationManager;

.field f:Landroid/location/Geocoder;

.field final g:I

.field final h:I

.field final i:Ljava/lang/String;

.field final j:Ljava/lang/String;

.field k:Ljava/lang/String;

.field l:Landroid/content/BroadcastReceiver;

.field m:Landroid/content/BroadcastReceiver;

.field n:Landroid/os/CountDownTimer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->f:Landroid/location/Geocoder;

    const/16 v0, 0x3e8

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/x1;->g:I

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/x1;->h:I

    const-string v0, "android.location.GPS_FIX_CHANGE"

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->i:Ljava/lang/String;

    const-string v1, "android.location.GPS_ENABLED_CHANGE"

    .line 6
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/x1;->j:Ljava/lang/String;

    const-string v2, ""

    .line 7
    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/x1;->k:Ljava/lang/String;

    .line 8
    new-instance v2, Lcom/e39/ak/e39ibus/app/x1$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/x1$b;-><init>(Lcom/e39/ak/e39ibus/app/x1;)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/x1;->l:Landroid/content/BroadcastReceiver;

    .line 9
    new-instance v2, Lcom/e39/ak/e39ibus/app/x1$d;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/x1$d;-><init>(Lcom/e39/ak/e39ibus/app/x1;)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/x1;->m:Landroid/content/BroadcastReceiver;

    .line 10
    new-instance v2, Lcom/e39/ak/e39ibus/app/x1$e;

    const-wide/16 v5, 0x2710

    const-wide/16 v7, 0x7d0

    move-object v3, v2

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/e39/ak/e39ibus/app/x1$e;-><init>(Lcom/e39/ak/e39ibus/app/x1;JJ)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/x1;->n:Landroid/os/CountDownTimer;

    .line 11
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    .line 12
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/x1;->d:Landroid/content/SharedPreferences;

    .line 13
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    const-string v3, "location"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/LocationManager;

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/x1;->e:Landroid/location/LocationManager;

    .line 14
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/x1;->e()V

    .line 15
    invoke-static {p1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/x1;->l:Landroid/content/BroadcastReceiver;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "CURRENT_LOCATION"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 16
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 17
    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->m:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic a()Z
    .locals 1

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/x1;->b:Z

    return v0
.end method

.method static synthetic b(Z)Z
    .locals 0

    .line 1
    sput-boolean p0, Lcom/e39/ak/e39ibus/app/x1;->b:Z

    return p0
.end method


# virtual methods
.method c()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const-string v1, "LocationHandler"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {v0, v2}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "No GPS Permission"

    .line 2
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, "Request Single Update"

    .line 3
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->e:Landroid/location/LocationManager;

    new-instance v1, Lcom/e39/ak/e39ibus/app/x1$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/x1$c;-><init>(Lcom/e39/ak/e39ibus/app/x1;)V

    const/4 v2, 0x0

    const-string v3, "gps"

    invoke-virtual {v0, v3, v1, v2}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V

    return-void
.end method

.method public d(Landroid/location/Location;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/x1$a;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/x1$a;-><init>(Lcom/e39/ak/e39ibus/app/x1;Landroid/location/Location;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method e()V
    .locals 7

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {v0, v1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->e:Landroid/location/LocationManager;

    invoke-virtual {v0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object v0

    const-string v1, "gps"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/x1;->e:Landroid/location/LocationManager;

    const-string v2, "gps"

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    move-object v6, p0

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 2

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/x1;->a:Z

    .line 2
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/x1;->d(Landroid/location/Location;)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x1;->d:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    const v1, 0x7f120191

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x1;->n:Landroid/os/CountDownTimer;

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->cancel()V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/x1;->n:Landroid/os/CountDownTimer;

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    :cond_0
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "gps"

    .line 1
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "LocationHandler"

    const-string v0, "disabled"

    .line 2
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    .line 3
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/x1;->a:Z

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "gps"

    .line 1
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "LocationHandler"

    const-string v0, "enabled"

    .line 2
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    .line 1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "status change "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "bundle "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "LocationHandler"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

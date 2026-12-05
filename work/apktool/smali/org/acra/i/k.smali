.class public final Lorg/acra/i/k;
.super Ljava/lang/Object;
.source "SystemServices.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/i/k$a;
    }
.end annotation


# static fields
.field public static final a:Lorg/acra/i/k;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/acra/i/k;

    invoke-direct {v0}, Lorg/acra/i/k;-><init>()V

    sput-object v0, Lorg/acra/i/k;->a:Lorg/acra/i/k;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Landroid/content/Context;)Landroid/app/ActivityManager;
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lorg/acra/i/k;->a:Lorg/acra/i/k;

    const-string v1, "activity"

    invoke-direct {v0, p0, v1}, Lorg/acra/i/k;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.app.ActivityManager"

    invoke-static {p0, v0}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/app/ActivityManager;

    return-object p0
.end method

.method public static final b(Landroid/content/Context;)Landroid/os/DropBoxManager;
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lorg/acra/i/k;->a:Lorg/acra/i/k;

    const-string v1, "dropbox"

    invoke-direct {v0, p0, v1}, Lorg/acra/i/k;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.os.DropBoxManager"

    invoke-static {p0, v0}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/os/DropBoxManager;

    return-object p0
.end method

.method private final c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Lorg/acra/i/k$a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to load SystemService "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/acra/i/k$a;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final d(Landroid/content/Context;)Landroid/telephony/TelephonyManager;
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lorg/acra/i/k;->a:Lorg/acra/i/k;

    const-string v1, "phone"

    invoke-direct {v0, p0, v1}, Lorg/acra/i/k;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.telephony.TelephonyManager"

    invoke-static {p0, v0}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/telephony/TelephonyManager;

    return-object p0
.end method

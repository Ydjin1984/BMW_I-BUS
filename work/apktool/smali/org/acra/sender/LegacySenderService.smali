.class public final Lorg/acra/sender/LegacySenderService;
.super Landroid/app/Service;
.source "LegacySenderService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/sender/LegacySenderService$a;
    }
.end annotation


# static fields
.field public static final b:Lorg/acra/sender/LegacySenderService$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/sender/LegacySenderService$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/acra/sender/LegacySenderService$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lorg/acra/sender/LegacySenderService;->b:Lorg/acra/sender/LegacySenderService$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method public static synthetic a(Lorg/acra/sender/LegacySenderService;Lorg/acra/config/f;Landroid/content/Intent;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/acra/sender/LegacySenderService;->b(Lorg/acra/sender/LegacySenderService;Lorg/acra/config/f;Landroid/content/Intent;)V

    return-void
.end method

.method private static final b(Lorg/acra/sender/LegacySenderService;Lorg/acra/config/f;Landroid/content/Intent;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$intent"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lorg/acra/sender/j;

    invoke-direct {v0, p0, p1}, Lorg/acra/sender/j;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1}, Lorg/acra/sender/j;->c(ZLandroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string v0, "intent"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    const-string p2, "intent"

    invoke-static {p1, p2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "acraConfig"

    .line 1
    invoke-virtual {p1, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 2
    sget-object p3, Lorg/acra/i/d;->a:Lorg/acra/i/d;

    const-class v0, Lorg/acra/config/f;

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, v0, p2}, Lorg/acra/i/d;->b(Ljava/lang/Class;Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lorg/acra/config/f;

    if-eqz p2, :cond_1

    .line 3
    new-instance p3, Ljava/lang/Thread;

    .line 4
    new-instance v0, Lorg/acra/sender/b;

    invoke-direct {v0, p0, p2, p1}, Lorg/acra/sender/b;-><init>(Lorg/acra/sender/LegacySenderService;Lorg/acra/config/f;Landroid/content/Intent;)V

    .line 5
    invoke-direct {p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 7
    :cond_0
    sget-boolean p1, Lorg/acra/a;->b:Z

    if-eqz p1, :cond_1

    sget-object p1, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object p2, Lorg/acra/a;->c:Ljava/lang/String;

    const-string p3, "SenderService was started but no valid intent was delivered, will now quit"

    .line 8
    invoke-interface {p1, p2, p3}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    const/4 p1, 0x3

    return p1
.end method

.class public Lcom/e39/ak/e39ibus/app/MainActivity;
.super Landroidx/appcompat/app/e;
.source "MainActivity.java"

# interfaces
.implements Lcom/e39/ak/e39ibus/app/j2/a$e2;
.implements Lcom/google/android/material/navigation/NavigationView$c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/MainActivity$h0;
    }
.end annotation


# static fields
.field static A:Landroid/location/LocationManager;

.field static B:Landroid/content/Context;

.field static C:Ljava/lang/String;

.field static D:Ljava/lang/String;

.field static E:Ljava/lang/String;

.field static F:Landroid/content/SharedPreferences;

.field static G:Landroid/content/res/Resources;

.field static H:Z

.field public static I:Z

.field public static J:Z

.field public static final s:Ljava/lang/String;

.field protected static final t:[C

.field private static final u:Ljava/lang/String;

.field public static v:Landroid/content/res/Resources;

.field public static w:Ljava/lang/String;

.field public static x:Ljava/lang/String;

.field public static y:Landroid/content/SharedPreferences;

.field static z:Landroidx/fragment/app/n;


# instance fields
.field K:Landroidx/drawerlayout/widget/DrawerLayout;

.field L:Landroidx/fragment/app/x;

.field M:Lcom/e39/ak/e39ibus/app/p028/h;

.field N:Lcom/e39/ak/e39ibus/app/p028/e;

.field O:Lcom/e39/ak/e39ibus/app/x0;

.field P:Lcom/e39/ak/e39ibus/app/p2/a;

.field Q:J

.field R:Lcom/google/android/material/navigation/NavigationView;

.field S:Z

.field T:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field U:Z

.field V:Lcom/e39/ak/e39ibus/app/p028/c;

.field W:Landroidx/appcompat/widget/Toolbar;

.field X:Lcom/e39/ak/e39ibus/app/e1;

.field private final Y:Landroid/content/BroadcastReceiver;

.field Z:Z

.field a0:Ljava/util/Timer;

.field b0:Ljava/util/TimerTask;

.field c0:Landroid/widget/CheckBox;

.field d0:Landroid/widget/CheckBox;

.field e0:F

.field f0:Z

.field g0:Landroid/widget/LinearLayout;

.field private h0:Lcom/e39/ak/e39ibus/app/UsbService;

.field private i0:Lcom/e39/ak/e39ibus/app/MainActivity$h0;

.field private final j0:Landroid/content/ServiceConnection;

.field private k0:Lcom/e39/ak/e39ibus/app/n2;

.field private l0:Lcom/e39/ak/e39ibus/app/d;

.field private m0:Lcom/e39/ak/e39ibus/app/f3/b;

.field private n0:Lcom/e39/ak/e39ibus/app/g3/a;

.field private o0:Lcom/e39/ak/e39ibus/app/j1;

.field p0:Z

.field private q0:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5ef74a38230125L    # 3.8003717909442754E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->s:Ljava/lang/String;

    const-wide v0, 0x2d5ef73338230125L    # 3.8003287195218122E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->u:Ljava/lang/String;

    const-wide v0, 0x2d5ef72638230125L    # 3.800304374804768E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->t:[C

    const-wide v0, 0x2d5ef71138230125L    # 3.8002650487233884E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    const-wide v0, 0x2d5ef71038230125L    # 3.8002631760528465E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v0, 0x2d5ef71338230125L    # 3.800268794064472E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->D:Ljava/lang/String;

    const-wide v0, 0x2d5ef70f38230125L    # 3.8002613033823047E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->E:Ljava/lang/String;

    const/4 v0, 0x0

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/MainActivity;->H:Z

    .line 7
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/MainActivity;->I:Z

    .line 8
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/MainActivity;->J:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroidx/appcompat/app/e;-><init>()V

    const-wide/16 v0, 0x3e8

    .line 2
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->Q:J

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->S:Z

    .line 4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->T:Ljava/util/ArrayList;

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->U:Z

    .line 6
    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->Y:Landroid/content/BroadcastReceiver;

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->Z:Z

    .line 8
    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$j;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$j;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->b0:Ljava/util/TimerTask;

    const/high16 v1, -0x40800000    # -1.0f

    .line 9
    iput v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->e0:F

    .line 10
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->f0:Z

    .line 11
    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$a0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->j0:Landroid/content/ServiceConnection;

    .line 12
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->p0:Z

    .line 13
    new-instance v0, Lcom/e39/ak/e39ibus/app/MainActivity$y;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$y;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->q0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private A0(Ljava/lang/Class;Landroid/content/ServiceConnection;Landroid/os/Bundle;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/content/ServiceConnection;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->t:Z

    if-nez v0, :cond_2

    .line 2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p3, :cond_0

    .line 3
    invoke-virtual {p3}, Landroid/os/Bundle;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 4
    invoke-virtual {p3}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 5
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 6
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 7
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 8
    :cond_0
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt p3, v1, :cond_1

    .line 9
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 10
    :cond_1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 11
    :cond_2
    :goto_1
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p1, 0x1

    .line 12
    invoke-virtual {p0, p3, p2, p1}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private B0(Landroid/content/Intent;)V
    .locals 3

    if-eqz p1, :cond_0

    const-wide v0, 0x2d5ef75738230125L    # 3.80039613566132E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    const v0, 0x7f090178

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/z2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/z2;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    .line 4
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/e39/ak/e39ibus/app/MainActivity$z;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$z;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    const-wide/16 v1, 0x190

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static synthetic X(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/UsbService;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->h0:Lcom/e39/ak/e39ibus/app/UsbService;

    return-object p0
.end method

.method static synthetic Y(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/UsbService;)Lcom/e39/ak/e39ibus/app/UsbService;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->h0:Lcom/e39/ak/e39ibus/app/UsbService;

    return-object p1
.end method

.method static synthetic Z(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/MainActivity$h0;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->i0:Lcom/e39/ak/e39ibus/app/MainActivity$h0;

    return-object p0
.end method

.method static synthetic a0(II)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->t0(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b0(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/g3/a;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->n0:Lcom/e39/ak/e39ibus/app/g3/a;

    return-object p0
.end method

.method static synthetic c0(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/d;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->l0:Lcom/e39/ak/e39ibus/app/d;

    return-object p0
.end method

.method static synthetic d0(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->w0()V

    return-void
.end method

.method static synthetic e0(Lcom/e39/ak/e39ibus/app/MainActivity;)Landroid/content/ServiceConnection;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->j0:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static synthetic f0(Lcom/e39/ak/e39ibus/app/MainActivity;Ljava/lang/Class;Landroid/content/ServiceConnection;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/MainActivity;->A0(Ljava/lang/Class;Landroid/content/ServiceConnection;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic g0(Lcom/e39/ak/e39ibus/app/MainActivity;)Lcom/e39/ak/e39ibus/app/n2;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->k0:Lcom/e39/ak/e39ibus/app/n2;

    return-object p0
.end method

.method public static p0(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 2
    new-instance v1, Landroid/content/res/Configuration;

    invoke-direct {v1, v0}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 3
    invoke-virtual {v1, p1}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 4
    invoke-virtual {p0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    .line 5
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method

.method private static t0(II)Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5ee87038230125L    # 3.7932518975440595E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5ee86238230125L    # 3.7932256801564732E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private w0()V
    .locals 4

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5eed1238230125L    # 3.7954728848067255E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eedd538230125L    # 3.7958380555623915E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eedac38230125L    # 3.7957612760701745E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eec7938230125L    # 3.7951863662138183E-90

    .line 5
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eec4538230125L    # 3.7950889873456407E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eec0438230125L    # 3.7949672637604187E-90

    .line 7
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eeccd38230125L    # 3.795343670539336E-90

    .line 8
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eecab38230125L    # 3.795279999740912E-90

    .line 9
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5ef37d38230125L    # 3.798549682507029E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5ef35838230125L    # 3.7984803936969797E-90

    .line 11
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5ef33038230125L    # 3.7984054868753047E-90

    .line 12
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5ef32438230125L    # 3.798383014828802E-90

    .line 13
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5ef3ff38230125L    # 3.798793129677473E-90

    .line 14
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 15
    invoke-static {p0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->Y:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->q0:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-wide v2, 0x2d5ef3e838230125L    # 3.79875005825501E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private x0(Ljava/lang/String;Landroid/widget/ImageView;I)V
    .locals 7

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/v0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v0;-><init>(Landroid/app/Activity;)V

    .line 3
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v4, 0x7f120231

    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ef0bb38230125L    # 3.797227577104464E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x3c

    .line 5
    :try_start_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    mul-int/lit8 v4, v3, 0x3c

    goto :goto_0

    :catch_0
    move-exception v3

    .line 6
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 7
    :goto_0
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 8
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/16 v3, 0x14

    .line 9
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 10
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 11
    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-wide v2, 0x2d5ef0b538230125L    # 3.797216341081213E-90

    .line 12
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v3, 0x1080008

    if-nez v2, :cond_2

    const v2, 0x7f120010

    .line 13
    :try_start_1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 14
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x1080028

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_0
    const v2, 0x7f120011

    .line 15
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 16
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x108000f

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 17
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 18
    :goto_1
    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$u;

    invoke-direct {v2, p0, p1, v0}, Lcom/e39/ak/e39ibus/app/MainActivity$u;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Ljava/lang/String;Landroid/content/pm/PackageManager;)V

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 19
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 20
    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 21
    new-instance p1, Lcom/e39/ak/e39ibus/app/MainActivity$v;

    invoke-direct {p1, p0, v1, p3}, Lcom/e39/ak/e39ibus/app/MainActivity$v;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/v0;I)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 22
    :cond_2
    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 23
    new-instance p1, Lcom/e39/ak/e39ibus/app/MainActivity$w;

    invoke-direct {p1, p0, v1, p3}, Lcom/e39/ak/e39ibus/app/MainActivity$w;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/v0;I)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 24
    :goto_2
    new-instance p1, Lcom/e39/ak/e39ibus/app/MainActivity$x;

    invoke-direct {p1, p0, p2, p3, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$x;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Landroid/widget/ImageView;ILcom/e39/ak/e39ibus/app/v0;)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method


# virtual methods
.method public C0(Ljava/lang/String;[IZ)V
    .locals 7

    .line 1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5ef04338230125L    # 3.797002856639439E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/e39/ak/e39ibus/app/Widget/IBUSAppWidget;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    const-wide v2, 0x2d5ef01538230125L    # 3.7969167137945126E-90

    .line 3
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    if-eqz p3, :cond_0

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    const/4 p3, -0x1

    .line 5
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-wide v5, 0x2d5ef0ef38230125L    # 3.7973249559726417E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p3, 0x4

    goto :goto_0

    :sswitch_1
    const-wide v5, 0x2d5ef00838230125L    # 3.796892369077468E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :sswitch_2
    const-wide v5, 0x2d5ef00438230125L    # 3.7968848783953006E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p3, 0x1

    goto :goto_0

    :sswitch_3
    const-wide v5, 0x2d5ef0f738230125L    # 3.7973399373369767E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p3, 0x3

    goto :goto_0

    :sswitch_4
    const-wide v5, 0x2d5ef0fc38230125L    # 3.797349300689686E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p3, 0x2

    :cond_1
    :goto_0
    if-eqz p3, :cond_6

    if-eq p3, v4, :cond_5

    if-eq p3, v3, :cond_4

    if-eq p3, v2, :cond_3

    if-eq p3, v1, :cond_2

    goto :goto_1

    .line 6
    :cond_2
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->F0([I)I

    goto :goto_1

    .line 7
    :cond_3
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->E0([I)I

    .line 8
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v0, 0x2d5ef0dd38230125L    # 3.797291247902888E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p3, Lcom/e39/ak/e39ibus/app/o1;->G:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    .line 9
    :cond_4
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->H0([I)[I

    goto :goto_1

    .line 10
    :cond_5
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->G0([I)I

    goto :goto_1

    .line 11
    :cond_6
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->m([I)Ljava/lang/String;

    move-result-object p1

    .line 12
    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/o1;->W([ILjava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 13
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x7b2d17b8 -> :sswitch_4
        -0x6405b027 -> :sswitch_3
        -0x5d720756 -> :sswitch_2
        0x130d0 -> :sswitch_1
        0x85b4ef8 -> :sswitch_0
    .end sparse-switch
.end method

.method U()V
    .locals 1

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->P3:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->P3:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->i0:Z

    .line 5
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    :cond_1
    return-void
.end method

.method public V(Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-wide v0, 0x2d5ef27438230125L    # 3.798053424813432E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_1
    const-wide v0, 0x2d5ef27e38230125L    # 3.7980721515188506E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_2
    const-wide v0, 0x2d5ef26538230125L    # 3.7980253347553037E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_3
    const-wide v0, 0x2d5ef38338230125L    # 3.7985609185302805E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_4
    const-wide v0, 0x2d5ef26e38230125L    # 3.7980421887901806E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_5
    const-wide v0, 0x2d5ef27238230125L    # 3.798049679472348E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :sswitch_6
    const-wide v0, 0x2d5ef26338230125L    # 3.79802158941422E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    const p1, 0x7f13001c

    .line 2
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_2

    :pswitch_1
    const p1, 0x7f130016

    .line 3
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_2

    :pswitch_2
    const p1, 0x7f130011

    .line 4
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_2

    :pswitch_3
    const p1, 0x7f13001a

    .line 5
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_2

    :pswitch_4
    const p1, 0x7f13001b

    .line 6
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_2

    :pswitch_5
    const p1, 0x7f130017

    .line 7
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_2

    :pswitch_6
    const p1, 0x7f130012

    .line 8
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setTheme(I)V

    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x625eaf6c -> :sswitch_6
        0x14071 -> :sswitch_5
        0x1fa47a -> :sswitch_4
        0x206396 -> :sswitch_3
        0x41ddee3 -> :sswitch_2
        0x46044f6 -> :sswitch_1
        0x4fadc09 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public W(Ljava/lang/String;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/MainActivity$b;

    invoke-direct {v0, p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity$b;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 4

    .line 1
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_0

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 3
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const v2, 0x7f1202ad

    .line 4
    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5
    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-static {v2}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 7
    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 8
    invoke-virtual {p1, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 10
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/e;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->e0:F

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/high16 v3, -0x40800000    # -1.0f

    const/4 v4, 0x0

    cmpl-float v5, v0, v3

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_1

    .line 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    add-float/2addr v5, v6

    cmpl-float v0, v0, v5

    if-lez v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/16 v5, 0x8

    if-ne v0, v5, :cond_1

    .line 4
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->q0:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/e39/ak/e39ibus/app/m1/a;->f0:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/s1/a;->c0:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/y2;->e0:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->c0:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->e0:Z

    if-nez v0, :cond_1

    .line 5
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->f0:Z

    .line 6
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->v0()V

    .line 7
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->o0()V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 10
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v5, 0x3f800000    # 1.0f

    .line 11
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v5, 0x0

    .line 12
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v5, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->e0:F

    add-float/2addr v5, v6

    cmpl-float v0, v0, v5

    if-lez v0, :cond_1

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 16
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 17
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v5, Lcom/e39/ak/e39ibus/app/MainActivity$r;

    invoke-direct {v5, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$r;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    .line 18
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 19
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 20
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->f0:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    .line 21
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 23
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 24
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$s;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$s;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    .line 25
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 26
    :cond_2
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->f0:Z

    .line 27
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    .line 28
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->e0:F

    goto :goto_1

    .line 29
    :cond_4
    iput v3, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->e0:F

    .line 30
    :goto_1
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public g(Landroid/view/MenuItem;)Z
    .locals 4

    const/4 v0, 0x1

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->K:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v1}, Landroidx/drawerlayout/widget/DrawerLayout;->h()V

    .line 2
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v1, 0x7f0902d5

    const v2, 0x7f090178

    const/4 v3, 0x0

    if-ne p1, v1, :cond_0

    .line 3
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 5
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 6
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 7
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 8
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 9
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 10
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 11
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    .line 12
    new-instance v1, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    invoke-virtual {p1, v2, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    :cond_0
    const v1, 0x7f0902d7

    if-ne p1, v1, :cond_1

    .line 13
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 14
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 15
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 16
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 17
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 18
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 19
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 20
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 21
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->j0:Z

    .line 22
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 23
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    .line 24
    new-instance v1, Lcom/e39/ak/e39ibus/app/u2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/u2;-><init>()V

    invoke-virtual {p1, v2, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    :cond_1
    const v1, 0x7f0902d1

    if-ne p1, v1, :cond_3

    .line 25
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 26
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 27
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 28
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 29
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 30
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 31
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 32
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 33
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->A:Z

    if-eqz p1, :cond_2

    .line 34
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/r1/c;-><init>()V

    .line 35
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v1

    .line 36
    invoke-virtual {v1, v2, p1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    .line 37
    invoke-virtual {v1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    .line 38
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-wide v1, 0x2d5eee5538230125L    # 3.7960777573917517E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    :cond_3
    const v1, 0x7f0902cd

    if-ne p1, v1, :cond_4

    .line 39
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 40
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 41
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 42
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 43
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 44
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 45
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 46
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 47
    new-instance p1, Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/c1;-><init>()V

    .line 48
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v1

    .line 49
    invoke-virtual {v1, v2, p1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    .line 50
    invoke-virtual {v1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    :cond_4
    const v1, 0x7f0902db

    if-ne p1, v1, :cond_5

    .line 51
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 52
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 53
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 54
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 55
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 56
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 57
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 58
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 59
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    .line 60
    new-instance v1, Lcom/e39/ak/e39ibus/app/z2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/z2;-><init>()V

    invoke-virtual {p1, v2, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    :cond_5
    const v1, 0x7f0902d4

    if-ne p1, v1, :cond_6

    .line 61
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 62
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 63
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 64
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 65
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 66
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 67
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 68
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 69
    new-instance p1, Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/v1;-><init>()V

    .line 70
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v1

    .line 71
    invoke-virtual {v1, v2, p1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    .line 72
    invoke-virtual {v1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    :cond_6
    const v1, 0x7f0902cf

    if-ne p1, v1, :cond_9

    .line 73
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 74
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 75
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 76
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 77
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 78
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 79
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 80
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 81
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->d0()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 82
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->p0()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 83
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    .line 84
    new-instance v1, Lcom/e39/ak/e39ibus/app/y2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/y2;-><init>()V

    invoke-virtual {p1, v2, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    .line 85
    :cond_7
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_10

    .line 86
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->i0()V

    goto/16 :goto_0

    .line 87
    :cond_8
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f120012

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->W(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_9
    const v1, 0x7f0902d9

    if-ne p1, v1, :cond_a

    .line 88
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->M:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/h;->j()V

    goto/16 :goto_0

    :cond_a
    const v1, 0x7f0902da

    if-ne p1, v1, :cond_b

    .line 89
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->N:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/e;->n()V

    goto/16 :goto_0

    :cond_b
    const v1, 0x7f0902d6

    if-ne p1, v1, :cond_d

    .line 90
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 91
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 92
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 93
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 94
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 95
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 96
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 97
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 98
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 99
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v1, :cond_c

    const/4 v1, 0x7

    .line 100
    invoke-virtual {p0, p1, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 101
    :cond_c
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_d
    const v1, 0x7f0902d8

    if-ne p1, v1, :cond_e

    .line 102
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_e
    const v1, 0x7f0902d0

    if-ne p1, v1, :cond_f

    .line 103
    new-instance p1, Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/m1/a;-><init>()V

    .line 104
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v1

    .line 105
    invoke-virtual {v1, v2, p1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    .line 106
    invoke-virtual {v1}, Landroidx/fragment/app/x;->i()I

    .line 107
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 108
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 109
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 110
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 111
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 112
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 113
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 114
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    goto :goto_0

    :cond_f
    const v1, 0x7f0902cc

    if-ne p1, v1, :cond_10

    .line 115
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 116
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 117
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 118
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 119
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 120
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 121
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 122
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B1:Z

    .line 123
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/e39/ak/e39ibus/app/ActivityE;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_10
    :goto_0
    const p1, 0x7f0901ba

    .line 124
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->K:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x800003

    .line 125
    invoke-virtual {p1, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->d(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 126
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return v0
.end method

.method h0()V
    .locals 5

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->S:Z

    .line 2
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3
    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$m;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$m;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    .line 4
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120556

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    .line 6
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v3, 0x3

    .line 7
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 8
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    new-array v0, v0, [Landroid/text/InputFilter;

    .line 9
    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v4, 0x0

    aput-object v3, v0, v4

    .line 10
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 11
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 12
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0600e4

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 13
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f120521

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/e39/ak/e39ibus/app/MainActivity$n;

    invoke-direct {v3, p0, v2}, Lcom/e39/ak/e39ibus/app/MainActivity$n;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 14
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public i0()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 3
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1200c6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1200cc

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f080244

    .line 5
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$k;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$k;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$l;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$l;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 8
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public j0()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12010c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$p;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$p;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$q;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$q;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public k0()V
    .locals 4

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120131

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const v2, 0x7f1204a8

    .line 5
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 6
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12058f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/MainActivity$c;

    invoke-direct {v3, p0, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$c;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 8
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12058e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/MainActivity$d;

    invoke-direct {v3, p0, v1}, Lcom/e39/ak/e39ibus/app/MainActivity$d;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method public l0()V
    .locals 6

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    .line 3
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 4
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1203b2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-wide v3, 0x2d5ef3c838230125L    # 3.79869013279767E-90

    .line 5
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const-wide v3, 0x2d5ef3c438230125L    # 3.7986826421155024E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-wide v4, 0x2d5ef3c038230125L    # 3.798675151433335E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v2, v4

    const-wide v4, 0x2d5ef3bc38230125L    # 3.7986676607511674E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v2, v4

    const-wide v4, 0x2d5ef3b838230125L    # 3.798660170069E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v2, v4

    const-wide v4, 0x2d5ef3b438230125L    # 3.7986526793868324E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v2, v4

    const-wide v4, 0x2d5ef3b038230125L    # 3.798645188704665E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    aput-object v1, v2, v4

    const-wide v4, 0x2d5ef3a438230125L    # 3.7986227166581624E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    aput-object v1, v2, v4

    .line 6
    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$h;

    invoke-direct {v1, p0, v2}, Lcom/e39/ak/e39ibus/app/MainActivity$h;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3, v1}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$i;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$i;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    const v2, 0x7f120521

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 8
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public m0()V
    .locals 6

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 3
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c0029

    const/4 v3, 0x0

    .line 4
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090149

    .line 5
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->c0:Landroid/widget/CheckBox;

    const v2, 0x7f090147

    .line 6
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->d0:Landroid/widget/CheckBox;

    const v2, 0x7f090114

    .line 7
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 8
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    const/4 v3, 0x0

    .line 9
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 10
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    const/4 v3, 0x4

    .line 11
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setVisibility(I)V

    const v3, 0x7f09042b

    .line 12
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 13
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f120019

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ef3ce38230125L    # 3.798701368820921E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f120018

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 15
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 16
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->c0:Landroid/widget/CheckBox;

    new-instance v3, Lcom/e39/ak/e39ibus/app/MainActivity$e;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$e;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 17
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->d0:Landroid/widget/CheckBox;

    new-instance v3, Lcom/e39/ak/e39ibus/app/MainActivity$f;

    invoke-direct {v3, p0, v2}, Lcom/e39/ak/e39ibus/app/MainActivity$f;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 18
    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$g;

    invoke-direct {v1, p0, v0}, Lcom/e39/ak/e39ibus/app/MainActivity$g;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 19
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120017

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 20
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public n0()V
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3
    invoke-virtual {p0}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->y1:Z

    return-void
.end method

.method public o0()V
    .locals 14

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v1, 0x7f120231

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef0d038230125L    # 3.7972669031858435E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef0d238230125L    # 3.7972706485269273E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const v0, 0x7f090178

    .line 3
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 4
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    .line 5
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 7
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v4, 0x2d5ef0cc38230125L    # 3.797259412503676E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f060068

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    goto :goto_0

    .line 9
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f060035

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 10
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/16 v1, 0xa

    new-array v5, v1, [Ljava/lang/String;

    new-array v6, v1, [Landroid/widget/ImageView;

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v7, v1, :cond_3

    .line 11
    sget-object v9, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v11, 0x2d5ef0ca38230125L    # 3.7972556671625923E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v7, 0x1

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-wide v12, 0x2d5ef0b938230125L    # 3.7972238317633804E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v9, v10, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v5, v7

    .line 12
    new-instance v9, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    aput-object v9, v6, v7

    .line 13
    aget-object v9, v5, v7

    aget-object v10, v6, v7

    add-int/lit8 v12, v7, 0x3

    invoke-direct {p0, v9, v10, v12}, Lcom/e39/ak/e39ibus/app/MainActivity;->x0(Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 14
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    aget-object v10, v6, v7

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 15
    aget-object v9, v6, v7

    invoke-virtual {v9, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 16
    aget-object v9, v5, v7

    const-wide v12, 0x2d5ef0b838230125L    # 3.7972219590928385E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 17
    aget-object v7, v6, v7

    invoke-virtual {v7, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    :cond_1
    if-nez v8, :cond_2

    .line 18
    aget-object v7, v6, v7

    invoke-virtual {v7, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v8, 0x1

    :cond_2
    :goto_2
    move v7, v11

    goto :goto_1

    .line 19
    :cond_3
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    new-instance v4, Lcom/e39/ak/e39ibus/app/MainActivity$t;

    invoke-direct {v4, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$t;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 20
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 21
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v1, 0x51

    .line 22
    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 23
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/e;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x7

    if-ne p1, p2, :cond_2

    if-eqz p3, :cond_2

    .line 2
    invoke-virtual {p3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5ef08d38230125L    # 3.7971414342595378E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const v0, 0x7f090178

    if-eqz p2, :cond_0

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p2

    .line 4
    invoke-virtual {p2}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p2

    .line 5
    new-instance p3, Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-direct {p3}, Lcom/e39/ak/e39ibus/app/t1/d;-><init>()V

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/x;->i()I

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-wide v1, 0x2d5ef77938230125L    # 3.8004598064597436E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p2

    .line 8
    invoke-virtual {p2}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p2

    .line 9
    new-instance p3, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {p3}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/x;->i()I

    goto :goto_0

    .line 10
    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-wide v1, 0x2d5ef76b38230125L    # 3.8004335890721573E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 11
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p2

    .line 12
    invoke-virtual {p2}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p2

    .line 13
    new-instance p3, Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p3}, Lcom/e39/ak/e39ibus/app/v1;-><init>()V

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/x;->i()I

    :cond_2
    :goto_0
    const/16 p2, 0x8f8

    if-ne p1, p2, :cond_4

    .line 14
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1e

    if-lt p1, p2, :cond_4

    .line 15
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const p1, 0x7f12036d

    .line 16
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->z0(Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    const v0, 0x7f130012

    .line 1
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    .line 2
    invoke-super {p0, p1}, Landroidx/fragment/app/e;->onCreate(Landroid/os/Bundle;)V

    const-wide v0, 0x2d5ee8e838230125L    # 3.7934766180090847E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5ee8df38230125L    # 3.793459763974208E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    .line 5
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 6
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 7
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x2d5ee8d738230125L    # 3.793444782609873E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v2, 0x7f120299

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    const-wide v2, 0x2d5ee8a738230125L    # 3.7933548944238627E-90

    .line 8
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x2d5ee89a38230125L    # 3.7933305497068183E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 10
    invoke-static {}, Ljava/lang/System;->runFinalization()V

    .line 11
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 12
    :cond_0
    new-instance p1, Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/f3/b;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->m0:Lcom/e39/ak/e39ibus/app/f3/b;

    .line 13
    new-instance v2, Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Lcom/e39/ak/e39ibus/app/g3/a;-><init>(Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->n0:Lcom/e39/ak/e39ibus/app/g3/a;

    .line 14
    new-instance p1, Lcom/e39/ak/e39ibus/app/x0;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/x0;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    .line 15
    new-instance p1, Lcom/e39/ak/e39ibus/app/p2/a;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/p2/a;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->P:Lcom/e39/ak/e39ibus/app/p2/a;

    .line 16
    new-instance p1, Lcom/e39/ak/e39ibus/app/u1;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->O:Lcom/e39/ak/e39ibus/app/x0;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->m0:Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {p1, v2, v3, v4}, Lcom/e39/ak/e39ibus/app/u1;-><init>(Lcom/e39/ak/e39ibus/app/x0;Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_5

    .line 17
    :try_start_1
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-direct {p1, p0, p0}, Lcom/e39/ak/e39ibus/app/p028/h;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->M:Lcom/e39/ak/e39ibus/app/p028/h;

    .line 18
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-direct {p1, p0, p0}, Lcom/e39/ak/e39ibus/app/p028/e;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->N:Lcom/e39/ak/e39ibus/app/p028/e;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_5

    goto :goto_0

    :catch_0
    move-exception p1

    .line 19
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 20
    :goto_0
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    .line 21
    sget-object p1, Lcom/e39/ak/e39ibus/app/p028/f;->h:Ljava/lang/String;

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->F:Landroid/content/SharedPreferences;

    const p1, 0x7f0c0020

    .line 22
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->setContentView(I)V

    .line 23
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->X:Lcom/e39/ak/e39ibus/app/e1;

    .line 24
    new-instance p1, Lcom/e39/ak/e39ibus/app/d;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/d;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->l0:Lcom/e39/ak/e39ibus/app/d;

    .line 25
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v2, 0x7f120182

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ee88038230125L    # 3.7932818602727295E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    .line 26
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee88338230125L    # 3.793287478284355E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5eef7e38230125L    # 3.796633940542689E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    .line 27
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 28
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    sput-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_5

    .line 29
    :cond_1
    :try_start_3
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->E:Ljava/lang/String;

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    .line 30
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->m0()V

    goto :goto_1

    .line 31
    :cond_2
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v2, 0x2d5eef7938230125L    # 3.7966245771899798E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3

    .line 32
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->l0()V
    :try_end_3
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_1

    :catch_1
    move-exception p1

    .line 33
    :try_start_4
    invoke-virtual {p1}, Landroid/view/WindowManager$BadTokenException;->printStackTrace()V

    .line 34
    :cond_3
    :goto_1
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v2, 0x2d5eef7838230125L    # 3.796622704519438E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 35
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->s1:Z

    .line 36
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->y2:I

    .line 37
    :cond_4
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->r0(Landroid/content/SharedPreferences;)V

    .line 38
    new-instance p1, Lcom/e39/ak/e39ibus/app/MainActivity$h0;

    invoke-direct {p1, p0, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$h0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Lcom/e39/ak/e39ibus/app/MainActivity;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->i0:Lcom/e39/ak/e39ibus/app/MainActivity$h0;

    .line 39
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->k0:Lcom/e39/ak/e39ibus/app/n2;

    if-nez p1, :cond_5

    .line 40
    new-instance p1, Lcom/e39/ak/e39ibus/app/n2;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/n2;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->k0:Lcom/e39/ak/e39ibus/app/n2;

    .line 41
    :cond_5
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    .line 42
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->L:Landroidx/fragment/app/x;

    .line 43
    new-instance v2, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    const v3, 0x7f090178

    invoke-virtual {p1, v3, v2}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    const p1, 0x7f0900dd

    .line 44
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;

    .line 45
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 46
    sget v4, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 47
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    if-lt v4, v5, :cond_7

    .line 48
    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 49
    :cond_6
    sput v1, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    .line 50
    :cond_7
    sget v5, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 51
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v2, 0x7f090486

    .line 52
    invoke-virtual {p0, v2}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/Toolbar;

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->W:Landroidx/appcompat/widget/Toolbar;

    .line 53
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 54
    sget v5, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    iput v5, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 55
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->W:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v6, v5}, Landroid/view/ViewGroup;->setMinimumHeight(I)V

    .line 56
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->W:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    new-instance v2, Ljava/lang/Thread;

    new-instance v5, Lcom/e39/ak/e39ibus/app/MainActivity$e0;

    invoke-direct {v5, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$e0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-direct {v2, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 58
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 59
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v5, 0x2d5eef7438230125L    # 3.7966152138372704E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/16 v2, 0x17

    const v5, 0x7f060068

    if-lt v4, v2, :cond_8

    .line 60
    invoke-virtual {p0, v5}, Landroid/app/Activity;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    goto :goto_2

    .line 61
    :cond_8
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 62
    :cond_9
    :goto_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->W:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->R(Landroidx/appcompat/widget/Toolbar;)V

    .line 63
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->W:Landroidx/appcompat/widget/Toolbar;

    const-wide v4, 0x2d5eef7238230125L    # 3.7966114684961866E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {p0}, Landroid/app/Activity;->getVolumeControlStream()I

    const p1, 0x7f0901ba

    .line 65
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v6, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->K:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 66
    new-instance p1, Landroidx/appcompat/app/b;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->W:Landroidx/appcompat/widget/Toolbar;

    const v8, 0x7f120518

    const v9, 0x7f120517

    move-object v4, p1

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Landroidx/appcompat/app/b;-><init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    .line 67
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->K:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v2, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$e;)V

    .line 68
    invoke-virtual {p1}, Landroidx/appcompat/app/b;->i()V

    const-wide v4, 0x2d5eef6d38230125L    # 3.7966021051434772E-90

    .line 69
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_c

    .line 70
    new-instance p1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5eef4638230125L    # 3.796529070992344E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5eef3738230125L    # 3.796500980934216E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 72
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5eef2f38230125L    # 3.796485999569881E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_5

    goto :goto_3

    .line 73
    :cond_a
    :try_start_5
    invoke-virtual {p1}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 74
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5eef1d38230125L    # 3.796452291500127E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 75
    :cond_b
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5eef0d38230125L    # 3.796422328771457E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_3

    :catch_2
    move-exception p1

    .line 76
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_c
    :goto_3
    const p1, 0x7f0902dc

    .line 77
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/navigation/NavigationView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    const v2, 0x7f0d0001

    .line 78
    invoke-virtual {p1, v2}, Lcom/google/android/material/navigation/NavigationView;->h(I)V

    .line 79
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setVerticalScrollBarEnabled(Z)V

    .line 80
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setHorizontalScrollBarEnabled(Z)V

    .line 81
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v4, 0x2d5eeff938230125L    # 3.79686427901934E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 82
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    const v2, 0x7f0600e4

    invoke-static {p0, v2}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_5

    .line 83
    :try_start_7
    invoke-virtual {p0, v3}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f06006c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_4

    .line 84
    :cond_d
    :try_start_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    const v2, 0x7f060022

    invoke-static {p0, v2}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catch Ljava/lang/Error; {:try_start_8 .. :try_end_8} :catch_5

    .line 85
    :try_start_9
    invoke-virtual {p0, v3}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/lang/Error; {:try_start_9 .. :try_end_9} :catch_5

    .line 86
    :catch_3
    :goto_4
    :try_start_a
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->y0()V

    .line 87
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p1, p0}, Lcom/google/android/material/navigation/NavigationView;->setNavigationItemSelectedListener(Lcom/google/android/material/navigation/NavigationView$c;)V

    .line 88
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->l0:Lcom/e39/ak/e39ibus/app/d;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/d;->c()V

    .line 89
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->canScrollVertically(I)Z

    .line 90
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->A:Z

    if-nez p1, :cond_e

    .line 91
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const v2, 0x7f0902d1

    invoke-interface {p1, v2}, Landroid/view/Menu;->removeItem(I)V

    .line 92
    :cond_e
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v2, 0x2d5eeff738230125L    # 3.7968605336782562E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    const-wide v2, 0x2d5eeff638230125L    # 3.7968586610077144E-90

    .line 93
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    const-wide/16 v2, 0x7d0

    if-eqz p1, :cond_f

    const-wide v4, 0x2d5eefce38230125L    # 3.7967837541860393E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_f

    .line 94
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->a0:Ljava/util/Timer;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->b0:Ljava/util/TimerTask;

    invoke-virtual {p1, v4, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_5

    .line 95
    :cond_f
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->a0:Ljava/util/Timer;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->b0:Ljava/util/TimerTask;

    invoke-virtual {p1, v4, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6
    .catch Ljava/lang/Error; {:try_start_a .. :try_end_a} :catch_5

    .line 96
    :cond_10
    :goto_5
    :try_start_b
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-wide v2, 0x2d5eefa038230125L    # 3.796697611341113E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_12

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-wide v2, 0x2d5eef9f38230125L    # 3.796695738670571E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_6

    .line 97
    :cond_11
    invoke-static {}, Lorg/acra/a;->b()Lorg/acra/ErrorReporter;

    move-result-object p1

    const-wide v2, 0x2d5eee7d38230125L    # 3.796152664213427E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5eee6b38230125L    # 3.796118956143673E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Lorg/acra/ErrorReporter;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_7

    .line 98
    :cond_12
    :goto_6
    invoke-static {}, Lorg/acra/a;->b()Lorg/acra/ErrorReporter;

    move-result-object p1

    const-wide v2, 0x2d5eef9538230125L    # 3.7966770119651523E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5eef8338230125L    # 3.7966433038953985E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Lorg/acra/ErrorReporter;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 99
    :goto_7
    invoke-static {}, Lorg/acra/a;->b()Lorg/acra/ErrorReporter;

    move-result-object p1

    const-wide v2, 0x2d5eee6538230125L    # 3.7961077201204217E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->H0:Ljava/lang/String;

    invoke-interface {p1, v2, v3}, Lorg/acra/ErrorReporter;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 100
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->H0:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_13

    .line 101
    invoke-static {}, Lorg/acra/a;->b()Lorg/acra/ErrorReporter;

    move-result-object p1

    const-wide v2, 0x2d5eee6138230125L    # 3.7961002294382542E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    invoke-interface {p1, v2, v3}, Lorg/acra/ErrorReporter;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 102
    :cond_13
    invoke-static {}, Lorg/acra/a;->b()Lorg/acra/ErrorReporter;

    move-result-object p1

    const-wide v2, 0x2d5eee5d38230125L    # 3.7960927387560867E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    invoke-interface {p1, v2, v3}, Lorg/acra/ErrorReporter;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_b} :catch_4
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6
    .catch Ljava/lang/Error; {:try_start_b .. :try_end_b} :catch_5

    goto :goto_8

    :catch_4
    move-exception p1

    .line 103
    :try_start_c
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 104
    :goto_8
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->B:Landroid/content/Context;

    .line 105
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->z1:Z

    .line 106
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    .line 107
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->A1:Z

    .line 108
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 109
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->D1:Z

    .line 110
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->E1:Z

    .line 111
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->F1:Z

    .line 112
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->B1:Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_6
    .catch Ljava/lang/Error; {:try_start_c .. :try_end_c} :catch_5

    goto :goto_a

    :catch_5
    move-exception p1

    goto :goto_9

    :catch_6
    move-exception p1

    .line 113
    :goto_9
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_a
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0002

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/appcompat/app/e;->onDestroy()V

    const-wide v0, 0x2d5ef25838230125L    # 3.7980009900382593E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef24f38230125L    # 3.7979841360033824E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 5

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 1
    :try_start_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->c0:Z

    if-nez v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    const v1, 0x7f090178

    .line 3
    new-instance v2, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    goto :goto_0

    .line 4
    :cond_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->c0:Z

    if-eqz v0, :cond_1

    .line 5
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x7

    .line 6
    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 7
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-wide v2, 0x2d5ef3a338230125L    # 3.7986208439876205E-90

    .line 8
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5ef39738230125L    # 3.798598371941118E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v2, 0x2d5ef39638230125L    # 3.798596499270576E-90

    .line 9
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5ef38038230125L    # 3.798555300518655E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 10
    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 11
    :cond_1
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 p1, 0x1

    return p1

    .line 12
    :catch_0
    :cond_2
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/e;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onMultiWindowModeChanged(ZLandroid/content/res/Configuration;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onMultiWindowModeChanged(ZLandroid/content/res/Configuration;)V

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 2
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    :cond_0
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/e;->onNewIntent(Landroid/content/Intent;)V

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity;->B0(Landroid/content/Intent;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 2
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 3
    :sswitch_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 4
    :sswitch_1
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 5
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    .line 6
    invoke-virtual {p0, p1, v0}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return v1

    .line 8
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/e39/ak/e39ibus/app/ActivityE;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 9
    :sswitch_3
    invoke-static {p0}, Landroidx/core/app/h;->e(Landroid/app/Activity;)V

    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_3
        0x7f0900b6 -> :sswitch_2
        0x7f0900bc -> :sswitch_1
        0x7f0900be -> :sswitch_0
    .end sparse-switch
.end method

.method public onPause()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/e;->onPause()V

    const/4 v0, 0x1

    .line 2
    :try_start_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    const-wide v0, 0x2d5eeeb838230125L    # 3.7962631517753975E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5eeeaf38230125L    # 3.7962462977405206E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->v0()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 6
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->a0:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->j0:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->q0:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 9
    invoke-static {p0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->Y:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    const/4 v0, 0x0

    .line 10
    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_0

    .line 11
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    :cond_0
    if-nez v0, :cond_1

    .line 12
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5eeea438230125L    # 3.79622569836456E-90

    .line 13
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eee8038230125L    # 3.7961582822250524E-90

    .line 14
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eed6238230125L    # 3.7956226984500756E-90

    .line 15
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5eed3838230125L    # 3.795544046287317E-90

    .line 16
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->k0:Lcom/e39/ak/e39ibus/app/n2;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 18
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    .line 19
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 3

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/e;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eq p1, p2, :cond_2

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    return-void

    .line 2
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-wide v1, 0x2d5ee81a38230125L    # 3.793090847877458E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3
    invoke-virtual {p0, p1}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    .line 4
    array-length p1, p3

    if-lez p1, :cond_1

    aget p1, p3, v0

    if-nez p1, :cond_1

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->s0()V

    :cond_1
    return-void

    .line 6
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3

    .line 7
    new-instance p1, Lcom/e39/ak/e39ibus/app/MainActivity$d0;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$d0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 8
    :cond_3
    array-length p1, p3

    if-lez p1, :cond_4

    aget p1, p3, v0

    if-nez p1, :cond_4

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->M:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-boolean p2, p1, Lcom/e39/ak/e39ibus/app/p028/h;->c:Z

    if-eqz p2, :cond_4

    .line 10
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/h;->i()V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->M:Lcom/e39/ak/e39ibus/app/p028/h;

    iput-boolean v0, p1, Lcom/e39/ak/e39ibus/app/p028/h;->c:Z

    :cond_4
    return-void
.end method

.method public onResume()V
    .locals 6

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/e;->onResume()V

    const/4 v0, 0x1

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/MainActivity;->J:Z

    const-wide v1, 0x2d5eee4138230125L    # 3.796040303980914E-90

    .line 3
    :try_start_0
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5eee3438230125L    # 3.7960159592638698E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->o0()V

    .line 5
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$f0;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$f0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 7
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->U()V

    .line 8
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->y1:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 9
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    sget v3, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-virtual {v1, v3}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 10
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->y1:Z

    .line 11
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->n1:Z

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->R0:Z

    if-eqz v1, :cond_0

    .line 12
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    const v3, 0x7f0904b1

    sget v4, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-static {v3, v4}, Lcom/e39/ak/e39ibus/app/MainActivity;->t0(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/fragment/app/n;->h0(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/e39/ak/e39ibus/app/j2/e;

    if-eqz v1, :cond_1

    .line 13
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 14
    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/j2/e;->Z1()V

    goto :goto_0

    .line 15
    :cond_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->r:Z

    :cond_1
    :goto_0
    const-wide v3, 0x2d5eee2c38230125L    # 3.7960009778995348E-90

    .line 16
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    const-wide v3, 0x2d5eee0438230125L    # 3.7959260710778597E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 17
    :cond_2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/MainActivity;->s0()V

    .line 18
    :goto_1
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/p1;->I:Z

    .line 19
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    .line 20
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/Widget/b;->a:Z

    .line 21
    new-instance v1, Landroid/content/Intent;

    const-wide v3, 0x2d5eeede38230125L    # 3.796334313255989E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 22
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    invoke-virtual {v3, v1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 23
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lcom/e39/ak/e39ibus/app/MainActivity$g0;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$g0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    const-wide/16 v4, 0x1f4

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 24
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->invalidateOptionsMenu()V

    .line 25
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {v1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const v3, 0x7f0902d0

    invoke-interface {v1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    sget-object v3, Lcom/e39/ak/e39ibus/app/m1/a;->e0:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-interface {v1, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 26
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {v1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const v3, 0x7f0902da

    invoke-interface {v1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    invoke-interface {v1, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 27
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v3, 0x7f12029c

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 28
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->M:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-boolean v3, v1, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    if-nez v3, :cond_3

    .line 29
    iput-boolean v0, v1, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    .line 30
    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/h;->j()V

    .line 31
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v1, :cond_3

    .line 32
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->N:Lcom/e39/ak/e39ibus/app/p028/e;

    iput-boolean v0, v1, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    .line 33
    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/e;->n()V

    .line 34
    :cond_3
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/MainActivity;->I:Z

    if-eqz v1, :cond_4

    .line 35
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/MainActivity;->I:Z

    .line 36
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    if-nez v1, :cond_4

    .line 37
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {v1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v1

    const v3, 0x7f090178

    .line 38
    new-instance v4, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {v4}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    invoke-virtual {v1, v3, v4}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/x;->i()I

    .line 39
    :cond_4
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1201df

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/16 v3, 0x400

    if-eqz v1, :cond_6

    .line 40
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v1, v4, :cond_5

    .line 41
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-nez v1, :cond_7

    .line 42
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v3, v3}, Landroid/view/Window;->setFlags(II)V

    goto :goto_2

    .line 43
    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v3, v3}, Landroid/view/Window;->setFlags(II)V

    goto :goto_2

    .line 44
    :cond_6
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/Window;->clearFlags(I)V

    .line 45
    :cond_7
    :goto_2
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1201da

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 46
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_3

    :cond_8
    const/4 v0, -0x1

    .line 47
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 48
    :goto_3
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->B0(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    .line 49
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_5
    return-void
.end method

.method public p(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public q0(Landroid/content/Context;)Z
    .locals 2

    .line 1
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-wide v0, 0x2d5ef04d38230125L    # 3.7970215833448577E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method r0(Landroid/content/SharedPreferences;)V
    .locals 9

    .line 1
    :try_start_0
    new-instance v0, Lcom/e39/ak/e39ibus/app/t2/a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/t2/a;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ef22038230125L    # 3.797896120487914E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3
    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/t2/a;->c(Ljava/io/File;)Z

    const v0, 0x7f120255

    .line 4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef2f538230125L    # 3.798294999313334E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    .line 5
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->V(Ljava/lang/String;)V

    .line 6
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->a0:Ljava/util/Timer;

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/j1;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j1;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->o0:Lcom/e39/ak/e39ibus/app/j1;

    .line 8
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/MainActivity;->p0(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->G:Landroid/content/res/Resources;

    const v0, 0x7f1204d4

    .line 9
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef2f038230125L    # 3.7982856359606245E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->m2:I

    const v0, 0x7f1202ad

    .line 11
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 12
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const v0, 0x7f12017e

    .line 13
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef2f238230125L    # 3.7982893813017083E-90

    .line 14
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    const v0, 0x7f1204c6

    .line 15
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef2ec38230125L    # 3.798278145278457E-90

    .line 16
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M0:Ljava/lang/String;

    const-wide v1, 0x2d5ef2e738230125L    # 3.7982687819257477E-90

    .line 17
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->O4:Z

    const v0, 0x7f1204ce

    .line 18
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2de38230125L    # 3.7982519278908708E-90

    .line 19
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/UsbService;->A:I

    const v0, 0x7f1201a3

    .line 20
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2d838230125L    # 3.7982406918676195E-90

    .line 21
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->u1:I

    if-nez v0, :cond_1

    .line 22
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->v1:Z

    goto :goto_1

    .line 23
    :cond_1
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->v1:Z

    :goto_1
    const v0, 0x7f120297

    .line 24
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2da38230125L    # 3.7982444372087033E-90

    .line 25
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->y2:I

    if-nez v0, :cond_2

    .line 26
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->s1:Z

    goto :goto_2

    .line 27
    :cond_2
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->s1:Z

    :goto_2
    const v0, 0x7f120226

    .line 28
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2d438230125L    # 3.798233201185452E-90

    .line 29
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const v0, 0x7f1202a8

    .line 30
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2d738230125L    # 3.7982388191970776E-90

    .line 31
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->Z1:I

    if-nez v0, :cond_3

    .line 32
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->Y1:Z

    goto :goto_3

    .line 33
    :cond_3
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->Y1:Z

    :goto_3
    const v0, 0x7f1202af

    .line 34
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 35
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->U4:Z

    const v0, 0x7f1204d3

    .line 36
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/k2;->j:Z

    const v0, 0x7f120249

    .line 38
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    const v0, 0x7f1201a6

    .line 40
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2d138230125L    # 3.7982275831738264E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->I4:I

    const v0, 0x7f1201f7

    .line 41
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2d338230125L    # 3.79823132851491E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->J4:I

    const v0, 0x7f1201a5

    .line 42
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v3, 0x7f1201f6

    .line 43
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 44
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->j5:Z

    .line 45
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->i5:Z

    const v0, 0x7f120245

    .line 46
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->l0:Z

    const v0, 0x7f1202a7

    .line 47
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->z5:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const v3, 0x7f1201a0

    .line 48
    :try_start_1
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ef2cd38230125L    # 3.798220092491659E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    sput v4, Lcom/e39/ak/e39ibus/app/o1;->y5:I

    const v4, 0x7f1201de

    .line 49
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ef2cf38230125L    # 3.7982238378327426E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    sput v4, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_4

    :catch_0
    move-exception v4

    .line 50
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->printStackTrace()V

    :goto_4
    const v4, 0x7f1202b0

    .line 51
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 52
    invoke-interface {p1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->W4:Z

    const v4, 0x7f12021a

    .line 53
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 54
    invoke-interface {p1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->v5:Z

    const v4, 0x7f1202a9

    .line 55
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 56
    invoke-interface {p1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->Y4:Z

    const v4, 0x7f1204d2

    .line 57
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ef2c838230125L    # 3.7982107291389495E-90

    .line 58
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    sput-wide v4, Lcom/e39/ak/e39ibus/app/o1;->b0:D

    const v4, 0x7f12029f

    .line 59
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ef2c438230125L    # 3.798203238456782E-90

    .line 60
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    sput-wide v4, Lcom/e39/ak/e39ibus/app/o1;->v2:D

    .line 61
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    .line 62
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 63
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->z5:Z

    const v0, 0x7f120208

    .line 64
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 65
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 66
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const v4, 0x7f1201ee

    if-eqz v0, :cond_4

    const v0, 0x7f1202f4

    .line 67
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const v0, 0x7f12015b

    .line 68
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const v0, 0x7f1200a4

    .line 69
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const v0, 0x7f120154

    .line 70
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    :cond_4
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->g1:Ljava/lang/String;

    const v0, 0x7f1204c3

    .line 74
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 75
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->b2:Z

    const v0, 0x7f1204c4

    .line 76
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 77
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->G3:Z

    const v0, 0x7f1204cd

    .line 78
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->N0:Z

    const v0, 0x7f1204c2

    .line 80
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->V0:Z

    const v0, 0x7f1204c1

    .line 82
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->G4:Z

    .line 84
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->X0:Z

    const v0, 0x7f1204cf

    .line 85
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2c038230125L    # 3.7981957477746145E-90

    .line 86
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->e4:I

    const v0, 0x7f1204d0

    .line 87
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2bf38230125L    # 3.7981938751040726E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->f4:I

    const v0, 0x7f1202ac

    .line 88
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2ba38230125L    # 3.798184511751363E-90

    .line 89
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->l2:Ljava/lang/String;

    const v0, 0x7f1202ab

    .line 90
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2ad38230125L    # 3.798160167034319E-90

    .line 91
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->k2:I

    const v0, 0x7f1202a6

    .line 92
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->W3:Z

    const-wide v3, 0x2d5ef2af38230125L    # 3.7981639123754026E-90

    .line 94
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->P0:Z

    const v0, 0x7f120225

    .line 95
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->c0:Z

    const v0, 0x7f120227

    .line 96
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 97
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->U0:Z

    const v0, 0x7f120228

    .line 98
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 99
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->R3:Z

    const v0, 0x7f1204d1

    .line 100
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef2ab38230125L    # 3.798156421693235E-90

    .line 101
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->d0:Ljava/lang/String;

    const v0, 0x7f1202b3

    .line 102
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef29d38230125L    # 3.7981302043056488E-90

    .line 103
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const v0, 0x7f1202b5

    .line 104
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef29838230125L    # 3.7981208409529394E-90

    .line 105
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->A0:Ljava/lang/String;

    const v0, 0x7f1202b1

    .line 106
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef29438230125L    # 3.798113350270772E-90

    .line 107
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->v0:Ljava/lang/String;

    const v0, 0x7f1202b2

    .line 108
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef29238230125L    # 3.798109604929688E-90

    .line 109
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    const v0, 0x7f1202b4

    .line 110
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef28f38230125L    # 3.7981039869180625E-90

    .line 111
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const v0, 0x7f1201b8

    .line 112
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->U:Z

    .line 114
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->W:Z

    const v0, 0x7f1201b9

    .line 115
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef28838230125L    # 3.7980908782242694E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->h2:I

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->Y:I

    add-int/lit8 v0, v0, 0xf

    .line 116
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->h2:I

    .line 117
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->Y:I

    add-int/lit8 v0, v0, -0xf

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->i2:I

    const v0, 0x7f12023c

    .line 118
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 119
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->i1:Z

    const v0, 0x7f120224

    .line 120
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    const v0, 0x7f120246

    .line 122
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->j1:Z

    const v0, 0x7f12023f

    .line 124
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->k1:Z

    const v0, 0x7f120244

    .line 126
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w5:Z

    const v0, 0x7f1201ba

    .line 127
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->I2:Z

    const v0, 0x7f1201bc

    .line 129
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->t1:Z

    const v0, 0x7f1204bf

    .line 130
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 131
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/f1/a;->a:Z

    const-wide v3, 0x2d5ef28538230125L    # 3.7980852602126437E-90

    .line 132
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    .line 133
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    const v3, 0x7f1201bf

    .line 134
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 135
    :try_start_3
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/e39/ak/e39ibus/app/o1;->c3:Ljava/lang/String;

    const v5, 0x7f1204c0

    .line 136
    invoke-virtual {p0, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1, v6, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v6

    .line 137
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    .line 138
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object v7, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 139
    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    const-wide v7, 0x2d5ef17838230125L    # 3.797581511836879E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-wide v6, 0x2d5ef17538230125L    # 3.797575893825253E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_5

    .line 140
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    const-wide v7, 0x2d5ef16b38230125L    # 3.7975571671198344E-90

    .line 141
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-wide v7, 0x2d5ef16238230125L    # 3.7975403130849576E-90

    .line 142
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 143
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-virtual {p0, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v7, v5, v6}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-wide v5, 0x2d5ef15838230125L    # 3.797521586379539E-90

    .line 144
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/ClassCastException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_5

    :catch_1
    move-exception v5

    .line 145
    :try_start_4
    invoke-virtual {v5}, Ljava/lang/ClassCastException;->printStackTrace()V

    .line 146
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5ef14b38230125L    # 3.7974972416624944E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->c3:Ljava/lang/String;

    .line 147
    :cond_5
    :goto_5
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->c3:Ljava/lang/String;

    const-wide v5, 0x2d5ef14a38230125L    # 3.7974953689919525E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 148
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    const v3, 0x7f1204bd

    .line 149
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef14438230125L    # 3.7974841329687012E-90

    .line 150
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    .line 151
    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->c3:Ljava/lang/String;

    const-wide v4, 0x2d5ef14638230125L    # 3.797487878309785E-90

    .line 152
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 153
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    goto :goto_6

    .line 154
    :cond_7
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    :goto_6
    const-wide v4, 0x2d5ef13838230125L    # 3.7974616609221987E-90

    .line 155
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 156
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    goto :goto_7

    .line 157
    :cond_8
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    :goto_7
    const-wide v4, 0x2d5ef13338230125L    # 3.7974522975694893E-90

    .line 158
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 159
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    goto :goto_8

    .line 160
    :cond_9
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    :goto_8
    const-wide v4, 0x2d5ef12f38230125L    # 3.797444806887322E-90

    .line 161
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 162
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    goto :goto_9

    .line 163
    :cond_a
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    .line 164
    :goto_9
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->d3:Z

    if-nez v3, :cond_c

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->i3:Z

    if-nez v3, :cond_c

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->e3:Z

    if-nez v3, :cond_c

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->j3:Z

    if-eqz v3, :cond_b

    goto :goto_a

    .line 165
    :cond_b
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e()V

    goto :goto_b

    .line 166
    :cond_c
    :goto_a
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1$n;->d:Z

    if-nez v3, :cond_d

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->L0:I

    sget v4, Lcom/e39/ak/e39ibus/app/o1;->H2:I

    if-lt v3, v4, :cond_d

    .line 167
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f()V

    :cond_d
    :goto_b
    const v3, 0x7f12017c

    .line 168
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->Z:Z

    const v3, 0x7f1201c8

    .line 169
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1e

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    const v3, 0x7f1201dc

    .line 170
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef12738230125L    # 3.797429825522987E-90

    .line 171
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/k1;->b:F

    const v3, 0x7f12020f

    .line 172
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_e

    const v3, 0x3f99999a    # 1.2f

    .line 173
    sput v3, Lcom/e39/ak/e39ibus/app/k1;->c:F

    goto :goto_c

    .line 174
    :cond_e
    sput v4, Lcom/e39/ak/e39ibus/app/k1;->c:F

    :goto_c
    const v3, 0x7f12021c

    .line 175
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5ef12138230125L    # 3.7974185894997356E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/k1;->d:F

    const v3, 0x7f12029e

    .line 176
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5ef11d38230125L    # 3.797411098817568E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/k1;->e:F

    const v3, 0x7f12021b

    .line 177
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const v5, 0x3f866666    # 1.05f

    if-eqz v3, :cond_f

    .line 178
    sput v5, Lcom/e39/ak/e39ibus/app/k1;->f:F

    goto :goto_d

    .line 179
    :cond_f
    sput v4, Lcom/e39/ak/e39ibus/app/k1;->f:F

    :goto_d
    const v3, 0x7f1201e8

    .line 180
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 181
    sput v5, Lcom/e39/ak/e39ibus/app/k1;->g:F

    goto :goto_e

    .line 182
    :cond_10
    sput v4, Lcom/e39/ak/e39ibus/app/k1;->g:F

    :goto_e
    const v3, 0x7f120219

    .line 183
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef11838230125L    # 3.7974017354648587E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->m0:Ljava/lang/String;

    const v3, 0x7f120230

    .line 184
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef11338230125L    # 3.7973923721121493E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/j2/a;->n0:I

    const v3, 0x7f12022c

    .line 185
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/q2;->p:Z

    const v3, 0x7f120195

    .line 186
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef10d38230125L    # 3.797381136088898E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    sput-wide v3, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const v3, 0x7f1201db

    .line 187
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef10838230125L    # 3.7973717727361886E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    sput-wide v3, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const v3, 0x7f120170

    .line 188
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef10738230125L    # 3.7973699000656468E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    sput-wide v3, Lcom/e39/ak/e39ibus/app/q2;->l:D

    const v3, 0x7f120237

    .line 189
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef10338230125L    # 3.7973624093834792E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    sput-wide v3, Lcom/e39/ak/e39ibus/app/q2;->n:D

    const v3, 0x7f1201d3

    .line 190
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1f938230125L    # 3.797823086336781E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    sput-wide v3, Lcom/e39/ak/e39ibus/app/q2;->o:D

    const v3, 0x7f120196

    .line 191
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1f438230125L    # 3.7978137229840716E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const v3, 0x7f120201

    .line 192
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1f338230125L    # 3.7978118503135297E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    const v3, 0x7f1201d4

    .line 193
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1ef38230125L    # 3.797804359631362E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/j2/a;->E0:I

    const v3, 0x7f120232

    .line 194
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1ea38230125L    # 3.797794996278653E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/j2/a;->G0:I

    const v3, 0x7f12024a

    .line 195
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1e138230125L    # 3.797778142243776E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    const v3, 0x7f120252

    .line 196
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1e338230125L    # 3.7977818875848597E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->O5:I

    const v3, 0x7f12021e

    .line 197
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1dd38230125L    # 3.7977706515616084E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    const v3, 0x7f1201ea

    .line 198
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/q2;->q:Z

    const v3, 0x7f1202a3

    .line 199
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->F0:Z

    const v3, 0x7f1201ff

    .line 200
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 201
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    const v3, 0x7f120239

    .line 202
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A5:Z

    const v3, 0x7f1201d5

    .line 203
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/m1/a;->e0:Ljava/lang/Boolean;

    const v3, 0x7f12017f

    .line 204
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->R0:Z

    const v3, 0x7f12022b

    .line 205
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->m1:Z

    const v3, 0x7f1201f0

    .line 206
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->B5:Z

    const v3, 0x7f1201d8

    .line 207
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef1db38230125L    # 3.7977669062205247E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->o0:Ljava/lang/String;

    const v3, 0x7f120295

    .line 208
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x3e8

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->c2:I

    const v3, 0x7f1201f1

    .line 209
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1f4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->T:I

    const v3, 0x7f12019f

    .line 210
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->d2:I

    const/16 v3, 0x17

    const/4 v4, 0x2

    new-array v4, v4, [I

    aput v3, v4, v1

    const/16 v3, 0x64

    aput v3, v4, v2

    .line 211
    const-class v5, Z

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[Z

    sput-object v4, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    new-array v3, v3, [I

    .line 212
    sput-object v3, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    const-wide v3, 0x2d5ef1d038230125L    # 3.797746306844564E-90

    .line 213
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->Y2:Z

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5ef1ca38230125L    # 3.7977350708213127E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ef1b638230125L    # 3.797697617410475E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->Z2:I

    const v3, 0x7f120235

    .line 215
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    const v3, 0x7f120234

    .line 216
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xa

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    const v3, 0x7f1201d7

    .line 217
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/f1/a;->t:Z

    const v3, 0x7f120181

    .line 218
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xbb8

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/o1;->O1:I

    const v3, 0x7f1201c7

    .line 219
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    invoke-interface {p1, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/e39/ak/e39ibus/app/f1/a;->s:I

    const v3, 0x7f1201be

    .line 220
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->D5:Ljava/lang/String;

    const v3, 0x7f12020a

    .line 221
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->Q2:Z

    const v3, 0x7f1201b6

    .line 222
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->r2:Ljava/lang/String;

    const v3, 0x7f120200

    .line 223
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->t2:Z

    const v3, 0x7f120192

    .line 224
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->s2:Ljava/lang/String;

    const-wide v5, 0x2d5ef1ac38230125L    # 3.7976788907050564E-90

    .line 225
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-wide v5, 0x2d5ef1a938230125L    # 3.797673272693431E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_11

    .line 226
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-wide v5, 0x2d5ef19f38230125L    # 3.797654545988012E-90

    .line 227
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 228
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-wide v5, 0x2d5ef19938230125L    # 3.7976433099647608E-90

    .line 229
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->s2:Ljava/lang/String;

    :cond_11
    const v0, 0x7f1201dd

    .line 230
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5ef19538230125L    # 3.7976358192825933E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->y0:Ljava/lang/String;

    .line 231
    invoke-virtual {p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const v3, 0x7f12028f

    .line 232
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x3c

    invoke-interface {p1, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iget v5, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int v3, v3, v5

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    div-int/2addr v3, v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    int-to-double v5, v3

    const-wide/high16 v7, 0x4004000000000000L    # 2.5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v7

    double-to-int v0, v5

    :try_start_5
    sput v0, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    const v0, 0x7f120247

    .line 233
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->l1:Z

    const v0, 0x7f1201a1

    .line 234
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->c5:I

    const v0, 0x7f120236

    .line 235
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->y:Z

    const v0, 0x7f120238

    .line 236
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->P5:Z

    const v0, 0x7f120187

    .line 237
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/k2;->i:Z

    const v0, 0x7f120248

    .line 238
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->R0:Z

    const v0, 0x7f12021f

    .line 239
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->N4:Z

    const v0, 0x7f120253

    .line 240
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->C5:Z

    const v0, 0x7f1202a1

    .line 241
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->X4:Z

    const v0, 0x7f120251

    .line 242
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->a5:Z

    const v0, 0x7f120293

    .line 243
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef19738230125L    # 3.797639564623677E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ef19338230125L    # 3.7976320739415095E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->Q0:Z

    .line 244
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef18f38230125L    # 3.797624583259342E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef18b38230125L    # 3.7976170925771745E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const v0, 0x7f120292

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_f

    :cond_12
    const/4 v0, 0x0

    :goto_f
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->O0:Z

    const v0, 0x7f120291

    .line 245
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->P0:Z

    const v0, 0x7f1201d2

    .line 246
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->Z4:Z

    const v0, 0x7f120241

    .line 247
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->x5:Z

    const v0, 0x7f1204c5

    .line 248
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->H3:Z

    const v0, 0x7f1201a2

    .line 249
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->b5:Z

    const v0, 0x7f120221

    .line 250
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->M4:Z

    const v0, 0x7f120207

    .line 251
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef18238230125L    # 3.7976002385422976E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->j2:I

    const v0, 0x7f1201d1

    .line 252
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->O0:Z

    const v0, 0x7f1201d6

    .line 253
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->m5:Z

    const v0, 0x7f1201eb

    .line 254
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->f3:Z

    const/16 v0, 0x6e

    .line 255
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v4, 0x2d5ef07c38230125L    # 3.797109598860326E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    const/16 v0, 0x46

    :cond_13
    const v3, 0x7f1201ed

    .line 256
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->h3:I

    const v0, 0x7f120242

    .line 257
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/k2;->l:Z

    const v0, 0x7f120204

    .line 258
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef07838230125L    # 3.7971021081781584E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/q2;->a:I

    const-wide v3, 0x2d5ef07438230125L    # 3.797094617495991E-90

    .line 259
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 260
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    .line 261
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->K(Z)V

    :cond_14
    const-wide v0, 0x2d5ef07338230125L    # 3.797092744825449E-90

    .line 262
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const v1, 0x3f0ccccd    # 0.55f

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->f0:F

    const-wide v0, 0x2d5ef06738230125L    # 3.7970702727789465E-90

    .line 263
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const v1, 0x3e19999a    # 0.15f

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/o1;->g0:F

    const-wide v0, 0x2d5ef05b38230125L    # 3.797047800732444E-90

    .line 264
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/e39/ak/e39ibus/app/k2;->h:Z

    const v0, 0x7f12020c

    .line 265
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->V4:Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_10

    :catch_2
    move-exception p1

    .line 266
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 267
    new-instance p1, Lcom/e39/ak/e39ibus/app/MainActivity$o;

    invoke-direct {p1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$o;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_10
    return-void
.end method

.method public s0()V
    .locals 4

    .line 1
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    const-wide v1, 0x2d5ee83938230125L    # 3.7931489006642563E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w5:Z

    if-eqz v0, :cond_2

    .line 2
    :cond_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->A:Landroid/location/LocationManager;

    if-nez v0, :cond_1

    const-wide v0, 0x2d5ee83038230125L    # 3.7931320466293794E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->A:Landroid/location/LocationManager;
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :cond_1
    const/4 v0, 0x1

    .line 4
    :try_start_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->A:Landroid/location/LocationManager;

    const-wide v2, 0x2d5ee82b38230125L    # 3.79312268327667E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    :catch_0
    nop

    :goto_0
    if-nez v0, :cond_2

    .line 5
    :try_start_2
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const-wide v1, 0x2d5ee82738230125L    # 3.7931151925945025E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-nez v0, :cond_2

    .line 6
    :try_start_3
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$c0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$c0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_1
    move-exception v0

    .line 7
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    :cond_2
    :goto_1
    return-void
.end method

.method public sendViewToBack(Landroid/view/View;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 3
    invoke-virtual {v0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public u0(Ljava/lang/String;)V
    .locals 2

    const-wide v0, 0x2d5ee85c38230125L    # 3.793214444133222E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity$b0;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public v0()V
    .locals 4

    .line 1
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v1, 0x7f120231

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef0d438230125L    # 3.797274393868011E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef0d638230125L    # 3.797278139209095E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f090178

    .line 3
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->g0:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public y0()V
    .locals 15

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v1, 0x7f120255

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef0b438230125L    # 3.797214468410671E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-wide v8, 0x2d5ef0a938230125L    # 3.7971938690347103E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_1
    const-wide v8, 0x2d5ef0b338230125L    # 3.797212595740129E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-wide v8, 0x2d5ef09e38230125L    # 3.7971732696587497E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_3
    const-wide v8, 0x2d5ef0a338230125L    # 3.797182633011459E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_4
    const-wide v8, 0x2d5ef0a738230125L    # 3.7971901236936266E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_5
    const-wide v8, 0x2d5ef09438230125L    # 3.797154542953331E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const v1, 0x7f060033

    const v8, 0x7f0600e4

    if-eqz v0, :cond_6

    if-eq v0, v7, :cond_5

    if-eq v0, v5, :cond_4

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_2

    if-eq v0, v2, :cond_1

    goto :goto_2

    :cond_1
    const v1, 0x7f0600e5

    goto :goto_2

    :cond_2
    const v1, 0x7f060067

    goto :goto_2

    :cond_3
    const v1, 0x7f060023

    goto :goto_2

    :cond_4
    const v1, 0x7f0600d0

    goto :goto_2

    :cond_5
    const v1, 0x7f0600e4

    goto :goto_2

    :cond_6
    const v8, 0x7f060022

    .line 3
    :goto_2
    invoke-static {p0, v8}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v0

    .line 4
    invoke-static {p0, v1}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v1

    .line 5
    new-instance v8, Landroid/content/res/ColorStateList;

    new-array v9, v2, [[I

    new-array v10, v7, [I

    const v11, 0x10100a0

    aput v11, v10, v6

    aput-object v10, v9, v6

    new-array v10, v7, [I

    const v12, 0x101009e

    aput v12, v10, v6

    aput-object v10, v9, v7

    new-array v10, v7, [I

    const v13, 0x10100a7

    aput v13, v10, v6

    aput-object v10, v9, v5

    new-array v10, v7, [I

    const v14, 0x101009c

    aput v14, v10, v6

    aput-object v10, v9, v4

    new-array v10, v7, [I

    aput v13, v10, v6

    aput-object v10, v9, v3

    new-array v10, v2, [I

    aput v0, v10, v6

    aput v0, v10, v7

    aput v0, v10, v5

    aput v0, v10, v4

    aput v0, v10, v3

    invoke-direct {v8, v9, v10}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 6
    new-instance v0, Landroid/content/res/ColorStateList;

    new-array v9, v2, [[I

    new-array v10, v7, [I

    aput v11, v10, v6

    aput-object v10, v9, v6

    new-array v10, v7, [I

    aput v12, v10, v6

    aput-object v10, v9, v7

    new-array v10, v7, [I

    aput v13, v10, v6

    aput-object v10, v9, v5

    new-array v10, v7, [I

    aput v14, v10, v6

    aput-object v10, v9, v4

    new-array v10, v7, [I

    aput v13, v10, v6

    aput-object v10, v9, v3

    new-array v2, v2, [I

    aput v1, v2, v6

    aput v1, v2, v7

    aput v1, v2, v5

    aput v1, v2, v4

    aput v1, v2, v3

    invoke-direct {v0, v9, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {v1, v8}, Lcom/google/android/material/navigation/NavigationView;->setItemTextColor(Landroid/content/res/ColorStateList;)V

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {v1, v0}, Lcom/google/android/material/navigation/NavigationView;->setItemIconTintList(Landroid/content/res/ColorStateList;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x625eaf6c -> :sswitch_5
        0x14071 -> :sswitch_4
        0x1fa47a -> :sswitch_3
        0x41ddee3 -> :sswitch_2
        0x46044f6 -> :sswitch_1
        0x4fadc09 -> :sswitch_0
    .end sparse-switch
.end method

.method z0(Ljava/lang/String;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f090196

    .line 2
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/e;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x7f0c002d

    .line 3
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090466

    .line 4
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 5
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    new-instance p1, Landroid/widget/Toast;

    invoke-direct {p1, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    const/4 v2, 0x0

    const/16 v3, 0x96

    .line 7
    invoke-virtual {p1, v1, v2, v3}, Landroid/widget/Toast;->setGravity(III)V

    const/4 v1, 0x1

    .line 8
    invoke-virtual {p1, v1}, Landroid/widget/Toast;->setDuration(I)V

    .line 9
    invoke-virtual {p1, v0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 10
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

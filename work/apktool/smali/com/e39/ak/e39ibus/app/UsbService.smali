.class public Lcom/e39/ak/e39ibus/app/UsbService;
.super Landroid/app/Service;
.source "UsbService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/UsbService$g;,
        Lcom/e39/ak/e39ibus/app/UsbService$i;,
        Lcom/e39/ak/e39ibus/app/UsbService$h;,
        Lcom/e39/ak/e39ibus/app/UsbService$j;,
        Lcom/e39/ak/e39ibus/app/UsbService$k;
    }
.end annotation


# static fields
.field static A:I

.field static B:Ljava/lang/String;

.field static C:Z

.field static D:B

.field static E:B

.field static F:I

.field static G:I

.field static H:Landroid/os/Handler;

.field static I:[B

.field static J:J

.field static K:J

.field static L:I

.field static M:J

.field static N:I

.field static O:Ljava/util/concurrent/atomic/AtomicBoolean;

.field static P:[B

.field static Q:Z

.field private static R:I

.field private static S:Landroid/os/Handler;

.field public static T:Z

.field public static final b:Ljava/lang/String;

.field public static final c:Ljava/lang/String;

.field public static final d:Ljava/lang/String;

.field public static final e:Ljava/lang/String;

.field public static final f:Ljava/lang/String;

.field public static final g:Ljava/lang/String;

.field public static final h:Ljava/lang/String;

.field public static final i:Ljava/lang/String;

.field public static final j:Ljava/lang/String;

.field public static final k:Ljava/lang/String;

.field public static final l:Ljava/lang/String;

.field public static final m:Ljava/lang/String;

.field public static final n:Ljava/lang/String;

.field public static final o:Ljava/lang/String;

.field public static final p:Ljava/lang/String;

.field public static final q:Ljava/lang/String;

.field protected static final r:[C

.field private static final s:Ljava/lang/String;

.field public static t:Z

.field public static u:Z

.field public static v:J

.field public static w:Z

.field public static x:Lcom/e39/ak/e39ibus/app/d3/b/i;

.field static y:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static z:J


# instance fields
.field A0:Lcom/e39/ak/e39ibus/app/u0;

.field B0:Z

.field C0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/hardware/usb/UsbDevice;",
            ">;"
        }
    .end annotation
.end field

.field U:J

.field V:Lcom/e39/ak/e39ibus/app/UsbService$k;

.field public W:Landroid/os/Handler;

.field X:Lcom/e39/ak/e39ibus/app/d1;

.field Y:Lcom/e39/ak/e39ibus/app/p1;

.field Z:Lcom/e39/ak/e39ibus/app/UsbService$h;

.field a0:Lcom/e39/ak/e39ibus/app/d2;

.field b0:Lcom/e39/ak/e39ibus/app/h1;

.field c0:Lcom/e39/ak/e39ibus/app/s2;

.field d0:Lcom/e39/ak/e39ibus/app/c3;

.field e0:Lcom/e39/ak/e39ibus/app/q1;

.field f0:Landroid/content/SharedPreferences;

.field g0:Lcom/e39/ak/e39ibus/app/x1;

.field h0:I

.field i0:Z

.field j0:Lcom/e39/ak/e39ibus/app/e1;

.field k0:Ljava/lang/Thread;

.field l0:Z

.field m0:J

.field n0:Ljava/util/Timer;

.field o0:Ljava/util/TimerTask;

.field private p0:Landroid/os/IBinder;

.field private q0:Landroid/content/Context;

.field private r0:Lcom/e39/ak/e39ibus/app/f3/b;

.field private s0:Lcom/e39/ak/e39ibus/app/g3/a;

.field private t0:Landroid/hardware/usb/UsbManager;

.field private u0:Landroid/hardware/usb/UsbDevice;

.field private v0:Landroid/hardware/usb/UsbDeviceConnection;

.field private final w0:Landroid/content/BroadcastReceiver;

.field private x0:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

.field private y0:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

.field private z0:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-wide v0, 0x2d5e61fa38230125L    # 3.7287908321515736E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->b:Ljava/lang/String;

    const-wide v0, 0x2d5e61c338230125L    # 3.7286878352717703E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->c:Ljava/lang/String;

    const-wide v0, 0x2d5e618538230125L    # 3.728571729698174E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->d:Ljava/lang/String;

    const-wide v0, 0x2d5e605538230125L    # 3.7280024378534434E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->e:Ljava/lang/String;

    const-wide v0, 0x2d5e602538230125L    # 3.7279125496674333E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->f:Ljava/lang/String;

    const-wide v0, 0x2d5e60f138230125L    # 3.728294574457976E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->g:Ljava/lang/String;

    const-wide v0, 0x2d5e60c838230125L    # 3.7282177949657592E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->h:Ljava/lang/String;

    const-wide v0, 0x2d5e609e38230125L    # 3.7281391428030004E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->i:Ljava/lang/String;

    const-wide v0, 0x2d5e676d38230125L    # 3.731403207557492E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->j:Ljava/lang/String;

    const-wide v0, 0x2d5e674638230125L    # 3.7313301734063586E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->k:Ljava/lang/String;

    const-wide v0, 0x2d5e671838230125L    # 3.7312440305614323E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->l:Ljava/lang/String;

    const-wide v0, 0x2d5e67e338230125L    # 3.7316241826814333E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->m:Ljava/lang/String;

    const-wide v0, 0x2d5e67a238230125L    # 3.7315024590962113E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->n:Ljava/lang/String;

    const-wide v0, 0x2d5e666f38230125L    # 3.730927549239855E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->o:Ljava/lang/String;

    const-wide v0, 0x2d5e662138230125L    # 3.7307814809375887E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->p:Ljava/lang/String;

    const-wide v0, 0x2d5e66db38230125L    # 3.7311297976583778E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->q:Ljava/lang/String;

    const-wide v0, 0x2d5e66b638230125L    # 3.7310605088483283E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->s:Ljava/lang/String;

    const-wide v0, 0x2d5e668c38230125L    # 3.7309818566855695E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->r:[C

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->t:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    .line 4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    const-wide/16 v1, 0xa

    .line 5
    sput-wide v1, Lcom/e39/ak/e39ibus/app/UsbService;->z:J

    const/4 v1, 0x1

    .line 6
    sput v1, Lcom/e39/ak/e39ibus/app/UsbService;->A:I

    const-wide v1, 0x2d5e657f38230125L    # 3.7304781083098046E-90

    .line 7
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->B:Ljava/lang/String;

    .line 8
    sput-byte v0, Lcom/e39/ak/e39ibus/app/UsbService;->D:B

    .line 9
    sput-byte v0, Lcom/e39/ak/e39ibus/app/UsbService;->E:B

    .line 10
    sput v0, Lcom/e39/ak/e39ibus/app/UsbService;->F:I

    .line 11
    sput v0, Lcom/e39/ak/e39ibus/app/UsbService;->G:I

    new-array v1, v0, [B

    .line 12
    sput-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->I:[B

    const-wide/16 v1, 0x0

    .line 13
    sput-wide v1, Lcom/e39/ak/e39ibus/app/UsbService;->K:J

    .line 14
    sput v0, Lcom/e39/ak/e39ibus/app/UsbService;->L:I

    .line 15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/e39/ak/e39ibus/app/UsbService;->M:J

    const/16 v1, 0x64

    .line 16
    sput v1, Lcom/e39/ak/e39ibus/app/UsbService;->N:I

    new-array v1, v0, [B

    .line 17
    sput-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->P:[B

    .line 18
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->Q:Z

    const/16 v1, 0x2580

    .line 19
    sput v1, Lcom/e39/ak/e39ibus/app/UsbService;->R:I

    .line 20
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->T:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->U:J

    .line 3
    new-instance v2, Lcom/e39/ak/e39ibus/app/UsbService$k;

    const-wide v3, 0x2d5e5dd938230125L    # 3.7268114193888097E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x2

    invoke-direct {v2, p0, v3, v4}, Lcom/e39/ak/e39ibus/app/UsbService$k;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;I)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->V:Lcom/e39/ak/e39ibus/app/UsbService$k;

    .line 4
    new-instance v2, Lcom/e39/ak/e39ibus/app/UsbService$h;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/UsbService$h;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Z:Lcom/e39/ak/e39ibus/app/UsbService$h;

    const/16 v2, 0xa

    .line 5
    iput v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->h0:I

    const/4 v2, 0x0

    .line 6
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    .line 7
    new-instance v3, Ljava/lang/Thread;

    invoke-direct {v3}, Ljava/lang/Thread;-><init>()V

    iput-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService;->k0:Ljava/lang/Thread;

    .line 8
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->l0:Z

    .line 9
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->m0:J

    .line 10
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->n0:Ljava/util/Timer;

    .line 11
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/UsbService$a;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->o0:Ljava/util/TimerTask;

    .line 12
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$i;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/UsbService$i;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->p0:Landroid/os/IBinder;

    .line 13
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/UsbService$b;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->w0:Landroid/content/BroadcastReceiver;

    .line 14
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/UsbService$c;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->x0:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

    .line 15
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$d;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/UsbService$d;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->y0:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    const/4 v0, 0x1

    .line 16
    iput v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->z0:I

    .line 17
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->B0:Z

    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/UsbService;Landroid/hardware/usb/UsbDeviceConnection;)Landroid/hardware/usb/UsbDeviceConnection;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->v0:Landroid/hardware/usb/UsbDeviceConnection;

    return-object p1
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbDevice;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    return-object p0
.end method

.method static synthetic c(Lcom/e39/ak/e39ibus/app/UsbService;Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDevice;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    return-object p1
.end method

.method static synthetic d(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/hardware/usb/UsbManager;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->t0:Landroid/hardware/usb/UsbManager;

    return-object p0
.end method

.method static synthetic e()Landroid/os/Handler;
    .locals 1

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic f(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 0

    .line 1
    sput-object p0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic g(Lcom/e39/ak/e39ibus/app/UsbService;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/UsbService;->n()V

    return-void
.end method

.method static synthetic h(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;)Landroid/app/Notification;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->o(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method static synthetic i(Lcom/e39/ak/e39ibus/app/UsbService;)Landroid/content/Context;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic j(Lcom/e39/ak/e39ibus/app/UsbService;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/UsbService;->q()V

    return-void
.end method

.method public static k([B)Ljava/lang/String;
    .locals 6

    .line 1
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 2
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 3
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    mul-int/lit8 v3, v1, 0x2

    .line 4
    sget-object v4, Lcom/e39/ak/e39ibus/app/UsbService;->r:[C

    ushr-int/lit8 v5, v2, 0x4

    aget-char v5, v4, v5

    aput-char v5, v0, v3

    add-int/lit8 v3, v3, 0x1

    and-int/lit8 v2, v2, 0xf

    .line 5
    aget-char v2, v4, v2

    aput-char v2, v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 6
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static l(BB)B
    .locals 0

    xor-int/2addr p0, p1

    int-to-byte p0, p0

    return p0
.end method

.method private n()V
    .locals 16

    move-object/from16 v1, p0

    .line 1
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const v2, 0x7f1201e1

    invoke-virtual {v1, v2}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_f

    const/4 v2, 0x1

    .line 2
    iput-boolean v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    .line 3
    :try_start_0
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/UsbService;->t0:Landroid/hardware/usb/UsbManager;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v4

    const v5, 0x7f12031b

    if-nez v4, :cond_d

    .line 5
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v1, Lcom/e39/ak/e39ibus/app/UsbService;->C0:Ljava/util/ArrayList;

    .line 6
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/UsbService;->B0:Z

    .line 7
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 8
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v7

    const/16 v8, 0x1a86

    if-ne v7, v8, :cond_0

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v7

    const/16 v8, 0x7523

    if-ne v7, v8, :cond_0

    const-wide v7, 0x2d5e5cfb38230125L    # 3.726395686528513E-90

    .line 9
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5e5cec38230125L    # 3.726367596470385E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/UsbService;->C0:Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 11
    :cond_1
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/UsbService;->C0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-le v4, v2, :cond_2

    .line 12
    iput-boolean v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->B0:Z

    .line 13
    :cond_2
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 14
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/usb/UsbDevice;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    .line 15
    invoke-virtual {v6}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v6

    .line 16
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v7

    .line 17
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v8}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 18
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const v10, 0x7f12029a

    invoke-virtual {v1, v10}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2d5e5ce638230125L    # 3.7263563604471336E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v9, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x2d5e5cdb38230125L    # 3.726335761071173E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x2d5e5cd538230125L    # 3.7263245250479217E-90

    .line 19
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-static {v9}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide v11, 0x2d5e5ccc38230125L    # 3.726307671013045E-90

    .line 20
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v13, 0x2d5e5cc638230125L    # 3.7262964349897936E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v13, 0x2d5e5cc338230125L    # 3.726290816978168E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v13, 0x2d5e5cbc38230125L    # 3.726277708284375E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v13, 0x2d5e5cb938230125L    # 3.726272090272749E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    array-length v11, v9

    const/4 v12, 0x3

    const/4 v13, 0x2

    if-ne v11, v12, :cond_3

    .line 22
    aget-object v11, v9, v2

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 23
    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const v14, 0x7f1201f2

    invoke-virtual {v1, v14}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v12, v14, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_5

    .line 24
    aget-object v12, v9, v13

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    goto :goto_3

    .line 25
    :cond_3
    array-length v11, v9

    if-ne v11, v13, :cond_4

    .line 26
    aget-object v11, v9, v2

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    goto :goto_2

    :cond_4
    move v11, v7

    :cond_5
    :goto_2
    move v12, v8

    .line 27
    :goto_3
    aget-object v14, v9, v3

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    .line 28
    iget-object v15, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    invoke-static {v15}, Lcom/e39/ak/e39ibus/app/d3/b/i;->n(Landroid/hardware/usb/UsbDevice;)Z

    move-result v15

    const/4 v3, 0x0

    if-eqz v15, :cond_9

    if-ne v11, v7, :cond_6

    if-ne v14, v6, :cond_6

    if-eq v12, v8, :cond_7

    :cond_6
    const/16 v6, 0x10c4

    if-ne v14, v6, :cond_9

    const v6, 0xea60

    if-ne v11, v6, :cond_9

    if-ne v12, v8, :cond_9

    array-length v6, v9

    if-ne v6, v13, :cond_9

    .line 29
    :cond_7
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v1, v10}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5e5cbb38230125L    # 3.726275835613833E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5e5cb538230125L    # 3.7262645995905816E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 30
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/UsbService;->t0:Landroid/hardware/usb/UsbManager;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v0, v6}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v0, :cond_8

    .line 31
    :try_start_1
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/UsbService;->t0:Landroid/hardware/usb/UsbManager;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v0, v6}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v0

    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/UsbService;->v0:Landroid/hardware/usb/UsbDeviceConnection;

    .line 32
    new-instance v0, Lcom/e39/ak/e39ibus/app/UsbService$g;

    invoke-direct {v0, v1, v3}, Lcom/e39/ak/e39ibus/app/UsbService$g;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;Lcom/e39/ak/e39ibus/app/UsbService$a;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    .line 33
    :goto_4
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5

    .line 34
    :cond_8
    invoke-direct/range {p0 .. p0}, Lcom/e39/ak/e39ibus/app/UsbService;->q()V

    :goto_5
    const/4 v0, 0x0

    goto :goto_6

    .line 35
    :cond_9
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/d3/b/i;->n(Landroid/hardware/usb/UsbDevice;)Z

    move-result v6

    if-eqz v6, :cond_a

    const/4 v4, 0x1

    .line 36
    :cond_a
    iput-object v3, v1, Lcom/e39/ak/e39ibus/app/UsbService;->v0:Landroid/hardware/usb/UsbDeviceConnection;

    .line 37
    iput-object v3, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    const/4 v3, 0x0

    goto/16 :goto_1

    :cond_b
    const/4 v0, 0x1

    :goto_6
    if-eqz v0, :cond_e

    .line 38
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-nez v0, :cond_e

    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    if-nez v0, :cond_e

    .line 39
    invoke-virtual {v1, v5}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V

    .line 40
    new-instance v0, Landroid/content/Intent;

    const-wide v5, 0x2d5e5cb738230125L    # 3.7262683449316654E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz v4, :cond_c

    const-wide v3, 0x2d5e5c8e38230125L    # 3.7261915654394484E-90

    .line 41
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 42
    :cond_c
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    invoke-static {v2}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v2

    invoke-virtual {v2, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto :goto_8

    .line 43
    :cond_d
    invoke-virtual {v1, v5}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V

    .line 44
    new-instance v0, Landroid/content/Intent;

    const-wide v2, 0x2d5e637e38230125L    # 3.729517428321822E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 45
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    invoke-static {v2}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v2

    invoke-virtual {v2, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_8

    :catch_2
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    .line 46
    :goto_7
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_e
    :goto_8
    const/4 v2, 0x0

    .line 47
    iput-boolean v2, v1, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    goto :goto_9

    .line 48
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f120135

    invoke-virtual {v1, v2}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e635138230125L    # 3.7294331581474373E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V

    :goto_9
    return-void
.end method

.method private o(Ljava/lang/String;)Landroid/app/Notification;
    .locals 7

    .line 1
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    const-class v2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const v2, 0x7f120493

    const/high16 v3, 0x7f0e0000

    const v4, 0x7f080227

    const/4 v5, 0x0

    const/16 v6, 0x1f

    if-lt v1, v6, :cond_0

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    const/high16 v6, 0xc000000

    invoke-static {v1, v5, v0, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 4
    new-instance v1, Landroid/app/Notification$Builder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/MyApplication;->b:Ljava/lang/String;

    invoke-direct {v1, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 5
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    .line 6
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {v4, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    .line 7
    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 8
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 9
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 10
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 11
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1

    .line 12
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    const/high16 v6, 0x8000000

    invoke-static {v1, v5, v0, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 13
    new-instance v1, Landroid/app/Notification$Builder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/MyApplication;->b:Ljava/lang/String;

    invoke-direct {v1, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 14
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    .line 15
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {v4, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    .line 16
    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 17
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 18
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 19
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private static p(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1a
    .end annotation

    const v0, 0x7f120493

    .line 1
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e5dcd38230125L    # 3.726788947342307E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e5dc938230125L    # 3.7267814566601397E-90

    .line 3
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 4
    invoke-virtual {p0, p1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-nez v2, :cond_0

    .line 5
    new-instance v2, Landroid/app/NotificationChannel;

    invoke-direct {v2, p1, v0, p2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 6
    invoke-virtual {v2, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 7
    invoke-virtual {p0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method private q()V
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e613e38230125L    # 3.7284387700897007E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->t0:Landroid/hardware/usb/UsbManager;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1, v2, v0}, Landroid/hardware/usb/UsbManager;->requestPermission(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public static s(Z)V
    .locals 1

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-interface {v0, p0}, Lcom/e39/ak/e39ibus/app/d3/b/j;->b(Z)V

    .line 3
    sget-object p0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private t()V
    .locals 5

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5e635338230125L    # 3.729436903488521E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e632938230125L    # 3.7293582513257623E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e63f938230125L    # 3.7297477667984726E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e63c938230125L    # 3.7296578786124626E-90

    .line 5
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e63a238230125L    # 3.7295848444613294E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e627438230125L    # 3.7290192979576825E-90

    .line 7
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e624a38230125L    # 3.7289406457949237E-90

    .line 8
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e621938230125L    # 3.7288488849383717E-90

    .line 9
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e62ed38230125L    # 3.7292458910932496E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e62c538230125L    # 3.7291709842715746E-90

    .line 11
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 12
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->w0:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/app/Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->a0:Lcom/e39/ak/e39ibus/app/d2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/d2;->c()Landroid/content/IntentFilter;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 14
    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->c0:Lcom/e39/ak/e39ibus/app/s2;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/s2;->c()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 15
    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->d0:Lcom/e39/ak/e39ibus/app/c3;

    new-instance v2, Landroid/content/IntentFilter;

    const-wide v3, 0x2d5e62a538230125L    # 3.7291110588142345E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->b0:Lcom/e39/ak/e39ibus/app/h1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/h1;->b()Landroid/content/IntentFilter;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 17
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5e616f38230125L    # 3.7285305309462527E-90

    .line 18
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e615038230125L    # 3.7284724781594545E-90

    .line 19
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 20
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->e0:Lcom/e39/ak/e39ibus/app/q1;

    invoke-virtual {p0, v1, v0}, Landroid/app/Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 21
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static w([IZ)V
    .locals 11

    const/4 v0, 0x1

    .line 1
    :try_start_0
    aget v1, p0, v0

    const/4 v2, 0x2

    add-int/2addr v1, v2

    array-length v3, p0

    if-eq v1, v3, :cond_0

    const-wide v3, 0x2d5e5dbc38230125L    # 3.7267571119430953E-90

    .line 2
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide v3, 0x2d5e5db338230125L    # 3.7267402579082184E-90

    .line 3
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e5da638230125L    # 3.726715913191174E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v4, p0

    sub-int/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    :cond_0
    array-length v1, p0

    new-array v1, v1, [B

    const-wide v3, 0x2d5e5da138230125L    # 3.7267065498384646E-90

    .line 5
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 6
    :goto_0
    array-length v5, p0

    if-ge v4, v5, :cond_1

    .line 7
    aget v5, p0, v4

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 8
    :cond_1
    new-instance v4, Landroid/os/Message;

    invoke-direct {v4}, Landroid/os/Message;-><init>()V

    .line 9
    iput-object v1, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 10
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    const/4 v6, 0x0

    const/16 v7, -0x56

    const/16 v8, -0x55

    if-eqz v5, :cond_4

    .line 11
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/t1/b;->d:Z

    const/4 v9, 0x3

    if-eqz v5, :cond_3

    .line 12
    aget-byte p0, v1, v3

    if-ne p0, v8, :cond_2

    aget-byte p0, v1, v2

    if-ne p0, v7, :cond_2

    aget-byte p0, v1, v9

    const/16 p1, -0x10

    if-ne p0, p1, :cond_2

    const-wide p0, 0x2d5e5da038230125L    # 3.7267046771679227E-90

    .line 13
    invoke-static {p0, p1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e5d9b38230125L    # 3.7266953138152133E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/d3/c/a;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    sget-object p0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    invoke-virtual {p0, v6}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 15
    sget-object p0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    invoke-virtual {p0, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_2
    return-void

    .line 16
    :cond_3
    aget-byte v5, v1, v3

    if-ne v5, v8, :cond_4

    aget-byte v5, v1, v2

    if-ne v5, v7, :cond_4

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-eqz v5, :cond_4

    .line 17
    aget-byte v5, v1, v9

    const/16 v10, -0x20

    if-eq v5, v10, :cond_4

    aget-byte v5, v1, v9

    const/16 v9, -0x14

    if-eq v5, v9, :cond_4

    return-void

    .line 18
    :cond_4
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v5, :cond_d

    .line 19
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->z0()[I

    move-result-object v5

    invoke-static {p0, v5}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v5

    if-eqz v5, :cond_5

    sget-boolean v5, Lcom/e39/ak/e39ibus/app/PrefsFragment;->n0:Z

    if-nez v5, :cond_5

    .line 20
    sget-object v5, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 21
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    .line 22
    :cond_5
    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->F0:[I

    invoke-static {p0, v5}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v5

    const/16 v6, 0x6a

    const/16 v9, 0x22

    if-eqz v5, :cond_6

    .line 23
    iput v9, v4, Landroid/os/Message;->what:I

    goto :goto_1

    .line 24
    :cond_6
    aget v5, p0, v3

    aget v10, p0, v0

    sub-int/2addr v5, v10

    aget v10, p0, v2

    add-int/2addr v5, v10

    array-length v10, p0

    sub-int/2addr v10, v0

    aget v0, p0, v10

    sub-int/2addr v5, v0

    iput v5, v4, Landroid/os/Message;->what:I

    .line 25
    sget-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    if-eqz v0, :cond_7

    .line 26
    invoke-virtual {v0, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 27
    aget v0, p0, v2

    if-eq v0, v6, :cond_7

    const-wide p0, 0x2d5e5d9238230125L    # 3.7266784597803364E-90

    .line 28
    invoke-static {p0, p1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e5d8738230125L    # 3.726657860404376E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v4, Landroid/os/Message;->what:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e5c7e38230125L    # 3.7261616027107784E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->k([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 29
    :cond_7
    :goto_1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/f1/a;->r:Z

    if-eqz v0, :cond_8

    aget p0, p0, v2

    if-eq p0, v6, :cond_8

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->h0()Z

    move-result p0

    if-eqz p0, :cond_8

    if-nez p1, :cond_8

    const-wide p0, 0x2d5e5c6b38230125L    # 3.7261260219704828E-90

    .line 30
    invoke-static {p0, p1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e5c5c38230125L    # 3.7260979319123546E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/UsbService;->k([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 31
    :cond_8
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->k0()Z

    move-result p0

    if-eqz p0, :cond_a

    sget-object p0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    if-eqz p0, :cond_a

    if-eqz p1, :cond_9

    .line 32
    invoke-virtual {p0, v4}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_2

    .line 33
    :cond_9
    invoke-virtual {p0, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 34
    :cond_a
    :goto_2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->g0()Z

    move-result p0

    if-nez p0, :cond_d

    iget p0, v4, Landroid/os/Message;->what:I

    if-eq p0, v9, :cond_b

    aget-byte p0, v1, v3

    if-ne p0, v8, :cond_d

    aget-byte p0, v1, v2

    if-ne p0, v7, :cond_d

    sget-boolean p0, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-nez p0, :cond_d

    :cond_b
    if-eqz p1, :cond_c

    .line 35
    sget-object p0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    invoke-virtual {p0, v4}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_3

    .line 36
    :cond_c
    sget-object p0, Lcom/e39/ak/e39ibus/app/UsbService;->S:Landroid/os/Handler;

    invoke-virtual {p0, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    .line 37
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_d
    :goto_3
    return-void
.end method


# virtual methods
.method public m()Z
    .locals 6

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->u0:Landroid/hardware/usb/UsbDevice;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->v0:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/i;->i(Landroid/hardware/usb/UsbDevice;Landroid/hardware/usb/UsbDeviceConnection;)Lcom/e39/ak/e39ibus/app/d3/b/i;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    if-nez v1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    .line 4
    :cond_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/i;->v(Landroid/content/Context;)V

    .line 5
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    if-eqz v1, :cond_2

    .line 6
    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/d3/b/i;->q()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 7
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-interface {v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/j;->b(Z)V

    const/4 v1, 0x2

    const/16 v2, 0x2580

    .line 8
    sput v2, Lcom/e39/ak/e39ibus/app/UsbService;->R:I

    .line 9
    sget-object v3, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v3, v2}, Lcom/e39/ak/e39ibus/app/d3/b/i;->u(I)V

    .line 10
    sget-object v2, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/d3/b/i;->w(I)V

    .line 11
    sget-object v2, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/d3/b/i;->z(I)V

    .line 12
    sget-object v2, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v2, v1}, Lcom/e39/ak/e39ibus/app/d3/b/i;->y(I)V

    .line 13
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->x0:Lcom/e39/ak/e39ibus/app/d3/b/j$g;

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/i;->r(Lcom/e39/ak/e39ibus/app/d3/b/j$g;)I

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const v2, 0x7f1204ce

    invoke-virtual {p0, v2}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5e61f838230125L    # 3.72878708681049E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    .line 15
    new-instance v1, Lcom/e39/ak/e39ibus/app/UsbService$j;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/UsbService$j;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 16
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->x(I)V

    goto :goto_0

    .line 17
    :cond_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {v1, v3}, Lcom/e39/ak/e39ibus/app/d3/b/i;->x(I)V

    .line 18
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->y0:Lcom/e39/ak/e39ibus/app/d3/b/j$b;

    invoke-interface {v1, v2}, Lcom/e39/ak/e39ibus/app/d3/b/j;->a(Lcom/e39/ak/e39ibus/app/d3/b/j$b;)V

    .line 19
    :goto_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 20
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    return v3

    :cond_2
    const v1, 0x7f12043d

    .line 21
    invoke-virtual {p0, v1}, Landroid/app/Service;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->v(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return v0

    :catch_0
    move-exception v1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 22
    :goto_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->p0:Landroid/os/IBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 4

    .line 1
    iput-object p0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    .line 2
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/MyApplication;->b:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-static {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->p(Landroid/content/Context;Ljava/lang/String;I)V

    .line 4
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_0

    .line 5
    iget v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->z0:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    const v2, 0x7f120095

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->o(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    goto :goto_0

    .line 6
    :cond_0
    iget v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->z0:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    const v2, 0x7f120335

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->o(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 8
    :cond_1
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 10
    :goto_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/UsbService$e;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/UsbService$e;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 11
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 12
    :try_start_2
    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    .line 13
    new-instance v0, Lcom/e39/ak/e39ibus/app/h1;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/h1;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->b0:Lcom/e39/ak/e39ibus/app/h1;

    .line 14
    new-instance v0, Lcom/e39/ak/e39ibus/app/d2;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/d2;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->a0:Lcom/e39/ak/e39ibus/app/d2;

    .line 15
    new-instance v0, Lcom/e39/ak/e39ibus/app/c3;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/c3;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->d0:Lcom/e39/ak/e39ibus/app/c3;

    .line 16
    new-instance v0, Lcom/e39/ak/e39ibus/app/q1;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/q1;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->e0:Lcom/e39/ak/e39ibus/app/q1;

    .line 17
    new-instance v0, Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/f3/b;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->r0:Lcom/e39/ak/e39ibus/app/f3/b;

    .line 18
    new-instance v1, Lcom/e39/ak/e39ibus/app/g3/a;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    invoke-direct {v1, v0, v2}, Lcom/e39/ak/e39ibus/app/g3/a;-><init>(Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->s0:Lcom/e39/ak/e39ibus/app/g3/a;

    .line 19
    new-instance v0, Lcom/e39/ak/e39ibus/app/p1;

    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/p1;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Y:Lcom/e39/ak/e39ibus/app/p1;

    .line 20
    new-instance v0, Lcom/e39/ak/e39ibus/app/s2;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->s0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/s2;-><init>(Lcom/e39/ak/e39ibus/app/g3/a;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->c0:Lcom/e39/ak/e39ibus/app/s2;

    .line 21
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/UsbService;->t()V

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/e39/ak/e39ibus/app/UsbService;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    .line 23
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/e39/ak/e39ibus/app/UsbService;->v:J

    const/4 v1, 0x1

    .line 25
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->t:Z

    const-wide v1, 0x2d5e5c0938230125L    # 3.725942500257379E-90

    .line 26
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbManager;

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->t0:Landroid/hardware/usb/UsbManager;

    .line 27
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->f0:Landroid/content/SharedPreferences;

    const-wide v2, 0x2d5e5c0538230125L    # 3.7259350095752113E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->i0()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->i0:Z

    if-nez v0, :cond_3

    .line 28
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/UsbService;->n()V

    .line 29
    :cond_3
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->j0:Lcom/e39/ak/e39ibus/app/e1;

    .line 30
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Z:Lcom/e39/ak/e39ibus/app/UsbService$h;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_4

    .line 31
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Z:Lcom/e39/ak/e39ibus/app/UsbService$h;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 32
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->V:Lcom/e39/ak/e39ibus/app/UsbService$k;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_5

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->V:Lcom/e39/ak/e39ibus/app/UsbService$k;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 34
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->s0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->h0:I

    .line 35
    sput v0, Lcom/e39/ak/e39ibus/app/UsbService;->L:I

    .line 36
    new-instance v0, Lcom/e39/ak/e39ibus/app/x1;

    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/x1;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->g0:Lcom/e39/ak/e39ibus/app/x1;

    .line 37
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/x1;->e()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 38
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->t:Z

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 1
    :try_start_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_1

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/MyApplication;->b:Ljava/lang/String;

    const/4 p2, 0x3

    invoke-static {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->p(Landroid/content/Context;Ljava/lang/String;I)V

    .line 3
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz p1, :cond_0

    .line 4
    iget p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->z0:I

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    const p3, 0x7f120095

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->o(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    goto :goto_0

    .line 5
    :cond_0
    iget p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->z0:I

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/UsbService;->q0:Landroid/content/Context;

    const p3, 0x7f120335

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->o(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    goto :goto_0

    .line 6
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->X:Lcom/e39/ak/e39ibus/app/d1;

    if-nez p1, :cond_2

    .line 7
    new-instance p1, Lcom/e39/ak/e39ibus/app/d1;

    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/d1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->X:Lcom/e39/ak/e39ibus/app/d1;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 8
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    const/4 p1, 0x2

    return p1
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->w0:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, p1}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->a0:Lcom/e39/ak/e39ibus/app/d2;

    invoke-virtual {p0, p1}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->b0:Lcom/e39/ak/e39ibus/app/h1;

    invoke-virtual {p0, p1}, Landroid/app/Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const-wide v0, 0x2d5e611438230125L    # 3.728360117926942E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e610138230125L    # 3.728324537186646E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 6
    invoke-virtual {p0, p1}, Landroid/app/Service;->stopForeground(Z)V

    .line 7
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    .line 8
    invoke-static {}, Ljava/lang/System;->runFinalization()V

    const/4 p1, 0x0

    .line 9
    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method public r()V
    .locals 8

    const-wide v0, 0x2d5e5c4138230125L    # 3.726047369807724E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e5c4038230125L    # 3.726045497137182E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    .line 3
    sget-object v2, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-le v4, v5, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    rem-int/2addr v4, v5

    if-nez v4, :cond_1

    const/4 v4, 0x0

    .line 5
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 6
    rem-int/lit8 v5, v4, 0x2

    if-nez v5, :cond_0

    .line 7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v4, 0x2

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e5c4338230125L    # 3.7260511151488077E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 8
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e5c3d38230125L    # 3.7260398791255564E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 9
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 10
    :cond_3
    sget-object v2, Lcom/e39/ak/e39ibus/app/m1/a;->e0:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/e39/ak/e39ibus/app/m1/a;->f0:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/e39/ak/e39ibus/app/m1/a;->g0:Ljava/lang/String;

    const-wide v3, 0x2d5e5c3f38230125L    # 3.72604362446664E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 11
    new-instance v2, Landroid/content/Intent;

    sget-object v3, Lcom/e39/ak/e39ibus/app/m1/a;->d0:Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5e5c3538230125L    # 3.7260248977612214E-90

    .line 12
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 13
    invoke-static {p0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v3

    invoke-virtual {v3, v2}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_4
    const-wide v2, 0x2d5e5c2938230125L    # 3.726002425714719E-90

    .line 14
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e5c2238230125L    # 3.7259893170209257E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->y:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 16
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Y:Lcom/e39/ak/e39ibus/app/p1;

    if-eqz v1, :cond_6

    .line 17
    sget-object v1, Lcom/e39/ak/e39ibus/app/UsbService;->B:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    .line 18
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->C:Z

    .line 19
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    .line 20
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Y:Lcom/e39/ak/e39ibus/app/p1;

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/p1;->e(Ljava/lang/String;)V

    goto :goto_2

    .line 21
    :cond_5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Y:Lcom/e39/ak/e39ibus/app/p1;

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/p1;->e(Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public u(Landroid/os/Handler;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->W:Landroid/os/Handler;

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/p1;

    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->W:Landroid/os/Handler;

    invoke-direct {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/p1;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/UsbService;->Y:Lcom/e39/ak/e39ibus/app/p1;

    return-void
.end method

.method v(Ljava/lang/String;)V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->j0:Lcom/e39/ak/e39ibus/app/e1;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroid/app/Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/UsbService;->j0:Lcom/e39/ak/e39ibus/app/e1;

    .line 3
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/UsbService$f;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/UsbService$f;-><init>(Lcom/e39/ak/e39ibus/app/UsbService;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

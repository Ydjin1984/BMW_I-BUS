.class public Lcom/e39/ak/e39ibus/app/v1;
.super Landroidx/fragment/app/Fragment;
.source "LightControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/v1$d0;,
        Lcom/e39/ak/e39ibus/app/v1$e0;
    }
.end annotation


# static fields
.field static A0:Z

.field static B0:Z

.field static C0:Z

.field static D0:Z

.field static E0:Z

.field static F0:[[Z

.field static G0:[I

.field static H0:I

.field static I0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final c0:Ljava/lang/String;

.field private static final d0:[Lcom/e39/ak/e39ibus/app/v1$e0;

.field public static e0:Z

.field public static f0:Z

.field static g0:Landroid/content/SharedPreferences;

.field static h0:Z

.field static i0:Z

.field static j0:Z

.field static k0:Z

.field static l0:Z

.field static m0:Z

.field static n0:Z

.field static o0:Z

.field static p0:Z

.field static q0:Z

.field static r0:Z

.field static s0:Z

.field static t0:Z

.field static u0:Z

.field static v0:Z

.field static w0:Z

.field static x0:Z

.field static y0:Z

.field static z0:Z


# instance fields
.field J0:Landroid/widget/Spinner;

.field K0:Landroid/widget/Button;

.field L0:Landroid/widget/Button;

.field M0:Landroid/widget/Button;

.field N0:Landroid/widget/Button;

.field O0:Landroid/widget/Button;

.field P0:Landroid/widget/EditText;

.field Q0:Lcom/e39/ak/e39ibus/app/e1;

.field R0:I

.field S0:I

.field T0:Landroid/widget/ListView;

.field U0:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field V0:I

.field W0:Ljava/lang/String;

.field X0:Landroid/widget/ImageView;

.field Y0:Landroid/widget/ImageView;

.field Z0:Landroid/widget/ImageView;

.field a1:Landroid/widget/ImageView;

.field b1:Landroid/widget/ImageView;

.field c1:Landroid/widget/ImageView;

.field d1:Landroid/widget/ImageView;

.field e1:Landroid/widget/ImageView;

.field f1:Landroid/widget/ImageView;

.field g1:Landroid/widget/ImageView;

.field h1:Landroid/widget/ImageView;

.field i1:Landroid/widget/ImageView;

.field j1:Landroid/widget/ImageView;

.field k1:Landroid/widget/ImageView;

.field l1:Landroid/widget/ImageView;

.field m1:Landroid/widget/ImageView;

.field n1:Landroid/widget/ImageView;

.field o1:Landroid/widget/ImageView;

.field p1:Landroid/widget/ImageView;

.field q1:Landroid/widget/ImageView;

.field r1:Landroid/widget/ImageView;

.field s1:Landroid/widget/ImageView;

.field t1:Landroid/widget/ImageView;

.field u1:Landroid/widget/RelativeLayout;

.field v1:Landroid/widget/RelativeLayout;

.field w1:Z

.field x1:Landroid/content/BroadcastReceiver;

.field private y1:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-wide v0, 0x2d5ee0da38230125L    # 3.7896151713517346E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/v1;->c0:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/v1$e0;

    .line 1
    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$e0;

    const-wide v2, 0x2d5ee0c238230125L    # 3.7895702272587296E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Lcom/e39/ak/e39ibus/app/v1$e0;-><init>(Ljava/lang/String;IZ)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$e0;

    const-wide v4, 0x2d5ee0b038230125L    # 3.7895365191889758E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v3, v3}, Lcom/e39/ak/e39ibus/app/v1$e0;-><init>(Ljava/lang/String;IZ)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/v1;->d0:[Lcom/e39/ak/e39ibus/app/v1$e0;

    .line 2
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->e0:Z

    .line 3
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    .line 4
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    .line 5
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->i0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->j0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->k0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->l0:Z

    .line 6
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->m0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->n0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->o0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->p0:Z

    .line 7
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->q0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->r0:Z

    .line 8
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->s0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->t0:Z

    .line 9
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->w0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->x0:Z

    .line 10
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->y0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->z0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->A0:Z

    .line 11
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->B0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->C0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->D0:Z

    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->E0:Z

    .line 12
    sput v3, Lcom/e39/ak/e39ibus/app/v1;->H0:I

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/v1;->R0:I

    const/4 v1, 0x0

    .line 3
    iput v1, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    const/4 v2, -0x1

    .line 4
    iput v2, p0, Lcom/e39/ak/e39ibus/app/v1;->V0:I

    const-wide v2, 0x2d5edca338230125L    # 3.7875945598370494E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/v1;->W0:Ljava/lang/String;

    .line 6
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/v1;->w1:Z

    .line 7
    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$k;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/v1$k;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/v1;->x1:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/String;

    const-wide v3, 0x2d5edca238230125L    # 3.7875926871665076E-90

    .line 8
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const-wide v3, 0x2d5edc9b38230125L    # 3.7875795784727144E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    const-wide v0, 0x2d5edc9038230125L    # 3.787558979096754E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v2, v1

    const-wide v0, 0x2d5edc8938230125L    # 3.7875458704029606E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v2, v1

    const-wide v0, 0x2d5edc8638230125L    # 3.787540252391335E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    aput-object v0, v2, v1

    const-wide v0, 0x2d5ee37f38230125L    # 3.7908829693085852E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/v1;->y1:[Ljava/lang/String;

    return-void
.end method

.method static f2()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->i0:Z

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->j0:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->k0:Z

    .line 4
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->l0:Z

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->m0:Z

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->n0:Z

    .line 7
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->o0:Z

    .line 8
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->p0:Z

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->q0:Z

    .line 10
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->r0:Z

    .line 11
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->s0:Z

    .line 12
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->t0:Z

    .line 13
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    .line 14
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    .line 15
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->w0:Z

    .line 16
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->x0:Z

    .line 17
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->y0:Z

    .line 18
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->z0:Z

    .line 19
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->A0:Z

    .line 20
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->B0:Z

    .line 21
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->C0:Z

    .line 22
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->D0:Z

    .line 23
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->E0:Z

    return-void
.end method

.method public static k2(IILandroid/content/SharedPreferences;)V
    .locals 7

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5ee3d338230125L    # 3.791040273634103E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5ee3c038230125L    # 3.7910046928938072E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5ee3be38230125L    # 3.7910009475527235E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 2
    sget-object v3, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v3, v3, p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5ee3b438230125L    # 3.7909822208473047E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5ee3a538230125L    # 3.7909541307891766E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5ee3a338230125L    # 3.790950385448093E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    aput-boolean v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static l2(ILandroid/content/SharedPreferences;)V
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5ee34838230125L    # 3.790779972428782E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5ee33438230125L    # 3.7907425190179445E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 2
    sget-object v2, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5ee33238230125L    # 3.7907387736768607E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee31e38230125L    # 3.790701320266023E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static o2([ZII)Z
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5ee31838230125L    # 3.790690084242772E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ee30938230125L    # 3.7906619941846438E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ee30738230125L    # 3.79065824884356E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    array-length v2, p0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x0

    .line 3
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5ee3fd38230125L    # 3.7911189257968617E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ee3f238230125L    # 3.791098326420901E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ee3e838230125L    # 3.7910795997154823E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5ee3ea38230125L    # 3.791083345056566E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ee3db38230125L    # 3.791055254998438E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ee3d138230125L    # 3.791036528293019E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aget-boolean v3, p0, v1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 6
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method public static p2(III)Z
    .locals 4

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5ee37438230125L    # 3.7908623699326246E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ee36038230125L    # 3.790824916521787E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5ee36238230125L    # 3.790828661862871E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ee34e38230125L    # 3.7907912084520333E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 4
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method static q2(I)V
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v1, v0, p0

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->i0:Z

    .line 2
    aget-object v1, v0, p0

    const/4 v2, 0x1

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->j0:Z

    .line 3
    aget-object v1, v0, p0

    const/4 v2, 0x2

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->k0:Z

    .line 4
    aget-object v1, v0, p0

    const/4 v2, 0x3

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->l0:Z

    .line 5
    aget-object v1, v0, p0

    const/4 v2, 0x4

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->m0:Z

    .line 6
    aget-object v1, v0, p0

    const/4 v2, 0x5

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->n0:Z

    .line 7
    aget-object v1, v0, p0

    const/4 v2, 0x6

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->o0:Z

    .line 8
    aget-object v1, v0, p0

    const/4 v2, 0x7

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->p0:Z

    .line 9
    aget-object v1, v0, p0

    const/16 v2, 0x8

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->q0:Z

    .line 10
    aget-object v1, v0, p0

    const/16 v2, 0x9

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->r0:Z

    .line 11
    aget-object v1, v0, p0

    const/16 v2, 0xa

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->s0:Z

    .line 12
    aget-object v1, v0, p0

    const/16 v2, 0xb

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->t0:Z

    .line 13
    aget-object v1, v0, p0

    const/16 v2, 0xc

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    .line 14
    aget-object v1, v0, p0

    const/16 v2, 0xd

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    .line 15
    aget-object v1, v0, p0

    const/16 v2, 0xe

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->w0:Z

    .line 16
    aget-object v1, v0, p0

    const/16 v2, 0xf

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->x0:Z

    .line 17
    aget-object v1, v0, p0

    const/16 v2, 0x10

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->y0:Z

    .line 18
    aget-object v1, v0, p0

    const/16 v2, 0x11

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->z0:Z

    .line 19
    aget-object v1, v0, p0

    const/16 v2, 0x12

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->A0:Z

    .line 20
    aget-object v1, v0, p0

    const/16 v2, 0x13

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->B0:Z

    .line 21
    aget-object v1, v0, p0

    const/16 v2, 0x14

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->C0:Z

    .line 22
    aget-object v1, v0, p0

    const/16 v2, 0x15

    aget-boolean v1, v1, v2

    sput-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->D0:Z

    .line 23
    aget-object p0, v0, p0

    const/16 v0, 0x16

    aget-boolean p0, p0, v0

    sput-boolean p0, Lcom/e39/ak/e39ibus/app/v1;->E0:Z

    return-void
.end method


# virtual methods
.method public L0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-wide v0, 0x2d5ee21a38230125L    # 3.790214425925135E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ee20938230125L    # 3.7901825905259233E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 4
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-eqz v1, :cond_0

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->C2:[I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 7
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1;->x1:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    .line 8
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/v1;->h2()V

    return-void
.end method

.method public Q0()V
    .locals 7

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-wide v0, 0x2d5ee39538230125L    # 3.7909241680605065E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ee38838230125L    # 3.790899823343462E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->C1:Z

    .line 4
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz v1, :cond_0

    .line 5
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 6
    fill-array-data v1, :array_0

    const-class v2, Z

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Z

    sput-object v1, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    const/16 v1, 0x64

    new-array v1, v1, [I

    .line 7
    sput-object v1, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    .line 8
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/v1;->e0:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 9
    sget-object v1, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5ee38038230125L    # 3.790884841979127E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5ee26c38230125L    # 3.790367984909569E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 10
    sget-object v3, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-static {v4, v3}, Lcom/e39/ak/e39ibus/app/v1;->l2(ILandroid/content/SharedPreferences;)V

    .line 11
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    invoke-virtual {v3}, Landroid/widget/ArrayAdapter;->clear()V

    .line 12
    iput v2, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 13
    sget-object v5, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    invoke-static {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/v1;->k2(IILandroid/content/SharedPreferences;)V

    .line 14
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/v1;->q2(I)V

    .line 15
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    sget-object v6, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    aget v6, v6, v3

    invoke-virtual {p0, v6}, Lcom/e39/ak/e39ibus/app/v1;->V1(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 16
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object v6, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v6, v6, v3

    invoke-static {v6}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 17
    iget v5, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    add-int/2addr v5, v0

    iput v5, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    .line 18
    invoke-static {}, Lcom/e39/ak/e39ibus/app/v1;->f2()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 19
    :cond_1
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->e0:Z

    .line 20
    :cond_2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/v1;->n2()V

    .line 21
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v3, 0x2d5ee26a38230125L    # 3.7903642395684853E-90

    .line 22
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v3, 0x2d5ee25238230125L    # 3.7903192954754803E-90

    .line 23
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 24
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v1;->x1:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v3, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 25
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    const-wide v3, 0x2d5ee23338230125L    # 3.790261242688682E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 26
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/v1;->c2()V

    :cond_3
    return-void

    nop

    :array_0
    .array-data 4
        0x64
        0x17
    .end array-data
.end method

.method T1()V
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-wide v1, 0x2d5ee00838230125L    # 3.7892219105379405E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_1
    const-wide v1, 0x2d5ee01238230125L    # 3.7892406372433592E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_2
    const-wide v1, 0x2d5ee0f938230125L    # 3.7896732241385328E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_3
    const-wide v1, 0x2d5ee01738230125L    # 3.7892500005960686E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-wide v1, 0x2d5ee00238230125L    # 3.789210674514689E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_5
    const-wide v1, 0x2d5ee00638230125L    # 3.7892181651968567E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_6
    const-wide v1, 0x2d5ee0f738230125L    # 3.789669478797449E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const v1, 0x7f0801d7

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    const v1, 0x7f0801de

    goto :goto_2

    :pswitch_1
    const v1, 0x7f0801da

    goto :goto_2

    :pswitch_2
    const v1, 0x7f0801d9

    goto :goto_2

    :pswitch_3
    const v1, 0x7f0801dc

    goto :goto_2

    :pswitch_4
    const v1, 0x7f0801dd

    goto :goto_2

    :pswitch_5
    const v1, 0x7f0801db

    .line 2
    :goto_2
    :pswitch_6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_1

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->O0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->M0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->N0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    .line 8
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->O0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->M0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->N0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_3
    return-void

    nop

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

.method U1(I)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$b;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/v1$b;-><init>(Lcom/e39/ak/e39ibus/app/v1;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method V1(I)Ljava/lang/String;
    .locals 6

    const-wide v0, 0x2d5ee20638230125L    # 3.7901769725142977E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f03000e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 3
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->i0:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v1, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee20138230125L    # 3.7901676091615883E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6
    :cond_0
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->j0:Z

    if-eqz v2, :cond_1

    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee20238230125L    # 3.79016948183213E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9
    :cond_1
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->k0:Z

    if-eqz v2, :cond_2

    .line 10
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x3

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2ff38230125L    # 3.790643267479225E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 12
    :cond_2
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->l0:Z

    if-eqz v2, :cond_3

    .line 13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x4

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2f838230125L    # 3.790630158785432E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 15
    :cond_3
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->m0:Z

    if-eqz v2, :cond_4

    .line 16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x5

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 17
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2f538230125L    # 3.7906245407738062E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 18
    :cond_4
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->n0:Z

    if-eqz v2, :cond_5

    .line 19
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x6

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2f638230125L    # 3.790626413444348E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 21
    :cond_5
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->o0:Z

    if-eqz v2, :cond_6

    .line 22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x7

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 23
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2f338230125L    # 3.7906207954327225E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 24
    :cond_6
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->p0:Z

    if-eqz v2, :cond_7

    .line 25
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x8

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2ec38230125L    # 3.7906076867389293E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 27
    :cond_7
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->q0:Z

    if-eqz v2, :cond_8

    .line 28
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x9

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 29
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2e938230125L    # 3.7906020687273037E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 30
    :cond_8
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->r0:Z

    if-eqz v2, :cond_9

    .line 31
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 32
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2ea38230125L    # 3.7906039413978456E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 33
    :cond_9
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->s0:Z

    if-eqz v2, :cond_a

    .line 34
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xb

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 35
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2e738230125L    # 3.79059832338622E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 36
    :cond_a
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->t0:Z

    if-eqz v2, :cond_b

    .line 37
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xc

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2e038230125L    # 3.790585214692427E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 39
    :cond_b
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    if-eqz v2, :cond_c

    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xd

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 41
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2dd38230125L    # 3.790579596680801E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 42
    :cond_c
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    if-eqz v2, :cond_d

    .line 43
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xe

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 44
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2de38230125L    # 3.790581469351343E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 45
    :cond_d
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->w0:Z

    if-eqz v2, :cond_e

    .line 46
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xf

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2db38230125L    # 3.7905758513397174E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    :cond_e
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->x0:Z

    if-eqz v2, :cond_f

    .line 49
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x10

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 50
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2d438230125L    # 3.7905627426459243E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 51
    :cond_f
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->y0:Z

    if-eqz v2, :cond_10

    .line 52
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x11

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2d138230125L    # 3.7905571246342987E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 54
    :cond_10
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->z0:Z

    if-eqz v2, :cond_11

    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x12

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 56
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2d238230125L    # 3.7905589973048405E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 57
    :cond_11
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->A0:Z

    if-eqz v2, :cond_12

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x13

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2cf38230125L    # 3.790553379293215E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 60
    :cond_12
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->B0:Z

    if-eqz v2, :cond_13

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x14

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2c838230125L    # 3.7905402705994218E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 63
    :cond_13
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->C0:Z

    if-eqz v2, :cond_14

    .line 64
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x15

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2c538230125L    # 3.790534652587796E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    :cond_14
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->D0:Z

    if-eqz v2, :cond_15

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x16

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2c638230125L    # 3.790536525258338E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 69
    :cond_15
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->E0:Z

    if-eqz v2, :cond_16

    .line 70
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x17

    aget-object v0, v1, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2c338230125L    # 3.7905309072467124E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 72
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2bc38230125L    # 3.7905177985529193E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 p1, p1, 0x64

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee2b738230125L    # 3.79050843520021E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 73
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->I0:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ee2b338230125L    # 3.7905009445180424E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ee2ac38230125L    # 3.7904878358242492E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method W1(II)V
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    aput p1, v0, p2

    .line 2
    sget-object v1, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->i0:Z

    const/4 v4, 0x0

    aput-boolean v3, v2, v4

    .line 3
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->j0:Z

    const/4 v4, 0x1

    aput-boolean v3, v2, v4

    .line 4
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->k0:Z

    const/4 v4, 0x2

    aput-boolean v3, v2, v4

    .line 5
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->l0:Z

    const/4 v4, 0x3

    aput-boolean v3, v2, v4

    .line 6
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->m0:Z

    const/4 v4, 0x4

    aput-boolean v3, v2, v4

    .line 7
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->n0:Z

    const/4 v4, 0x5

    aput-boolean v3, v2, v4

    .line 8
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->o0:Z

    const/4 v4, 0x6

    aput-boolean v3, v2, v4

    .line 9
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->p0:Z

    const/4 v4, 0x7

    aput-boolean v3, v2, v4

    .line 10
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->q0:Z

    const/16 v4, 0x8

    aput-boolean v3, v2, v4

    .line 11
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->r0:Z

    const/16 v4, 0x9

    aput-boolean v3, v2, v4

    .line 12
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->s0:Z

    const/16 v4, 0xa

    aput-boolean v3, v2, v4

    .line 13
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->t0:Z

    const/16 v4, 0xb

    aput-boolean v3, v2, v4

    .line 14
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    const/16 v4, 0xc

    aput-boolean v3, v2, v4

    .line 15
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    const/16 v4, 0xd

    aput-boolean v3, v2, v4

    .line 16
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->w0:Z

    const/16 v4, 0xe

    aput-boolean v3, v2, v4

    .line 17
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->x0:Z

    const/16 v4, 0xf

    aput-boolean v3, v2, v4

    .line 18
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->y0:Z

    const/16 v4, 0x10

    aput-boolean v3, v2, v4

    .line 19
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->z0:Z

    const/16 v4, 0x11

    aput-boolean v3, v2, v4

    .line 20
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->A0:Z

    const/16 v4, 0x12

    aput-boolean v3, v2, v4

    .line 21
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->B0:Z

    const/16 v4, 0x13

    aput-boolean v3, v2, v4

    .line 22
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->C0:Z

    const/16 v4, 0x14

    aput-boolean v3, v2, v4

    .line 23
    aget-object v2, v1, p2

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->D0:Z

    const/16 v4, 0x15

    aput-boolean v3, v2, v4

    .line 24
    aget-object v1, v1, p2

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->E0:Z

    const/16 v3, 0x16

    aput-boolean v2, v1, v3

    .line 25
    aput p1, v0, p2

    return-void
.end method

.method public X1(Lorg/xmlpull/v1/XmlSerializer;[Z)V
    .locals 7

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->GERMAN:Ljava/util/Locale;

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/MainActivity;->p0(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03000e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ee07038230125L    # 3.7894166682742956E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ee07338230125L    # 3.7894222862859213E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-wide v1, 0x2d5ee06838230125L    # 3.7894016869099606E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 4
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 5
    aget-object v3, v0, v2

    const-wide v4, 0x2d5ee06b38230125L    # 3.7894073049215863E-90

    .line 6
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ee06538230125L    # 3.789396068898335E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v2, -0x1

    .line 7
    aget-boolean v4, p2, v4

    if-eqz v4, :cond_0

    .line 8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5ee06738230125L    # 3.7893998142394188E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 9
    :cond_1
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-wide v0, 0x2d5ee06138230125L    # 3.7893885782161675E-90

    .line 10
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5ee06038230125L    # 3.7893867055456256E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public Y1(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 1
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    const-wide v1, 0x2d5ee28238230125L    # 3.7904091836614904E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5ee17438230125L    # 3.7899035626151836E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 4
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v1

    if-eqz v1, :cond_1

    const-wide v1, 0x2d5ee16a38230125L    # 3.789884835909765E-90

    .line 5
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5ee15c38230125L    # 3.7898586185221786E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-wide v1, 0x2d5ee14c38230125L    # 3.7898286557935086E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5ee14638230125L    # 3.7898174197702573E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 8
    :goto_0
    new-instance v0, Ljava/io/File;

    const-wide v1, 0x2d5ee13238230125L    # 3.7897799663594198E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    .line 9
    :goto_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 10
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5ee11238230125L    # 3.7897200409020797E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee1f138230125L    # 3.7901376464329182E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, p2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    add-int/2addr v2, v1

    goto :goto_1

    .line 11
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_3

    .line 12
    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p2

    .line 13
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 14
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 15
    :try_start_2
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p2

    .line 16
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 17
    :goto_2
    :try_start_3
    new-instance p2, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, v0, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {p2, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 18
    invoke-virtual {p2, p1}, Ljava/io/BufferedWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 19
    invoke-virtual {p2}, Ljava/io/BufferedWriter;->newLine()V

    .line 20
    invoke-virtual {p2}, Ljava/io/BufferedWriter;->flush()V

    .line 21
    invoke-virtual {p2}, Ljava/io/BufferedWriter;->close()V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    const p2, 0x7f120113

    invoke-virtual {p0, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 23
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120111

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 24
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    return-void
.end method

.method public Z1(Z)V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f12012b

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f1203b6

    .line 3
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12058f

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$l;

    invoke-direct {v2, p0, p1}, Lcom/e39/ak/e39ibus/app/v1$l;-><init>(Lcom/e39/ak/e39ibus/app/v1;Z)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f12058e

    .line 5
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$m;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v1$m;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method a2()V
    .locals 8

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1200af

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/16 v1, 0x9

    new-array v2, v1, [Ljava/lang/String;

    const-wide v3, 0x2d5ee0ef38230125L    # 3.789654497433114E-90

    .line 3
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-wide v5, 0x2d5ee0e938230125L    # 3.7896432614098628E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-wide v5, 0x2d5ee0eb38230125L    # 3.7896470067509465E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v2, v5

    const-wide v5, 0x2d5ee0e538230125L    # 3.7896357707276952E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    aput-object v3, v2, v5

    const-wide v5, 0x2d5ee0e738230125L    # 3.789639516068779E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    aput-object v3, v2, v5

    const-wide v5, 0x2d5ee0e138230125L    # 3.7896282800455277E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x5

    aput-object v3, v2, v5

    const-wide v5, 0x2d5ee0e338230125L    # 3.7896320253866115E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x6

    aput-object v3, v2, v5

    const-wide v5, 0x2d5ee0dd38230125L    # 3.7896207893633602E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x7

    aput-object v3, v2, v5

    const-wide v5, 0x2d5ee0df38230125L    # 3.789624534704444E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x8

    aput-object v3, v2, v5

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v6, v2, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5ee0d838230125L    # 3.789611426010651E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v6, 0x7f120397

    invoke-virtual {p0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5
    :cond_0
    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$r;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v1$r;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v2, v4, v1}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 6
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$s;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/v1$s;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public b2(Ljava/lang/String;)V
    .locals 9

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    const-wide v1, 0x2d5ee04838230125L    # 3.7893417614526206E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120112

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12015e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 6
    :goto_0
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/v1;->j2()[Ljava/lang/String;

    move-result-object v1

    .line 7
    new-instance v2, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x1090011

    invoke-direct {v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee04138230125L    # 3.7893286527588274E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ee03638230125L    # 3.789308053382867E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 9
    array-length v3, v1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 10
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5ee02e38230125L    # 3.7892930720185318E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5ee01f38230125L    # 3.7892649819604036E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 11
    :cond_1
    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$e;

    invoke-direct {v1, p0, v2, p1}, Lcom/e39/ak/e39ibus/app/v1$e;-><init>(Lcom/e39/ak/e39ibus/app/v1;Landroid/widget/ArrayAdapter;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 12
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public c2()V
    .locals 5

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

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

    const v3, 0x7f090147

    .line 6
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    const/16 v4, 0x8

    .line 7
    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    const v3, 0x7f090114

    .line 8
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 9
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    const/4 v4, 0x1

    .line 10
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 11
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setEnabled(Z)V

    const/4 v4, 0x0

    .line 12
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 13
    new-instance v4, Lcom/e39/ak/e39ibus/app/v1$t;

    invoke-direct {v4, p0}, Lcom/e39/ak/e39ibus/app/v1$t;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 14
    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$u;

    invoke-direct {v2, p0, v0}, Lcom/e39/ak/e39ibus/app/v1$u;-><init>(Lcom/e39/ak/e39ibus/app/v1;Landroid/app/AlertDialog;)V

    invoke-virtual {v3, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09042b

    .line 15
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 16
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1202c7

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 17
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120017

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 19
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public d2()V
    .locals 5

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1202cc

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    const v3, 0x1090011

    invoke-direct {v1, v2, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12052f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120530

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120531

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120532

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120533

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120534

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 11
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->h0:Z

    if-eqz v2, :cond_1

    .line 12
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v3, 0x2d5ee2a738230125L    # 3.79047847247154E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide v2, 0x2d5ee2a038230125L    # 3.7904653637777467E-90

    .line 13
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-wide v2, 0x2d5ee29738230125L    # 3.79044850974287E-90

    .line 14
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    const-wide v2, 0x2d5ee28538230125L    # 3.790414801673116E-90

    .line 15
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 16
    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$d;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/v1$d;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 17
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public e2()V
    .locals 4

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1203ae

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    const v3, 0x1090011

    invoke-direct {v1, v2, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12052f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120530

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120531

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120532

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120533

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120534

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-wide v2, 0x2d5ee2ae38230125L    # 3.790491581165333E-90

    .line 11
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 12
    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$c;

    invoke-direct {v2, p0, v1}, Lcom/e39/ak/e39ibus/app/v1$c;-><init>(Lcom/e39/ak/e39ibus/app/v1;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 13
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method g2()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    const v1, 0x7f1200af

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    const/high16 v1, 0x1040000

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->O0:Landroid/widget/Button;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->N0:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$n;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v1$n;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$o;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v1$o;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method h2()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    const v1, 0x7f12036f

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    const v1, 0x7f1203ab

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->O0:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->N0:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$p;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/v1$p;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    new-instance v2, Lcom/e39/ak/e39ibus/app/v1$q;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/v1$q;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-wide v2, 0x2d5ee0ec38230125L    # 3.7896488794214884E-90

    .line 7
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->W0:Ljava/lang/String;

    .line 8
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getCount()I

    move-result v0

    if-ge v1, v0, :cond_1

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060036

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public i2(Landroid/content/Context;)V
    .locals 6

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v1, 0x7f03000e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 3
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_0

    .line 4
    new-instance v4, Lcom/e39/ak/e39ibus/app/w2;

    invoke-direct {v4}, Lcom/e39/ak/e39ibus/app/w2;-><init>()V

    .line 5
    aget-object v5, v0, v3

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/w2;->c(Ljava/lang/String;)V

    .line 6
    invoke-virtual {v4, v2}, Lcom/e39/ak/e39ibus/app/w2;->b(Z)V

    .line 7
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 8
    :cond_0
    new-instance v0, Lcom/e39/ak/e39ibus/app/f2;

    invoke-direct {v0, p1, v2, v1}, Lcom/e39/ak/e39ibus/app/f2;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->J0:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public j2()[Ljava/lang/String;
    .locals 9

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x0

    const/16 v3, 0x13

    if-lt v1, v3, :cond_2

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v1

    .line 4
    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 5
    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5ee05938230125L    # 3.7893735968518325E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v2

    .line 6
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x15

    if-lt v7, v8, :cond_0

    .line 7
    invoke-static {v5}, Landroid/os/Environment;->isExternalStorageRemovable(Ljava/io/File;)Z

    move-result v5

    goto :goto_1

    :cond_0
    const-wide v7, 0x2d5ee05038230125L    # 3.7893567428169556E-90

    .line 8
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Lb/g/h/c;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    :goto_1
    if-eqz v5, :cond_1

    .line 9
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 10
    :catch_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 11
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 12
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 13
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_3
    return-object v1
.end method

.method public m2(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    .line 3
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$j;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/v1$j;-><init>(Lcom/e39/ak/e39ibus/app/v1;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method n2()V
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    const v1, 0x7f120240

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$f;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/v1$f;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public r2(Z)V
    .locals 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    iget-boolean v2, p0, Lcom/e39/ak/e39ibus/app/v1;->w1:Z

    const-wide/16 v3, 0x64

    const/4 v5, 0x3

    const/4 v6, 0x1

    if-nez v2, :cond_1

    if-le v1, v5, :cond_0

    const/4 v1, 0x1

    goto :goto_2

    .line 2
    :cond_0
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/t1/c;->i(Z)V

    .line 3
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 4
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 5
    :goto_2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/v1;->w1:Z

    const/4 v2, 0x0

    .line 6
    :goto_3
    iget v7, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    if-ge v2, v7, :cond_8

    const/4 v7, 0x6

    new-array v7, v7, [I

    if-eqz p1, :cond_2

    const/16 v8, 0x10

    aput v8, v7, v0

    goto :goto_4

    :cond_2
    const/16 v8, 0x20

    aput v8, v7, v0

    :goto_4
    const/4 v8, 0x2

    .line 7
    sget-object v9, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    aget v10, v9, v2

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput v10, v7, v8

    .line 8
    aget v8, v9, v2

    const v9, 0xff00

    and-int/2addr v8, v9

    shr-int/lit8 v8, v8, 0x8

    int-to-byte v8, v8

    aput v8, v7, v6

    const/4 v8, 0x0

    const/4 v9, 0x3

    const/4 v10, 0x0

    :goto_5
    const/16 v11, 0x17

    if-ge v8, v11, :cond_5

    .line 9
    sget-object v11, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v11, v11, v2

    aget-boolean v11, v11, v8

    if-eqz v11, :cond_3

    .line 10
    aget v11, v7, v9

    shl-int v12, v6, v10

    or-int/2addr v11, v12

    aput v11, v7, v9

    :cond_3
    const/4 v11, 0x7

    if-ne v10, v11, :cond_4

    add-int/lit8 v9, v9, 0x1

    const/4 v10, 0x0

    goto :goto_6

    :cond_4
    add-int/lit8 v10, v10, 0x1

    :goto_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_5
    const/4 v8, 0x0

    .line 11
    :goto_7
    iget-boolean v9, p0, Lcom/e39/ak/e39ibus/app/v1;->w1:Z

    if-nez v9, :cond_7

    if-nez v1, :cond_7

    if-le v8, v5, :cond_6

    const/4 v1, 0x1

    goto :goto_8

    .line 12
    :cond_6
    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/t1/c;->O([I)V

    add-int/lit8 v8, v8, 0x1

    .line 13
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_7

    :catch_1
    move-exception v9

    .line 14
    invoke-virtual {v9}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_7

    .line 15
    :cond_7
    :goto_8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/v1;->w1:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_8
    if-nez v1, :cond_9

    .line 16
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Landroidx/fragment/app/e;

    new-instance v0, Lcom/e39/ak/e39ibus/app/v1$h;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/v1$h;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_9

    .line 17
    :cond_9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/v1$i;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/v1$i;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_9
    return-void
.end method

.method s2(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f0900c4

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    const v0, 0x7f0900c3

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    .line 3
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->X0:Landroid/widget/ImageView;

    .line 4
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->Y0:Landroid/widget/ImageView;

    .line 5
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->Z0:Landroid/widget/ImageView;

    .line 6
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->a1:Landroid/widget/ImageView;

    .line 7
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->b1:Landroid/widget/ImageView;

    .line 8
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->c1:Landroid/widget/ImageView;

    .line 9
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->d1:Landroid/widget/ImageView;

    .line 10
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->e1:Landroid/widget/ImageView;

    .line 11
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->f1:Landroid/widget/ImageView;

    .line 12
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->g1:Landroid/widget/ImageView;

    .line 13
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->h1:Landroid/widget/ImageView;

    .line 14
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->i1:Landroid/widget/ImageView;

    .line 15
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->j1:Landroid/widget/ImageView;

    .line 16
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->k1:Landroid/widget/ImageView;

    .line 17
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->l1:Landroid/widget/ImageView;

    .line 18
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->m1:Landroid/widget/ImageView;

    .line 19
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->n1:Landroid/widget/ImageView;

    .line 20
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->o1:Landroid/widget/ImageView;

    .line 21
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->p1:Landroid/widget/ImageView;

    .line 22
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->q1:Landroid/widget/ImageView;

    .line 23
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->r1:Landroid/widget/ImageView;

    .line 24
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->s1:Landroid/widget/ImageView;

    .line 25
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->t1:Landroid/widget/ImageView;

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->X0:Landroid/widget/ImageView;

    const v0, 0x7f080199

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->Y0:Landroid/widget/ImageView;

    const v0, 0x7f080198

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->Z0:Landroid/widget/ImageView;

    const v0, 0x7f080197

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 29
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->a1:Landroid/widget/ImageView;

    const v0, 0x7f080196

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 30
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->b1:Landroid/widget/ImageView;

    const v0, 0x7f0801a7

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 31
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->c1:Landroid/widget/ImageView;

    const v0, 0x7f0801a6

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 32
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->d1:Landroid/widget/ImageView;

    const v0, 0x7f0801a5

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 33
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->e1:Landroid/widget/ImageView;

    const v0, 0x7f0801a4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 34
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->f1:Landroid/widget/ImageView;

    const v0, 0x7f080192

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 35
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->g1:Landroid/widget/ImageView;

    const v0, 0x7f080191

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 36
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->h1:Landroid/widget/ImageView;

    const v0, 0x7f08019b

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 37
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->i1:Landroid/widget/ImageView;

    const v0, 0x7f08019a

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 38
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->j1:Landroid/widget/ImageView;

    const v0, 0x7f0801a1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 39
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->k1:Landroid/widget/ImageView;

    const v0, 0x7f0801a0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 40
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->m1:Landroid/widget/ImageView;

    const v0, 0x7f08019e

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 41
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->l1:Landroid/widget/ImageView;

    const v0, 0x7f08019f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 42
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->o1:Landroid/widget/ImageView;

    const v0, 0x7f080193

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 43
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->n1:Landroid/widget/ImageView;

    const v0, 0x7f080195

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 44
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->p1:Landroid/widget/ImageView;

    const v0, 0x7f080194

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 45
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->r1:Landroid/widget/ImageView;

    const v0, 0x7f0801a2

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 46
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->q1:Landroid/widget/ImageView;

    const v0, 0x7f0801a3

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 47
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->s1:Landroid/widget/ImageView;

    const v0, 0x7f0801a8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 48
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1;->t1:Landroid/widget/ImageView;

    const v0, 0x7f08019d

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method t2([Z)V
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    const v1, 0x7f120240

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/v1$g;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/v1$g;-><init>(Lcom/e39/ak/e39ibus/app/v1;[Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public u2()Ljava/lang/String;
    .locals 6

    .line 1
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 3
    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    const-wide v2, 0x2d5ee1ec38230125L    # 3.790128283080209E-90

    .line 4
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-wide v2, 0x2d5ee1ea38230125L    # 3.790124537739125E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    const-wide v2, 0x2d5ee1b038230125L    # 3.7900159228476963E-90

    .line 6
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5ee1b338230125L    # 3.790021540859322E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v2, 0x0

    .line 7
    :goto_0
    iget v3, p0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    if-ge v2, v3, :cond_0

    const-wide v3, 0x2d5ee1a538230125L    # 3.7899953234717356E-90

    .line 8
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ee1a438230125L    # 3.7899934508011937E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-wide v3, 0x2d5ee19c38230125L    # 3.7899784694368587E-90

    .line 9
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ee19f38230125L    # 3.7899840874484843E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v3, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 10
    sget-object v3, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v3, v3, v2

    invoke-virtual {p0, v0, v3}, Lcom/e39/ak/e39ibus/app/v1;->X1(Lorg/xmlpull/v1/XmlSerializer;[Z)V

    const-wide v3, 0x2d5ee19638230125L    # 3.7899672334136075E-90

    .line 11
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ee19138230125L    # 3.789957870060898E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 12
    sget-object v3, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    aget v3, v3, v2

    mul-int/lit8 v3, v3, 0x64

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-wide v3, 0x2d5ee18f38230125L    # 3.7899541247198143E-90

    .line 13
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ee18e38230125L    # 3.7899522520492724E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-wide v3, 0x2d5ee18438230125L    # 3.7899335253438537E-90

    .line 14
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5ee18738230125L    # 3.7899391433554793E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_0
    const-wide v2, 0x2d5ee07f38230125L    # 3.789444758332424E-90

    .line 15
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5ee07e38230125L    # 3.789442885661882E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 16
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 17
    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    const p3, 0x7f0c005b

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090255

    .line 2
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    check-cast p2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/e;->J()Landroidx/appcompat/app/a;

    move-result-object p2

    const p3, 0x7f120514

    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroidx/appcompat/app/a;->y(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 4
    invoke-virtual {p2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 5
    :goto_0
    sget p2, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    invoke-static {p1, v0, p2, v0, v0}, Lcom/e39/ak/e39ibus/app/c1;->i2(Landroid/view/View;IIII)V

    .line 6
    new-instance p2, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    .line 7
    new-instance p2, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p3

    const v1, 0x1090003

    invoke-direct {p2, p3, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    .line 8
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {p3, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 9
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    sput-object p2, Lcom/e39/ak/e39ibus/app/v1;->I0:Ljava/util/ArrayList;

    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/v1;->g0:Landroid/content/SharedPreferences;

    const p2, 0x7f090481

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->P0:Landroid/widget/EditText;

    const p2, 0x7f09019f

    .line 12
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->O0:Landroid/widget/Button;

    const p2, 0x7f0900ca

    .line 13
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->M0:Landroid/widget/Button;

    const p2, 0x7f0903ab

    .line 14
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    const p2, 0x7f09034c

    .line 15
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    const p2, 0x7f09025f

    .line 16
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->N0:Landroid/widget/Button;

    const p2, 0x7f090416

    .line 17
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->J0:Landroid/widget/Spinner;

    .line 18
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->P0:Landroid/widget/EditText;

    const/4 p3, 0x1

    new-array p3, p3, [Landroid/text/InputFilter;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c2;

    const-wide v2, 0x2d5ee39d38230125L    # 3.7909391494248416E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5ee39f38230125L    # 3.7909428947659253E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/e39/ak/e39ibus/app/c2;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    aput-object v1, p3, v0

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 19
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->P0:Landroid/widget/EditText;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$v;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$v;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 20
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->M0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$w;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$w;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 21
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->O0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$x;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$x;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 22
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->O0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$y;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$y;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 23
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->K0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$z;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$z;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 24
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->N0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$a0;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$a0;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 25
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$b0;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$b0;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 26
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$c0;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$c0;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 27
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    new-instance p3, Lcom/e39/ak/e39ibus/app/v1$a;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/v1$a;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 28
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    .line 29
    invoke-virtual {p0, p2}, Lcom/e39/ak/e39ibus/app/v1;->i2(Landroid/content/Context;)V

    .line 30
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/v1;->T1()V

    .line 31
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/v1;->s2(Landroid/view/View;)V

    return-object p1
.end method

.class public final Lcom/e39/ak/e39ibus/app/u2;
.super Landroidx/fragment/app/Fragment;
.source "SportMode.kt"


# instance fields
.field private A0:Landroid/widget/TextView;

.field private B0:Landroid/widget/TextView;

.field private C0:Landroid/widget/TextView;

.field private D0:Landroid/widget/TextView;

.field private E0:Landroid/widget/TextView;

.field private F0:Landroid/widget/TextView;

.field private G0:Landroid/widget/TextView;

.field private H0:Landroid/widget/TextView;

.field private I0:Landroid/widget/Button;

.field private J0:J

.field private K0:Z

.field private L0:Z

.field private M0:Z

.field private N0:I

.field private O0:I

.field private P0:Z

.field private Q0:Landroid/widget/TextView;

.field private R0:Landroid/widget/TextClock;

.field private S0:I

.field private T0:I

.field private U0:Z

.field private V0:I

.field private final W0:Lcom/e39/ak/e39ibus/app/u2$a;

.field private X0:I

.field private Y0:I

.field private Z0:J

.field private final a1:Landroid/view/animation/Animation;

.field private c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private h0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private i0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

.field private m0:Landroid/widget/ImageView;

.field private n0:I

.field private final o0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private p0:Z

.field private q0:Z

.field private r0:Landroid/content/SharedPreferences;

.field private s0:Landroid/view/ViewGroup;

.field private t0:Landroid/widget/ImageView;

.field private u0:Landroid/widget/TextView;

.field private v0:Landroid/widget/TextView;

.field private w0:Landroid/widget/TextView;

.field private x0:Landroid/widget/TextView;

.field private y0:Landroid/widget/TextView;

.field private z0:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->o0:Ljava/util/ArrayList;

    const/16 v0, 0x64

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    const/4 v0, 0x3

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/u2;->S0:I

    const/4 v0, 0x1

    .line 5
    iput v0, p0, Lcom/e39/ak/e39ibus/app/u2;->T0:I

    .line 6
    new-instance v0, Lcom/e39/ak/e39ibus/app/u2$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/u2$a;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->W0:Lcom/e39/ak/e39ibus/app/u2$a;

    .line 7
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->a1:Landroid/view/animation/Animation;

    return-void
.end method

.method public static synthetic A2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->y3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final A3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f81de38230125L    # 3.8668066510878996E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p0

    const-wide v0, 0x2d5f81d738230125L    # 3.8667935423941064E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p0

    const-wide v0, 0x2d5f81ae38230125L    # 3.8667167629018895E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    new-instance p1, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    const v0, 0x7f090178

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/x;->i()I

    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic B2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->q3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method private static final B3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f819438230125L    # 3.8666680734678007E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->X1()V

    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic C2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->h3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic D2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->A3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic E2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->j3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic F2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->i3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic G2(Lcom/e39/ak/e39ibus/app/u2;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/e39/ak/e39ibus/app/u2;->V1(Lcom/e39/ak/e39ibus/app/u2;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic H2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->s3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic I2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->o3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic J2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->w3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final J3(Lcom/e39/ak/e39ibus/app/u2;ZLcom/github/anastr/speedviewlib/PointerSpeedometer;F)V
    .locals 2

    const-wide v0, 0x2d5f80e138230125L    # 3.8663328654408047E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5f80de38230125L    # 3.866327247429179E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-boolean p0, p0, Lcom/e39/ak/e39ibus/app/u2;->q0:Z

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const-wide/16 p0, 0x1f4

    .line 2
    invoke-virtual {p2, p3, p0, p1}, Lcom/github/anastr/speedviewlib/a;->B(FJ)V

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x1770

    .line 3
    invoke-virtual {p2, p3, p0, p1}, Lcom/github/anastr/speedviewlib/a;->B(FJ)V

    goto :goto_0

    :cond_1
    const-wide/16 p0, 0x0

    .line 4
    invoke-virtual {p2, p3, p0, p1}, Lcom/github/anastr/speedviewlib/a;->B(FJ)V

    :goto_0
    return-void
.end method

.method public static synthetic K2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->m3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic L2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->k3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic M2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->z3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final M3(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    const-wide v0, 0x2d5f80cd38230125L    # 3.866295412029967E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5f80c738230125L    # 3.866284176006716E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static synthetic N2(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/u2;->T3(Lcom/e39/ak/e39ibus/app/u2;)V

    return-void
.end method

.method public static synthetic O2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->g3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic P2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->l3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic Q2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->p3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method private static final Q3(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 2

    const-wide v0, 0x2d5f80bd38230125L    # 3.866265449301297E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/widget/TextView;->clearAnimation()V

    return-void
.end method

.method public static synthetic R2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->r3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final R3(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 7

    const-wide v0, 0x2d5f80ba38230125L    # 3.8662598312896715E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 2
    :cond_0
    :goto_0
    iget-boolean v2, p0, Lcom/e39/ak/e39ibus/app/u2;->L0:Z

    if-eqz v2, :cond_1

    const/16 v2, 0x64

    int-to-long v2, v2

    add-long/2addr v2, v0

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 5
    iget-wide v2, p0, Lcom/e39/ak/e39ibus/app/u2;->J0:J

    sub-long v2, v0, v2

    invoke-virtual {p0, v2, v3}, Lcom/e39/ak/e39ibus/app/u2;->U3(J)Ljava/lang/String;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static synthetic S2(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/u2;->R3(Lcom/e39/ak/e39ibus/app/u2;)V

    return-void
.end method

.method public static synthetic T2(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/u2;->Q3(Lcom/e39/ak/e39ibus/app/u2;)V

    return-void
.end method

.method private static final T3(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 2

    const-wide v0, 0x2d5f80b338230125L    # 3.8662467225958784E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->I0:Landroid/widget/Button;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->t0:Landroid/widget/ImageView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/widget/TextView;->clearAnimation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static final U1(Le/t/d/s;Landroid/widget/TextView;Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 4

    const-wide v0, 0x2d5f80a138230125L    # 3.8662130145261246E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5f809838230125L    # 3.8661961604912477E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5f808b38230125L    # 3.8661718157742033E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x1

    .line 1
    iput p3, p0, Le/t/d/s;->b:I

    const-wide v0, 0x2d5f808038230125L    # 3.8661512163982427E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3
    :goto_0
    iget-object p1, p2, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5f808338230125L    # 3.8661568344098683E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Le/t/d/s;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f877738230125L    # 3.869490187974409E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5f877638230125L    # 3.8694883153038673E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 4
    iget-object p1, p2, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5f877138230125L    # 3.869478951951158E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Le/t/d/s;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f876538230125L    # 3.8694564799046553E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    iget p1, p0, Le/t/d/s;->b:I

    add-int/2addr p1, p3

    iput p1, p0, Le/t/d/s;->b:I

    goto :goto_0

    .line 6
    :cond_0
    iget-object p0, p2, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-wide p1, 0x2d5f876438230125L    # 3.8694546072341135E-90

    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide p2, 0x2d5f875838230125L    # 3.869432135187611E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static synthetic U2(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->M3(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method private static final V1(Lcom/e39/ak/e39ibus/app/u2;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 2

    const-wide v0, 0x2d5f875b38230125L    # 3.8694377531992366E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5f875038230125L    # 3.869417153823276E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p4}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5f874138230125L    # 3.8693890637651478E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p4}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    .line 2
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5f873438230125L    # 3.8693647190481034E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    iget p4, p0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5f872b38230125L    # 3.8693478650132265E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    iget p4, p0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->A0:Landroid/widget/TextView;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget p4, p0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5f871c38230125L    # 3.8693197749550983E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p4, p0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide p1, 0x2d5f871838230125L    # 3.869312284272931E-90

    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static synthetic V2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->v3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final W1(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static synthetic W2(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->W1(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic X2(Lcom/e39/ak/e39ibus/app/u2;ZLcom/github/anastr/speedviewlib/PointerSpeedometer;F)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/u2;->J3(Lcom/e39/ak/e39ibus/app/u2;ZLcom/github/anastr/speedviewlib/PointerSpeedometer;F)V

    return-void
.end method

.method public static synthetic Y2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->n3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method private static final Z1(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 3

    const-wide v0, 0x2d5f80a838230125L    # 3.8662261232199177E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->a1:Landroid/view/animation/Animation;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->K0:Z

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->a1:Landroid/view/animation/Animation;

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->a1:Landroid/view/animation/Animation;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->a1:Landroid/view/animation/Animation;

    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setRepeatMode(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->a1:Landroid/view/animation/Animation;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static synthetic Z2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->B3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->u3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic b3(Le/t/d/s;Landroid/widget/TextView;Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/u2;->U1(Le/t/d/s;Landroid/widget/TextView;Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final f3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f811638230125L    # 3.866432116979524E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d3()V

    return-void
.end method

.method private static final g3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f810f38230125L    # 3.866419008285731E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d3()V

    return-void
.end method

.method private static final h3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f818d38230125L    # 3.8666549647740075E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->X1()V

    const/4 p0, 0x1

    return p0
.end method

.method private static final i3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f818a38230125L    # 3.866649346762382E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->X1()V

    const/4 p0, 0x1

    return p0
.end method

.method private static final j3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f818338230125L    # 3.8666362380685888E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->X1()V

    const/4 p0, 0x1

    return p0
.end method

.method private static final k3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f807838230125L    # 3.8661362350339076E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->X1()V

    const/4 p0, 0x1

    return p0
.end method

.method private static final l3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f807138230125L    # 3.8661231263401145E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->X1()V

    const/4 p0, 0x1

    return p0
.end method

.method private static final m3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 2

    const-wide v0, 0x2d5f806e38230125L    # 3.866117508328489E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->X1()V

    const/4 p0, 0x1

    return p0
.end method

.method private static final n3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 3

    const-wide v0, 0x2d5f806738230125L    # 3.8661043996346957E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5f805c38230125L    # 3.866083800258735E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f805738230125L    # 3.8660744369060257E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v0, 0x2d5f805138230125L    # 3.8660632008827744E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final o3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 3

    const-wide v0, 0x2d5f804d38230125L    # 3.866055710200607E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5f804a38230125L    # 3.8660500921889813E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f803c38230125L    # 3.866023874801395E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v0, 0x2d5f803e38230125L    # 3.866027620142479E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final p3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 3

    const-wide v0, 0x2d5f803a38230125L    # 3.8660201294603113E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5f803338230125L    # 3.866007020766518E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f802a38230125L    # 3.8659901667316412E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v0, 0x2d5f802438230125L    # 3.86597893070839E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final q3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)Z
    .locals 3

    const-wide v0, 0x2d5f802038230125L    # 3.8659714400262225E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5f801938230125L    # 3.8659583313324293E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f800d38230125L    # 3.865935859285927E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v0, 0x2d5f800c38230125L    # 3.865933986615385E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final r3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f810438230125L    # 3.8663984089097704E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d3()V

    return-void
.end method

.method private static final s3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f800838230125L    # 3.8659264959332174E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->I0:Landroid/widget/Button;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->t0:Landroid/widget/ImageView;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v0, 0x2d5f800138230125L    # 3.8659133872394243E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v0, 0x2d5f80ff38230125L    # 3.866389045557061E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 7
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/u2;->M0:Z

    return-void
.end method

.method private static final t3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f80f538230125L    # 3.8663703188516423E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->T1()V

    :cond_0
    return-void
.end method

.method private static final u3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f80f238230125L    # 3.8663647008400166E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/u2;->M0:Z

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->S3()V

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v0, 0x2d5f80eb38230125L    # 3.8663515921462235E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {p0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static final v3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f81fd38230125L    # 3.8668647038746977E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d3()V

    return-void
.end method

.method public static synthetic w2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->f3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final w3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f81fa38230125L    # 3.866859085863072E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d3()V

    return-void
.end method

.method public static synthetic x2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->t3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final x3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f81f338230125L    # 3.866845977169279E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d3()V

    return-void
.end method

.method public static synthetic y2(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/u2;->x3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V

    return-void
.end method

.method private static final y3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f81e838230125L    # 3.8668253777933183E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d3()V

    return-void
.end method

.method public static synthetic z2(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/u2;->Z1(Lcom/e39/ak/e39ibus/app/u2;)V

    return-void
.end method

.method private static final z3(Lcom/e39/ak/e39ibus/app/u2;Landroid/view/View;)V
    .locals 2

    const-wide v0, 0x2d5f81e138230125L    # 3.866812269099525E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->c3()V

    return-void
.end method


# virtual methods
.method public final C3(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/u2;->p0:Z

    return-void
.end method

.method public final D3(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/u2;->q0:Z

    return-void
.end method

.method public final E3(J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/e39/ak/e39ibus/app/u2;->Z0:J

    return-void
.end method

.method public final F3(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/e39/ak/e39ibus/app/u2;->X0:I

    return-void
.end method

.method public final G3(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/e39/ak/e39ibus/app/u2;->n0:I

    return-void
.end method

.method public final H3(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/e39/ak/e39ibus/app/u2;->Y0:I

    return-void
.end method

.method public final I3(FLcom/github/anastr/speedviewlib/PointerSpeedometer;Z)V
    .locals 2

    const-wide v0, 0x2d5e782f38230125L    # 3.7394369641821436E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/n0;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/e39/ak/e39ibus/app/n0;-><init>(Lcom/e39/ak/e39ibus/app/u2;ZLcom/github/anastr/speedviewlib/PointerSpeedometer;F)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public final K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V
    .locals 2

    const-wide v0, 0x2d5f82bf38230125L    # 3.867228001959822E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v0, 0x77000000

    add-int/2addr v0, p2

    .line 1
    invoke-virtual {p1, v0}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setPointerColor(I)V

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p1, v1}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setCenterCircleColor(I)V

    .line 3
    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/github/anastr/speedviewlib/e/c/c;->m(I)V

    .line 4
    invoke-virtual {p1, p2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setSpeedometerColor(I)V

    return-void
.end method

.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->W0:Lcom/e39/ak/e39ibus/app/u2$a;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->S3()V

    return-void
.end method

.method public final L3(Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 2

    const-wide v0, 0x2d5e782338230125L    # 3.739414492135641E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v0, 0x2d5e781e38230125L    # 3.7394051287829317E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j0;

    invoke-direct {v1, p2, p1}, Lcom/e39/ak/e39ibus/app/j0;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final N3()V
    .locals 10

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/a;->s2(F)F

    move-result v0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v1

    int-to-float v1, v1

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float v3, v3, v0

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 8
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 9
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v4, 0x2d5f812538230125L    # 3.8664602070376523E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const v4, 0x3f266666    # 0.65f

    const v5, 0x3f333333    # 0.7f

    const/4 v6, 0x1

    if-ne v2, v6, :cond_0

    .line 10
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 11
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    mul-float v6, v0, v5

    invoke-virtual {v2, v6}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 12
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    mul-float v7, v0, v4

    invoke-virtual {v2, v7}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 13
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->E0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v8, 0x3f23d70a    # 0.64f

    mul-float v9, v0, v8

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 14
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 15
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->E0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    mul-float v1, v1, v8

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 16
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 17
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->D0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 18
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->A0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 19
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->I0:Landroid/widget/Button;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 20
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->G0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 21
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->y0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 22
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 23
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->F0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 24
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->x0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 25
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 26
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->H0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 27
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->z0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 28
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 29
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 30
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v6}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 31
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v7}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 32
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 33
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v6}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 34
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v7}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    goto :goto_0

    .line 35
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    mul-float v2, v0, v5

    invoke-virtual {v1, v2}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 36
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 37
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    mul-float v2, v0, v4

    invoke-virtual {v1, v2}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 38
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 39
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 40
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v2, 0x3f666666    # 0.9f

    mul-float v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 41
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 42
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 43
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 44
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    mul-float v5, v5, v0

    invoke-virtual {v1, v5}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 45
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 46
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    mul-float v0, v0, v4

    invoke-virtual {v1, v0}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 47
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v5}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 48
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 49
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 50
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v5}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 51
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 52
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 53
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v5}, Lcom/github/anastr/speedviewlib/a;->setUnitTextSize(F)V

    .line 54
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextSize(F)V

    .line 55
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/github/anastr/speedviewlib/a;->setTextSize(F)V

    .line 56
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v2, 0x7f1201d9

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5f811538230125L    # 3.8664302443089823E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v0, v0

    div-float/2addr v1, v0

    float-to-double v0, v1

    const-wide/high16 v2, 0x4004000000000000L    # 2.5

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-float v0, v0

    .line 58
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->R0:Landroid/widget/TextClock;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextClock;->setTextSize(F)V

    .line 59
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->Q0:Landroid/widget/TextView;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    return-void
.end method

.method public final O3()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v1, 0x7f120255

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5f820f38230125L    # 3.8668984119444515E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v1, 0x2d5f820a38230125L    # 3.866889048591742E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x7f060033

    if-eqz v1, :cond_0

    const v2, 0x7f0600d0

    const v1, 0x7f0801dc

    goto/16 :goto_0

    :cond_0
    const-wide v3, 0x2d5f820638230125L    # 3.8668815579095746E-90

    .line 3
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v2, 0x7f060023

    const v1, 0x7f0801d9

    goto :goto_0

    :cond_1
    const-wide v3, 0x2d5f82fd38230125L    # 3.8673441075334182E-90

    .line 4
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v2, 0x7f0600e4

    const v1, 0x7f0801dd

    goto :goto_0

    :cond_2
    const-wide v3, 0x2d5f82fb38230125L    # 3.8673403621923345E-90

    .line 5
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const v2, 0x7f060067

    const v1, 0x7f0801da

    goto :goto_0

    :cond_3
    const-wide v3, 0x2d5f82f138230125L    # 3.8673216354869157E-90

    .line 6
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const v2, 0x7f0600e5

    const v1, 0x7f0801de

    goto :goto_0

    :cond_4
    const-wide v3, 0x2d5f82ee38230125L    # 3.86731601747529E-90

    .line 7
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const v1, 0x7f0801db

    goto :goto_0

    :cond_5
    const v1, 0x7f0801d7

    .line 8
    :goto_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v3, v4, :cond_6

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getColor(I)I

    move-result v2

    goto :goto_1

    .line 10
    :cond_6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    :goto_1
    const/16 v5, 0x15

    if-lt v3, v5, :cond_8

    .line 11
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->I0:Landroid/widget/Button;

    if-eqz v5, :cond_7

    .line 12
    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_7
    if-eqz v5, :cond_8

    .line 13
    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 14
    :cond_8
    :goto_2
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, v5, v2}, Lcom/e39/ak/e39ibus/app/u2;->K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V

    .line 15
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, v5, v2}, Lcom/e39/ak/e39ibus/app/u2;->K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V

    .line 16
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, v5, v2}, Lcom/e39/ak/e39ibus/app/u2;->K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V

    .line 17
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, v5, v2}, Lcom/e39/ak/e39ibus/app/u2;->K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V

    .line 18
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, v5, v2}, Lcom/e39/ak/e39ibus/app/u2;->K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V

    .line 19
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, v5, v2}, Lcom/e39/ak/e39ibus/app/u2;->K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V

    .line 20
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, v5, v2}, Lcom/e39/ak/e39ibus/app/u2;->K3(Lcom/github/anastr/speedviewlib/PointerSpeedometer;I)V

    .line 21
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v6, 0x7f120215

    invoke-virtual {p0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5f82e438230125L    # 3.8672972907698713E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const-wide v6, 0x2d5f82e138230125L    # 3.8672916727582457E-90

    .line 22
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    const/4 v6, 0x0

    const v7, 0x7f060022

    if-lt v3, v4, :cond_b

    .line 23
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/u2;->I0:Landroid/widget/Button;

    if-eqz v3, :cond_9

    .line 24
    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 25
    :cond_9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 26
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 27
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 28
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 29
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 30
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 31
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 32
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 33
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 34
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 35
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 36
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 37
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 38
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 39
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 40
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 41
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 42
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 43
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 44
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 45
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 46
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v3, 0x2d5f82df38230125L    # 3.867287927417162E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_a

    .line 47
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 48
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 49
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 50
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->x0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 51
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->y0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->z0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->A0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 56
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->D0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 57
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->E0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 58
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->F0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 59
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->G0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->H0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 61
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->Q0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->R0:Landroid/widget/TextClock;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextClock;->setTextColor(I)V

    goto/16 :goto_3

    .line 63
    :cond_b
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 64
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 65
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 66
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 67
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 68
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setTextColor(I)V

    .line 69
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 70
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 71
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 72
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 73
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 74
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 75
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setSpeedTextColor(I)V

    .line 76
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 77
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 78
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 79
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 80
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 81
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 82
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/github/anastr/speedviewlib/a;->setUnitTextColor(I)V

    .line 83
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v3, 0x2d5f82cf38230125L    # 3.867257964688492E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_c

    .line 84
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 87
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->x0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->y0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->z0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->A0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->D0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->E0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->F0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->G0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->H0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 98
    :cond_c
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->Q0:Landroid/widget/TextView;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 99
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->R0:Landroid/widget/TextClock;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextClock;->setTextColor(I)V

    .line 100
    :cond_d
    :goto_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    int-to-float v1, v5

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 101
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 102
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 103
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 104
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 105
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 106
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    .line 107
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->h0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->i0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    if-eqz v0, :cond_e

    .line 108
    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    const v1, 0x772660f4

    invoke-virtual {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c;->m(I)V

    .line 109
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->i0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    const/high16 v1, 0x77000000

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Lcom/github/anastr/speedviewlib/e/c/c;->m(I)V

    .line 110
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->h0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getIndicator()Lcom/github/anastr/speedviewlib/e/c/c;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/github/anastr/speedviewlib/e/c/c;->m(I)V

    :cond_e
    return-void
.end method

.method public final P3()V
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/u2;->J0:J

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/i0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/i0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->K0:Z

    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->L0:Z

    const-wide/16 v0, 0x0

    .line 5
    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/u2;->U3(J)Ljava/lang/String;

    .line 6
    new-instance v0, Ljava/lang/Thread;

    .line 7
    new-instance v1, Lcom/e39/ak/e39ibus/app/h0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/h0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    .line 8
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 9
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public Q0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->o0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->w1()Landroid/view/View;

    move-result-object v0

    const-wide v1, 0x2d5e719938230125L    # 3.736279641648539E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/u2;->e3(Landroid/view/View;)V

    const-wide v0, 0x2d5e718f38230125L    # 3.7362609149431204E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e718138230125L    # 3.736234697555534E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 6
    :goto_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5e707838230125L    # 3.7357384398619368E-90

    .line 7
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e705438230125L    # 3.735671023722429E-90

    .line 8
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e702f38230125L    # 3.7356017349123798E-90

    .line 9
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->W0:Lcom/e39/ak/e39ibus/app/u2$a;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public final S3()V
    .locals 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->L0:Z

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->M0:Z

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->K0:Z

    .line 4
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/c0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public final T1()V
    .locals 25

    move-object/from16 v0, p0

    .line 1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f1202eb

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const v4, 0x7f12048b

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5
    new-instance v5, Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 6
    new-instance v6, Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 7
    new-instance v7, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 8
    new-instance v8, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-wide v9, 0x2d5f816438230125L    # 3.8665781852817906E-90

    .line 9
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    sget-object v9, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v9, 0x1000

    .line 11
    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v10, 0x3

    .line 12
    invoke-virtual {v5, v10}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 13
    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 14
    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setRawInputType(I)V

    const/4 v9, 0x1

    .line 15
    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 16
    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setMaxLines(I)V

    new-array v11, v9, [Landroid/text/InputFilter;

    .line 17
    new-instance v12, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v12, v10}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v13, 0x0

    aput-object v12, v11, v13

    .line 18
    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 19
    invoke-virtual {v6, v11}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 20
    iget v11, v0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 21
    iget v11, v0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 22
    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 23
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 24
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 25
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 26
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 27
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 28
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 29
    new-instance v7, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 30
    new-instance v7, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance v8, Le/t/d/s;

    invoke-direct {v8}, Le/t/d/s;-><init>()V

    iput v9, v8, Le/t/d/s;->b:I

    const-wide v11, 0x2d5f816038230125L    # 3.866570694599623E-90

    .line 32
    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    .line 33
    :goto_0
    iget-object v12, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v12}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v15, 0x2d5f816338230125L    # 3.8665763126112487E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v8, Le/t/d/s;->b:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const-wide v15, 0x2d5f815738230125L    # 3.866553840564746E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v12, v14, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v14, 0x2d5f815638230125L    # 3.8665519678942043E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    const/4 v10, 0x2

    invoke-static {v12, v14, v13, v10, v15}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    const/4 v14, 0x4

    if-nez v12, :cond_1

    .line 34
    iget-object v12, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v12}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v17, 0x2d5f815138230125L    # 3.866542604541495E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v8, Le/t/d/s;->b:I

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-wide v17, 0x2d5f814538230125L    # 3.8665201324949924E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v12, v10, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-array v10, v9, [Ljava/lang/String;

    const-wide v17, 0x2d5f814438230125L    # 3.8665182598244505E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v13

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x6

    const/16 v24, 0x0

    move-object/from16 v20, v10

    invoke-static/range {v19 .. v24}, Le/y/f;->H(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v10

    const-wide v17, 0x2d5f814638230125L    # 3.8665220051655343E-90

    .line 35
    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v17, 0x2d5f813838230125L    # 3.866495787777948E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Le/t/d/s;->b:I

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v17, 0x2d5f812c38230125L    # 3.8664733157314455E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v14, :cond_0

    .line 37
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v14, 0x2d5f812938230125L    # 3.86646769771982E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v12, 0x20

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v14, 0x2

    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v15, 0x3

    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0xa

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v11, v3

    goto :goto_1

    :cond_0
    const/16 v12, 0x20

    const/4 v15, 0x3

    .line 38
    :goto_1
    iget v3, v8, Le/t/d/s;->b:I

    add-int/2addr v3, v9

    iput v3, v8, Le/t/d/s;->b:I

    const/16 v3, 0x20

    const/4 v10, 0x3

    goto/16 :goto_0

    .line 39
    :cond_1
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 41
    new-instance v3, Lcom/e39/ak/e39ibus/app/r0;

    invoke-direct {v3, v8, v7, v0}, Lcom/e39/ak/e39ibus/app/r0;-><init>(Le/t/d/s;Landroid/widget/TextView;Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 43
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 44
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v2, 0x104000a

    .line 46
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/t;

    invoke-direct {v3, v0, v5, v6}, Lcom/e39/ak/e39ibus/app/t;-><init>(Lcom/e39/ak/e39ibus/app/u2;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v2, 0x1040000

    .line 47
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/e39/ak/e39ibus/app/m0;->b:Lcom/e39/ak/e39ibus/app/m0;

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 48
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public final U3(J)Ljava/lang/String;
    .locals 5

    .line 1
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    if-eqz p2, :cond_4

    iget-boolean p2, p0, Lcom/e39/ak/e39ibus/app/u2;->L0:Z

    if-eqz p2, :cond_4

    .line 3
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x2

    const/4 v1, 0x3

    if-le p2, v1, :cond_1

    .line 4
    sget-object p2, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v2, 0x2d5f835038230125L    # 3.867499539188394E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    .line 5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5f834d38230125L    # 3.8674939211767684E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2e

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f831e38230125L    # 3.8674059056613E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    .line 6
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5f83eb38230125L    # 3.867789803122385E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f83b438230125L    # 3.8676868062425817E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    .line 7
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-le p2, v0, :cond_3

    .line 8
    sget-object p2, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v2, 0x2d5f838138230125L    # 3.867591300044946E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 9
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5f838238230125L    # 3.867593172715488E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f827f38230125L    # 3.8671081510451417E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 10
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5f824838230125L    # 3.8670051541653385E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5f824538230125L    # 3.866999536153713E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const-wide v0, 0x2d5f821638230125L    # 3.8669115206382447E-90

    .line 11
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    .line 12
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5f821238230125L    # 3.866904029956077E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 13
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {p2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 14
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {p2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/u2;->L3(Ljava/lang/String;Landroid/widget/TextView;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 15
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_1
    return-object p1
.end method

.method public final X1()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-wide v1, 0x2d5e7cf038230125L    # 3.7417160042316078E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v1, 0x2d5e7ccf38230125L    # 3.741654206103726E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    .line 3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v3, 0x2d5e7cbf38230125L    # 3.741624243375056E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 4
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v2, 0x2d5e7caf38230125L    # 3.7415942806463858E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    :goto_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v0

    const-wide v1, 0x2d5e7c9f38230125L    # 3.7415643179177158E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    const-wide v1, 0x2d5f837638230125L    # 3.8675707006689853E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x7f090178

    .line 7
    new-instance v2, Lcom/e39/ak/e39ibus/app/u2;

    invoke-direct {v2}, Lcom/e39/ak/e39ibus/app/u2;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    return-void
.end method

.method public final Y1(I)V
    .locals 8

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    if-eqz v0, :cond_0

    if-lt p1, v0, :cond_1

    :cond_0
    if-nez v0, :cond_2

    if-nez p1, :cond_2

    :cond_1
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/u2;->L0:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/u2;->K0:Z

    if-nez v1, :cond_2

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/m;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/m;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    :cond_2
    const/4 v1, 0x2

    if-lt p1, v0, :cond_4

    .line 3
    iget-boolean v2, p0, Lcom/e39/ak/e39ibus/app/u2;->L0:Z

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lcom/e39/ak/e39ibus/app/u2;->K0:Z

    if-eqz v2, :cond_4

    if-eqz v0, :cond_3

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->P3()V

    goto/16 :goto_0

    :cond_3
    if-le p1, v1, :cond_6

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->P3()V

    goto/16 :goto_0

    :cond_4
    if-le p1, v0, :cond_6

    .line 6
    iget v0, p0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    if-lt p1, v0, :cond_6

    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/u2;->L0:Z

    if-eqz p1, :cond_6

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/e39/ak/e39ibus/app/u2;->J0:J

    sub-long/2addr v2, v4

    .line 8
    invoke-virtual {p0, v2, v3}, Lcom/e39/ak/e39ibus/app/u2;->U3(J)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x2d5f82b338230125L    # 3.8672055299133193E-90

    .line 9
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5f82a538230125L    # 3.867179312525733E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->S3()V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v2, 0x2d5f82a038230125L    # 3.8671699491730237E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0x3b

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    const/4 v2, 0x0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    .line 12
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5f829438230125L    # 3.867147477126521E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5f828838230125L    # 3.8671250050800186E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5f828b38230125L    # 3.8671306230916443E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v3, v5, v0, v1, v6}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5f828a38230125L    # 3.8671287504211024E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-wide v0, 0x2d5f817e38230125L    # 3.8666268747158794E-90

    .line 14
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5f817038230125L    # 3.866600657328293E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_0
    return-void
.end method

.method public final a2()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->o0:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final b2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final c2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final c3()V
    .locals 13

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->p0:Z

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v2, 0x64

    const-wide/16 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 3
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v8, 0x64

    const-wide/16 v9, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v1, 0x64

    const-wide/16 v2, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 5
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v6}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v7, 0x64

    const-wide/16 v8, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v1, 0x64

    const-wide/16 v2, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 7
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v6}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v7, 0x64

    const-wide/16 v8, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/16 v1, 0x64

    const-wide/16 v2, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 9
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 10
    new-instance v1, Lcom/e39/ak/e39ibus/app/u2$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/u2$b;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    const-wide/16 v2, 0x7d0

    .line 11
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public final d2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final d3()V
    .locals 4

    .line 1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const-class v2, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-wide v1, 0x2d5f835c38230125L    # 3.8675220112348965E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5f835138230125L    # 3.867501411858936E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3
    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->O1(Landroid/content/Intent;)V

    return-void
.end method

.method public final e2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final e3(Landroid/view/View;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0x2d5e700638230125L    # 3.735524955420163E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, 0x7f0901fa

    .line 1
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e70fd38230125L    # 3.7359875050440064E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901f8

    .line 2
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e70aa38230125L    # 3.7358320733890306E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901f6

    .line 3
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e775338230125L    # 3.7390249766629307E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901fc

    .line 4
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e77f838230125L    # 3.7393339673023404E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901f2

    .line 5
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e77a138230125L    # 3.739171044965197E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901f4

    .line 6
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e764e38230125L    # 3.738536209651501E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901f5

    .line 7
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e76f738230125L    # 3.738852690973078E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f090264

    .line 8
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v3, 0x2d5e769c38230125L    # 3.7386822779537672E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->m0:Landroid/widget/ImageView;

    .line 9
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 10
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 11
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 12
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 13
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 14
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 15
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 16
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget v4, Lcom/e39/ak/e39ibus/app/j2/a;->E0:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 17
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->r:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 18
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->a:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 19
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v4, 0x2d5e756238230125L    # 3.738094259403618E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v4, 0x7f120203

    if-eqz v2, :cond_0

    .line 20
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e755f38230125L    # 3.7380886413919923E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    goto :goto_0

    .line 21
    :cond_0
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e755b38230125L    # 3.7380811507098248E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    .line 22
    :goto_0
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 23
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 24
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v4, 0x2d5e755738230125L    # 3.7380736600276572E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v4, 0x7f120202

    if-eqz v2, :cond_1

    .line 25
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e755338230125L    # 3.7380661693454897E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    goto :goto_1

    .line 26
    :cond_1
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e754f38230125L    # 3.7380586786633222E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    .line 27
    :goto_1
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 28
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/high16 v4, 0x44fa0000    # 2000.0f

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 29
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v4, 0x7f1201e7

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e754b38230125L    # 3.7380511879811547E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 30
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v5, 0x2d5e754538230125L    # 3.7380399519579035E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    .line 31
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    .line 32
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    .line 33
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    .line 34
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    .line 35
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    .line 36
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickNumber(I)V

    const/16 v2, 0x1e

    .line 37
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 38
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 39
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 40
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 41
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 42
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 43
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setTickPadding(I)V

    .line 44
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v4, 0x7f1201e3

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e754338230125L    # 3.7380362066168197E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    .line 45
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    .line 46
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    .line 47
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    .line 48
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    .line 49
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    .line 50
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    .line 51
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setSpeedometerWidth(F)V

    .line 52
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v4, 0x7f1201e6

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 53
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setWithPointer(Z)V

    .line 54
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setWithPointer(Z)V

    .line 55
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setWithPointer(Z)V

    .line 56
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setWithPointer(Z)V

    .line 57
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setWithPointer(Z)V

    .line 58
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setWithPointer(Z)V

    .line 59
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/PointerSpeedometer;->setWithPointer(Z)V

    .line 60
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v4, 0x7f1201e5

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 61
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setWithIndicatorLight(Z)V

    .line 62
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setWithIndicatorLight(Z)V

    .line 63
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setWithIndicatorLight(Z)V

    .line 64
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setWithIndicatorLight(Z)V

    .line 65
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setWithIndicatorLight(Z)V

    .line 66
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setWithIndicatorLight(Z)V

    .line 67
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setWithIndicatorLight(Z)V

    .line 68
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v4, 0x7f1201e4

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x2d5e753c38230125L    # 3.7380230979230266E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x2d5e752c38230125L    # 3.7379931351943565E-90

    .line 69
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 70
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->b:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto/16 :goto_2

    :cond_2
    const-wide v8, 0x2d5e752038230125L    # 3.737970663147854E-90

    .line 71
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 72
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->c:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto/16 :goto_2

    :cond_3
    const-wide v8, 0x2d5e751038230125L    # 3.737940700419184E-90

    .line 73
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 74
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->d:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto/16 :goto_2

    :cond_4
    const-wide v8, 0x2d5e75ff38230125L    # 3.7383882686786926E-90

    .line 75
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 76
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->e:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto :goto_2

    :cond_5
    const-wide v8, 0x2d5e75e938230125L    # 3.7383470699267713E-90

    .line 77
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 78
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->f:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto :goto_2

    :cond_6
    const-wide v8, 0x2d5e75d838230125L    # 3.7383152345275594E-90

    .line 79
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 80
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->g:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto :goto_2

    :cond_7
    const-wide v8, 0x2d5e75ce38230125L    # 3.7382965078221406E-90

    .line 81
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 82
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->h:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto :goto_2

    :cond_8
    const-wide v8, 0x2d5e75b838230125L    # 3.7382553090702193E-90

    .line 83
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 84
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->i:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto :goto_2

    :cond_9
    const-wide v8, 0x2d5e75a738230125L    # 3.7382234736710074E-90

    .line 85
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 86
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->j:Lcom/github/anastr/speedviewlib/e/c/c$b;

    goto :goto_2

    .line 87
    :cond_a
    sget-object v4, Lcom/github/anastr/speedviewlib/e/c/c$b;->k:Lcom/github/anastr/speedviewlib/e/c/c$b;

    :goto_2
    const-wide v8, 0x2d5e759538230125L    # 3.7381897656012536E-90

    .line 88
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8, v3, v6, v7}, Le/y/f;->e(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 89
    new-instance v2, Lcom/github/anastr/speedviewlib/e/c/a;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v4

    const-wide v6, 0x2d5e758a38230125L    # 3.738169166225293E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f08020f

    invoke-static {v6, v7}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-static {v6}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-direct {v2, v4, v6}, Lcom/github/anastr/speedviewlib/e/c/a;-><init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V

    .line 90
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    .line 91
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    .line 92
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    .line 93
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    .line 94
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    .line 95
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    .line 96
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c;)V

    goto :goto_3

    .line 97
    :cond_b
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 98
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 99
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 100
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 101
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 102
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 103
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/c;->setIndicator(Lcom/github/anastr/speedviewlib/e/c/c$b;)V

    .line 104
    :goto_3
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget-object v4, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    const-wide v6, 0x2d5e747538230125L    # 3.737650436485193E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    .line 105
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget-object v4, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    const-wide v6, 0x2d5e746b38230125L    # 3.7376317097797743E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    .line 106
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget-object v4, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    const-wide v6, 0x2d5e745938230125L    # 3.7375980017100205E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    .line 107
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v4, 0x7f120290

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const v6, 0x7f120427

    const v7, 0x7f120428

    if-eqz v2, :cond_c

    .line 108
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x2d5e744e38230125L    # 3.73757740233406E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    goto :goto_4

    .line 109
    :cond_c
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x2d5e742e38230125L    # 3.73751747687672E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    .line 110
    :goto_4
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v8, 0x7f12022c

    invoke-virtual {v0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const v9, 0x7f120377

    const v10, 0x7f120376

    if-eqz v2, :cond_d

    .line 111
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2d5e740e38230125L    # 3.7374575514193798E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    goto :goto_5

    .line 112
    :cond_d
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2d5e74e838230125L    # 3.737865793597509E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Lcom/github/anastr/speedviewlib/a;->setUnit(Ljava/lang/String;)V

    .line 113
    :goto_5
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/j;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/j;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/d0;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/d0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/g0;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/g0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/l0;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/l0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/y;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/y;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/l;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/l;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/n;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/n;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->m0:Landroid/widget/ImageView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/b0;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/b0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->m0:Landroid/widget/ImageView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/q;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/q;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 122
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/p0;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/p0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 123
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/p;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/p;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 124
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/s;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/s;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 125
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/r;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/r;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 126
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/a0;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/a0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 127
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->k0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/e0;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/e0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 128
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->l0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v11, Lcom/e39/ak/e39ibus/app/z;

    invoke-direct {v11, v0}, Lcom/e39/ak/e39ibus/app/z;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 129
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v11, 0x2d5e74ca38230125L    # 3.7378096134812526E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v2, v11, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v11, 0x8

    const/4 v12, 0x4

    if-ne v2, v5, :cond_12

    const v2, 0x7f09027f

    .line 130
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    const v2, 0x7f090283

    .line 131
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    const v2, 0x7f090281

    .line 132
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    const v2, 0x7f090280

    .line 133
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->x0:Landroid/widget/TextView;

    const v2, 0x7f090284

    .line 134
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->y0:Landroid/widget/TextView;

    const v2, 0x7f090282

    .line 135
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->z0:Landroid/widget/TextView;

    const v2, 0x7f090189

    .line 136
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->A0:Landroid/widget/TextView;

    const v2, 0x7f09018b

    .line 137
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    const v2, 0x7f09018d

    .line 138
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    const v2, 0x7f09018a

    .line 139
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->D0:Landroid/widget/TextView;

    const v2, 0x7f09010c

    .line 140
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->I0:Landroid/widget/Button;

    const v2, 0x7f090353

    .line 141
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->t0:Landroid/widget/ImageView;

    const v2, 0x7f09003d

    .line 142
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->E0:Landroid/widget/TextView;

    const v2, 0x7f09003a

    .line 143
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->F0:Landroid/widget/TextView;

    const v2, 0x7f09003c

    .line 144
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->G0:Landroid/widget/TextView;

    const v2, 0x7f09003b

    .line 145
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->H0:Landroid/widget/TextView;

    const v2, 0x7f0901f7

    .line 146
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v13, 0x2d5e74ba38230125L    # 3.7377796507525826E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v2, v13}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->h0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901fd

    .line 147
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v13, 0x2d5e7b6338230125L    # 3.7409725540264827E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v2, v13}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->i0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    const v2, 0x7f0901f3

    .line 148
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v13, 0x2d5e7b0838230125L    # 3.740802141007172E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v2, v13}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    .line 149
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->i0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v13}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v13

    invoke-virtual {v2, v13}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 150
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->h0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v13}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v13

    invoke-virtual {v2, v13}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 151
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v13}, Lcom/github/anastr/speedviewlib/a;->getMaxSpeed()F

    move-result v13

    invoke-virtual {v2, v13}, Lcom/github/anastr/speedviewlib/a;->setMaxSpeed(F)V

    .line 152
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->h0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 153
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->i0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 154
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/github/anastr/speedviewlib/a;->setWithTremble(Z)V

    .line 155
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v13, 0x2d5e7bb138230125L    # 3.741118622328749E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 157
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v14, 0x2d5e7bb038230125L    # 3.741116749658207E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    const-wide v15, 0x2d5e7bab38230125L    # 3.741107386305498E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v13, v14, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v14, 0x2d5e7ba738230125L    # 3.7410998956233303E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    const-wide v15, 0x2d5e7b9938230125L    # 3.741073678235744E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v13, v14, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v14, 0x2d5e7b9538230125L    # 3.7410661875535765E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    const-wide v15, 0x2d5e7b8c38230125L    # 3.7410493335186996E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v13, v14, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v13, 0x2d5e7b8838230125L    # 3.741041842836532E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x2d5e7a7c38230125L    # 3.740539967131309E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v2, v13, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-array v2, v5, [Ljava/lang/String;

    const-wide v13, 0x2d5e7a7838230125L    # 3.7405324764491416E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v2, v3

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x6

    const/16 v20, 0x0

    move-object/from16 v16, v2

    invoke-static/range {v15 .. v20}, Le/y/f;->H(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 161
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v13

    if-ge v13, v12, :cond_e

    .line 162
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v13, 0x2d5e7a7a38230125L    # 3.7405362217902253E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 163
    :cond_e
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v14, 0x3

    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    :goto_6
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v13, 0x2d5e7a7638230125L    # 3.740528731108058E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v2, v13, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    .line 165
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v13, 0x2d5e7a6538230125L    # 3.740496895708846E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 166
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v13, 0x2d5e7a6138230125L    # 3.7404894050266784E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x3c

    invoke-interface {v2, v13, v14}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    goto :goto_7

    .line 167
    :cond_f
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v13, 0x2d5e7a5a38230125L    # 3.7404762963328853E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x64

    invoke-interface {v2, v13, v14}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    .line 168
    :goto_7
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->A0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget v14, v0, Lcom/e39/ak/e39ibus/app/u2;->N0:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v14, 0x2d5e7a4f38230125L    # 3.7404556969569246E-90

    invoke-static {v14, v15}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v0, Lcom/e39/ak/e39ibus/app/u2;->O0:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->z0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget-object v13, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->D0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    sget-object v13, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 172
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->y0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 173
    :cond_10
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->y0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 174
    :goto_8
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 175
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->x0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 176
    :cond_11
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->x0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    :goto_9
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/o0;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/o0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 178
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/x;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/x;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 179
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/f0;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/f0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 180
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->B0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/o;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/o;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 181
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->I0:Landroid/widget/Button;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/u;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/u;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->t0:Landroid/widget/ImageView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/k;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/k;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->C0:Landroid/widget/TextView;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/q0;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/q0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    :cond_12
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v6, 0x2d5e7a4b38230125L    # 3.740448206274757E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const v4, 0x7f1201df

    const v6, 0x7f090200

    const v7, 0x7f0900fc

    const-wide v8, 0x3ff3333333333333L    # 1.2

    if-eqz v2, :cond_17

    .line 185
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 186
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v10, 0x2d5e7a3e38230125L    # 3.7404238615577127E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v10, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v5, :cond_1d

    .line 187
    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 188
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    const-wide v10, 0x2d5e7a2e38230125L    # 3.7403938988290427E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Landroid/widget/RelativeLayout$LayoutParams;

    .line 189
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 190
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    const-wide v11, 0x2d5e7ade38230125L    # 3.740723488844413E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Landroid/widget/RelativeLayout$LayoutParams;

    .line 191
    iget-object v11, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v11}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v11, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_14

    .line 192
    iget-boolean v3, v0, Lcom/e39/ak/e39ibus/app/u2;->U0:Z

    if-eqz v3, :cond_13

    .line 193
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    const-wide v8, 0x3ffa666666666666L    # 1.65

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v7, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 194
    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_a

    .line 195
    :cond_13
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v7, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 196
    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_a

    .line 197
    :cond_14
    iget-boolean v3, v0, Lcom/e39/ak/e39ibus/app/u2;->U0:Z

    if-eqz v3, :cond_15

    .line 198
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    const-wide v8, 0x3ff8cccccccccccdL    # 1.55

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v7, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 199
    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 200
    :cond_15
    :goto_a
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    iget v4, v0, Lcom/e39/ak/e39ibus/app/u2;->V0:I

    if-le v3, v4, :cond_16

    if-eqz v4, :cond_16

    .line 201
    invoke-virtual {v7, v4}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 202
    iget v3, v0, Lcom/e39/ak/e39ibus/app/u2;->V0:I

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_b

    .line 203
    :cond_16
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/u2;->V0:I

    .line 204
    :goto_b
    invoke-virtual {v2, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    invoke-virtual {v6, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    iput-boolean v5, v0, Lcom/e39/ak/e39ibus/app/u2;->P0:Z

    goto/16 :goto_e

    .line 207
    :cond_17
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v13, 0x2d5e7a8e38230125L    # 3.740573675201063E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v2, v10, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v5, :cond_1c

    .line 208
    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 209
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 210
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    const-wide v13, 0x2d5e797e38230125L    # 3.7400643088136724E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Landroid/widget/RelativeLayout$LayoutParams;

    .line 211
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    const-wide v13, 0x2d5e792e38230125L    # 3.7399144951703222E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Landroid/widget/RelativeLayout$LayoutParams;

    .line 212
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v13}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v13, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_19

    .line 213
    iget-boolean v3, v0, Lcom/e39/ak/e39ibus/app/u2;->U0:Z

    const-wide v8, 0x3ff999999999999aL    # 1.6

    if-eqz v3, :cond_18

    .line 214
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    .line 215
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    .line 216
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v7, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 217
    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto/16 :goto_c

    .line 218
    :cond_18
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 219
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 220
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v7, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 221
    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_c

    .line 222
    :cond_19
    iget-boolean v3, v0, Lcom/e39/ak/e39ibus/app/u2;->U0:Z

    if-eqz v3, :cond_1a

    .line 223
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    .line 224
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    .line 225
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    const-wide/high16 v8, 0x3ff4000000000000L    # 1.25

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v7, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 226
    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_c

    .line 227
    :cond_1a
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 228
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 229
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v7, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 230
    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v8

    double-to-int v3, v3

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 231
    :goto_c
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    iget v4, v0, Lcom/e39/ak/e39ibus/app/u2;->V0:I

    if-le v3, v4, :cond_1b

    if-eqz v4, :cond_1b

    .line 232
    invoke-virtual {v7, v4}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 233
    iget v3, v0, Lcom/e39/ak/e39ibus/app/u2;->V0:I

    invoke-virtual {v10, v3}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_d

    .line 234
    :cond_1b
    invoke-virtual {v7}, Landroid/widget/RelativeLayout$LayoutParams;->getMarginStart()I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/u2;->V0:I

    .line 235
    :goto_d
    invoke-virtual {v2, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    invoke-virtual {v6, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    iput-boolean v5, v0, Lcom/e39/ak/e39ibus/app/u2;->P0:Z

    goto :goto_e

    .line 238
    :cond_1c
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->g0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 239
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->j0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    if-eqz v2, :cond_1d

    .line 240
    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    :cond_1d
    :goto_e
    const v2, 0x7f090260

    .line 241
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->Q0:Landroid/widget/TextView;

    const v2, 0x7f090468

    .line 242
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextClock;

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/u2;->R0:Landroid/widget/TextClock;

    .line 243
    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v3, 0x7f12019e

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x2d5e79de38230125L    # 3.7402440851856926E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v8, 0x2d5e79d438230125L    # 3.740225358480274E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x2d5e79d638230125L    # 3.7402291038213575E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Le/y/f;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextClock;->setFormat24Hour(Ljava/lang/CharSequence;)V

    .line 244
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/u2;->R0:Landroid/widget/TextClock;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x2d5e79d038230125L    # 3.7402178677981063E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e79ce38230125L    # 3.7402141224570225E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextClock;->setFormat12Hour(Ljava/lang/CharSequence;)V

    .line 245
    invoke-virtual/range {p0 .. p0}, Lcom/e39/ak/e39ibus/app/u2;->N3()V

    .line 246
    invoke-virtual/range {p0 .. p0}, Lcom/e39/ak/e39ibus/app/u2;->O3()V

    .line 247
    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/u2;->U0:Z

    if-eqz v1, :cond_1e

    .line 248
    :try_start_0
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-wide v2, 0x2d5e79cb38230125L    # 3.740208504445397E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 249
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const-wide v3, 0x2d5e787938230125L    # 3.7395755418022425E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    .line 250
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v3, 0x3f800000    # 1.0f

    .line 251
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 252
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_f

    :catch_0
    nop

    .line 254
    :cond_1e
    :goto_f
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v2, 0x7f120214

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 255
    invoke-virtual/range {p0 .. p0}, Lcom/e39/ak/e39ibus/app/u2;->c3()V

    goto :goto_10

    .line 256
    :cond_1f
    iput-boolean v5, v0, Lcom/e39/ak/e39ibus/app/u2;->p0:Z

    :goto_10
    return-void
.end method

.method public final f2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->e0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final g2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->h0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final h2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->d0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final i2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->c0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final j2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->f0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final k2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->i0:Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    return-object v0
.end method

.method public final l2()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->p0:Z

    return v0
.end method

.method public final m2()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/e39/ak/e39ibus/app/u2;->Z0:J

    return-wide v0
.end method

.method public final n2()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/u2;->X0:I

    return v0
.end method

.method public final o2()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/u2;->n0:I

    return v0
.end method

.method public final p2()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/u2;->Y0:I

    return v0
.end method

.method public final q2()Landroid/widget/TextView;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->Q0:Landroid/widget/TextView;

    return-object v0
.end method

.method public final r2()Landroid/widget/TextView;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->u0:Landroid/widget/TextView;

    return-object v0
.end method

.method public final s2()Landroid/widget/TextView;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->w0:Landroid/widget/TextView;

    return-object v0
.end method

.method public final t2()Landroid/widget/TextView;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->v0:Landroid/widget/TextView;

    return-object v0
.end method

.method public final u2()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u2;->M0:Z

    return v0
.end method

.method public final v2()Landroid/content/SharedPreferences;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 9

    const-wide v0, 0x2d5e710f38230125L    # 3.73602121311376E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const p3, 0x7f0c00e2

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 2
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/u2;->s0:Landroid/view/ViewGroup;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    const-wide v3, 0x2d5e710638230125L    # 3.7360043590788833E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 6
    invoke-virtual {v2, v3}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 7
    iget v2, v3, Landroid/graphics/Point;->x:I

    .line 8
    iget v3, v3, Landroid/graphics/Point;->y:I

    .line 9
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/u2;->r0:Landroid/content/SharedPreferences;

    invoke-static {v4}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const-wide v5, 0x2d5e71d738230125L    # 3.7363957472221356E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 10
    div-int/2addr v2, v3

    int-to-double v2, v2

    const/4 v5, 0x1

    const-wide v6, 0x3ffccccccccccccdL    # 1.8

    cmpl-double v8, v2, v6

    if-lez v8, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/u2;->U0:Z

    const-wide v2, 0x2d5e71c738230125L    # 3.7363657844934655E-90

    .line 11
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e71b938230125L    # 3.7363395671058793E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/e39/ak/e39ibus/app/u2;->U0:Z

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v4, :cond_3

    if-eq v4, v5, :cond_2

    const/4 p3, 0x2

    if-eq v4, p3, :cond_1

    goto :goto_1

    :cond_1
    const p3, 0x7f0c00e4

    .line 12
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_2
    const p3, 0x7f0c00e3

    .line 13
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    .line 14
    :cond_3
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 15
    :goto_1
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide p2, 0x2d5e71a338230125L    # 3.736298368353958E-90

    invoke-static {p2, p3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 16
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f06006c

    invoke-static {p1, p2}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_2

    .line 17
    :cond_4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v1()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060022

    invoke-static {p1, p2}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_2
    return-object v1
.end method

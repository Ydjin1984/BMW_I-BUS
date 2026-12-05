.class public Lcom/e39/ak/e39ibus/app/c1;
.super Landroidx/fragment/app/Fragment;
.source "CodingFragment.java"


# static fields
.field public static c0:Z = false

.field public static d0:Z = false

.field static e0:Ljava/lang/String; = "IBUS_DSP_CODING"

.field static f0:Ljava/lang/String; = "DSP_Coding_Data"

.field static g0:Ljava/lang/String; = "DSP_identity"

.field static h0:Ljava/lang/String; = "IBUS_LCM_CODING"

.field static i0:Ljava/lang/String; = "LCM_identity"

.field static j0:Ljava/lang/String; = "LCM_Coding_Data"

.field static k0:Ljava/lang/String; = "IBUS_GM_CODING"

.field static l0:Ljava/lang/String; = "GM_identity"

.field static m0:Ljava/lang/String; = "GMCoding_Data"

.field public static n0:Ljava/lang/String; = "IBUS_PDC_CODING"

.field public static o0:Ljava/lang/String; = "PDC_identity"

.field static p0:Ljava/lang/String; = "PDC_Coding_Data"

.field static q0:Z = false


# instance fields
.field A0:Landroid/widget/EditText;

.field A1:Landroid/widget/TableRow;

.field B0:Landroid/widget/SeekBar;

.field B1:Landroid/widget/TableRow;

.field C0:Landroid/widget/SeekBar;

.field C1:Landroid/widget/TableRow;

.field D0:Landroid/widget/Spinner;

.field D1:Landroid/widget/TableRow;

.field E0:Landroid/widget/Spinner;

.field E1:Landroid/widget/TableRow;

.field F0:Landroid/widget/Spinner;

.field F1:Landroid/widget/TableRow;

.field G0:Landroid/widget/TextView;

.field G1:Landroid/widget/TableRow;

.field H0:Landroid/widget/TextView;

.field H1:Landroid/widget/TableRow;

.field I0:Landroid/widget/TextView;

.field I1:Landroid/widget/TableRow;

.field J0:Landroid/widget/TextView;

.field J1:Landroid/widget/TableRow;

.field K0:Landroid/widget/TextView;

.field K1:Landroid/widget/TableRow;

.field L0:Landroid/widget/TextView;

.field L1:Landroid/widget/TableRow;

.field M0:Landroid/widget/TextView;

.field M1:Landroid/widget/TableRow;

.field N0:Landroid/widget/TextView;

.field N1:Landroid/widget/Spinner;

.field O0:Landroid/widget/TextView;

.field O1:Landroid/widget/Spinner;

.field P0:Landroid/widget/TextView;

.field P1:Landroid/widget/Spinner;

.field Q0:Landroid/widget/TextView;

.field Q1:Landroid/widget/Spinner;

.field R0:Landroid/widget/TextView;

.field R1:Landroid/widget/Spinner;

.field S0:Landroid/widget/TextView;

.field S1:Landroid/widget/Spinner;

.field T0:Landroid/widget/TextView;

.field T1:Landroid/widget/Spinner;

.field U0:Landroid/widget/TextView;

.field U1:Landroid/widget/Spinner;

.field V0:Landroid/widget/TextView;

.field V1:Landroid/content/BroadcastReceiver;

.field W0:Landroid/widget/TextView;

.field W1:Landroid/widget/CheckBox;

.field X0:Landroid/widget/TextView;

.field X1:Landroid/widget/CheckBox;

.field Y0:Landroid/widget/TextView;

.field Y1:Ljava/lang/String;

.field Z0:Landroid/widget/TextView;

.field private Z1:Landroid/widget/Spinner;

.field a1:Landroid/widget/TextView;

.field b1:Landroid/widget/Spinner;

.field c1:Landroid/widget/Spinner;

.field d1:Landroid/widget/Spinner;

.field e1:Landroid/widget/Spinner;

.field f1:Landroid/widget/Spinner;

.field g1:Landroid/widget/Spinner;

.field h1:Landroid/widget/Spinner;

.field i1:Landroid/widget/Button;

.field j1:Landroid/widget/Button;

.field k1:Landroid/widget/Button;

.field l1:Landroid/widget/Button;

.field m1:Landroid/widget/Button;

.field n1:Landroidx/appcompat/widget/SwitchCompat;

.field o1:Z

.field p1:Z

.field q1:Z

.field r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

.field r1:I

.field s0:Ljava/lang/String;

.field s1:Landroid/widget/TextView;

.field t0:Landroid/view/View;

.field t1:Landroid/widget/TextView;

.field u0:Landroid/widget/ScrollView;

.field u1:Landroid/widget/TextView;

.field v0:Lcom/e39/ak/e39ibus/app/b1/f;

.field v1:Landroid/widget/TextView;

.field w0:Lcom/e39/ak/e39ibus/app/m2;

.field w1:Landroid/widget/TableRow;

.field x0:Lcom/e39/ak/e39ibus/app/b1/b;

.field x1:Landroid/widget/TableRow;

.field y0:Ljava/lang/String;

.field y1:Landroid/widget/TableRow;

.field z0:Lcom/e39/ak/e39ibus/app/b1/c;

.field z1:Landroid/widget/TableRow;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-string v0, "LCM CI"

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->s0:Ljava/lang/String;

    const-string v0, ""

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/c1;->o1:Z

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/c1;->p1:Z

    .line 6
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/c1;->q1:Z

    .line 7
    iput v0, p0, Lcom/e39/ak/e39ibus/app/c1;->r1:I

    .line 8
    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$a;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->V1:Landroid/content/BroadcastReceiver;

    const-string v0, "CodingAccepted"

    .line 9
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Y1:Ljava/lang/String;

    return-void
.end method

.method static synthetic U1(Lcom/e39/ak/e39ibus/app/c1;)Landroid/widget/Spinner;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/c1;->Z1:Landroid/widget/Spinner;

    return-object p0
.end method

.method public static i2(Landroid/view/View;IIII)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 3
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method


# virtual methods
.method public A0()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->A0()V

    return-void
.end method

.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-string v0, "Coding"

    const-string v1, "paused"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->q0:Z

    const/4 v1, -0x1

    .line 4
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c;->b:I

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->V1:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Q0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "Coding"

    const-string v1, "resumed"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->Y1:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/c1;->W1()V

    :cond_0
    const/4 v0, 0x1

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->q0:Z

    .line 7
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-eqz v0, :cond_1

    .line 8
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->Z2()V

    .line 9
    :cond_1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-eqz v0, :cond_2

    .line 10
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->a3()V

    .line 11
    :cond_2
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 12
    sget-object v1, Lcom/e39/ak/e39ibus/app/c1;->h0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 13
    sget-object v1, Lcom/e39/ak/e39ibus/app/c1;->e0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 14
    sget-object v1, Lcom/e39/ak/e39ibus/app/c1;->n0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 15
    sget-object v1, Lcom/e39/ak/e39ibus/app/c1;->k0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "IBUS_IDENTITY"

    .line 16
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->V1:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method T1()V
    .locals 6

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "White"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x6

    goto :goto_0

    :sswitch_1
    const-string v1, "Light"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_2
    const-string v1, "Green"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_3
    const-string v1, "Dark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_4
    const-string v1, "Blue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_5
    const-string v1, "Red"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_6
    const-string v1, "Yellow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    :goto_0
    const v0, 0x7f0801df

    const v1, 0x7f0801d7

    const v3, 0x7f060033

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    const v1, 0x7f0801dd

    const v3, 0x7f0600e4

    const v0, 0x7f0801e9

    goto/16 :goto_1

    :pswitch_1
    const v1, 0x7f0801db

    const v0, 0x7f0801e2

    .line 2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    const v4, 0x7f060022

    if-eqz v2, :cond_7

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4
    :cond_7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->t1:Landroid/widget/TextView;

    if-eqz v2, :cond_8

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 6
    :cond_8
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    if-eqz v2, :cond_9

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 8
    :cond_9
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->u1:Landroid/widget/TextView;

    if-eqz v2, :cond_a

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 10
    :cond_a
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    if-eqz v2, :cond_b

    .line 11
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 12
    :cond_b
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->v1:Landroid/widget/TextView;

    if-eqz v2, :cond_c

    .line 13
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    :pswitch_2
    const v1, 0x7f0801da

    const v3, 0x7f060067

    const v0, 0x7f0801e1

    goto :goto_1

    :pswitch_3
    const v1, 0x7f0801d9

    const v3, 0x7f060023

    const v0, 0x7f0801d6

    goto :goto_1

    :pswitch_4
    const v1, 0x7f0801dc

    const v3, 0x7f0600d0

    const v0, 0x7f0801e3

    goto :goto_1

    :pswitch_5
    const v1, 0x7f0801de

    const v3, 0x7f0600e5

    const v0, 0x7f0801ea

    .line 14
    :cond_c
    :goto_1
    :pswitch_6
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v2, v4, :cond_d

    .line 15
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->Z1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 16
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 17
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 18
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 19
    :try_start_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 20
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 21
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->E0:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 22
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->b1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 23
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->c1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 24
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->d1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 25
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->e1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 26
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->g1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 27
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->f1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 28
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->D0:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 29
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :catch_0
    :try_start_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 31
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 32
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->N1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 33
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->l1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    .line 34
    :catch_1
    :try_start_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 35
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->P1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 36
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Q1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 37
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->R1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 38
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->S1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 39
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->T1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->U1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_4

    goto/16 :goto_2

    .line 41
    :cond_d
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->Z1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 42
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 43
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 44
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 45
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 46
    :try_start_3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 47
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->E0:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 48
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->b1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 49
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->c1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 50
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->d1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 51
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->e1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 52
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->g1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 53
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->f1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 54
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->D0:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 55
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_2

    .line 56
    :catch_2
    :try_start_4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 57
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 58
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->N1:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 59
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->l1:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_3

    .line 60
    :catch_3
    :try_start_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 61
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->P1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 62
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Q1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 63
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->R1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 64
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->S1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 65
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->T1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 66
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->U1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_4

    :catch_4
    :goto_2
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
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_6
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method V1(Lcom/e39/ak/e39ibus/app/b1/e;)V
    .locals 5

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\nOptionen\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 3
    :goto_0
    iget-object v3, p1, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    iget-object v3, p1, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-boolean v3, v3, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    if-eqz v3, :cond_0

    const-string v3, " <-"

    .line 6
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v3, "\n"

    .line 7
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f120567

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Info"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 9
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f120521

    .line 10
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$q0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$q0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 11
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public W1()V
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

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->W1:Landroid/widget/CheckBox;

    const v2, 0x7f090147

    .line 6
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->X1:Landroid/widget/CheckBox;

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

    .line 12
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->W1:Landroid/widget/CheckBox;

    new-instance v4, Lcom/e39/ak/e39ibus/app/c1$l0;

    invoke-direct {v4, p0}, Lcom/e39/ak/e39ibus/app/c1$l0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 13
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->X1:Landroid/widget/CheckBox;

    new-instance v4, Lcom/e39/ak/e39ibus/app/c1$m0;

    invoke-direct {v4, p0, v2}, Lcom/e39/ak/e39ibus/app/c1$m0;-><init>(Lcom/e39/ak/e39ibus/app/c1;Landroid/widget/Button;)V

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 14
    new-instance v3, Lcom/e39/ak/e39ibus/app/c1$n0;

    invoke-direct {v3, p0, v0}, Lcom/e39/ak/e39ibus/app/c1$n0;-><init>(Lcom/e39/ak/e39ibus/app/c1;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09042b

    .line 15
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f12007b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f120018

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 18
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 19
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120017

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 20
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method X1()V
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v0

    add-int/lit8 v1, v0, -0x2

    add-int/lit8 v2, v0, -0x8

    .line 2
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->H0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 3
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->G0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 4
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 5
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->t1:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 6
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 7
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->u1:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 8
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->G0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 9
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->G0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 10
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->R0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 11
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->I0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 12
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->J0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 13
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->L0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v1}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 14
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->K0:Landroid/widget/TextView;

    invoke-virtual {p0, v3, v1}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 15
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->M0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 16
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 17
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->N0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 18
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->O0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 19
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->P0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 20
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->S0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 21
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->Q0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 22
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->T0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 23
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->U0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 24
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->V0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 25
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->W0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 26
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->X0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 27
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->Y0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 28
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 29
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->v1:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 30
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->Z0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 31
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->a1:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/c1;->d2(Landroid/widget/TextView;I)V

    .line 32
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    int-to-float v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 34
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 35
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    return-void
.end method

.method Y1(Landroid/widget/TableRow;Lcom/e39/ak/e39ibus/app/b1/e;)V
    .locals 6

    .line 1
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v1, Landroid/widget/Spinner;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 3
    iget-object v2, p2, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    .line 4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "text"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "spinner"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setTag(Ljava/lang/Object;)V

    .line 6
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0600e4

    invoke-static {v2, v3}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 8
    new-instance v2, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x1090011

    invoke-direct {v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 9
    :goto_0
    iget-object v5, p2, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 10
    iget-object v5, p2, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const v4, 0x7f0c00df

    .line 11
    invoke-virtual {v2, v4}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 12
    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 13
    iget-object v2, p2, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    const-string v4, "FSW"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    :goto_1
    iget-object v2, p2, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v3, v2, :cond_2

    .line 15
    iget-object v2, p2, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-boolean v2, v2, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    if-eqz v2, :cond_1

    .line 16
    iget-object v2, p2, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    const-string v4, "PSW isset"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 18
    :cond_2
    :goto_2
    new-instance v2, Lcom/e39/ak/e39ibus/app/c1$o0;

    invoke-direct {v2, p0, p2}, Lcom/e39/ak/e39ibus/app/c1$o0;-><init>(Lcom/e39/ak/e39ibus/app/c1;Lcom/e39/ak/e39ibus/app/b1/e;)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 19
    new-instance v2, Lcom/e39/ak/e39ibus/app/c1$p0;

    invoke-direct {v2, p0, p2}, Lcom/e39/ak/e39ibus/app/c1$p0;-><init>(Lcom/e39/ak/e39ibus/app/c1;Lcom/e39/ak/e39ibus/app/b1/e;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 20
    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 21
    invoke-virtual {p1, v1}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    return-void
.end method

.method public Z1(Landroid/content/Context;)V
    .locals 6

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v1, 0x7f030005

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
    new-instance v0, Lcom/e39/ak/e39ibus/app/e2;

    invoke-direct {v0, p1, v2, v1}, Lcom/e39/ak/e39ibus/app/e2;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->D0:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method a2(Landroid/view/View;)V
    .locals 7

    const v0, 0x7f09015c

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->l1:Landroid/widget/Button;

    const v0, 0x7f090414

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->N1:Landroid/widget/Spinner;

    const v0, 0x7f090413

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    const v0, 0x7f09034d

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->T0:Landroid/widget/TextView;

    const v0, 0x7f0901c0

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->U0:Landroid/widget/TextView;

    const-string v1, "MID Basis"

    const-string v2, "MID Basis + Font MID"

    const-string v3, "Bordmonitor"

    const-string v4, "Bordmonitor + Font MID"

    const-string v5, "Front MID"

    const-string v6, "Front MID + Font MID"

    .line 6
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const v2, 0x7f030052

    const v3, 0x7f0c00e0

    invoke-static {v1, v2, v3}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v1

    const v2, 0x7f0c00df

    .line 8
    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    const v4, 0x7f0903b3

    .line 9
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ScrollView;

    iput-object v4, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    .line 10
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1;->N1:Landroid/widget/Spinner;

    invoke-virtual {v4, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 11
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-direct {v1, v4, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 12
    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->N1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$s;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$s;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$t;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$t;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const v0, 0x7f090013

    .line 16
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    const v0, 0x7f090436

    .line 17
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->u1:Landroid/widget/TextView;

    .line 18
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/c1;->m2(Landroid/view/View;)V

    .line 19
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$u;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$u;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$v;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$v;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$x;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$x;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$y;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$y;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->l1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$z;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$z;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method b2()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->N1:Landroid/widget/Spinner;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->N1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getCount()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    invoke-virtual {v2, v1}, Landroid/widget/Spinner;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_1

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->O1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method c2()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    const-string v1, "DSP"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$u0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$u0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method d2(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    int-to-float p2, p2

    .line 1
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method e2()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$e;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$e;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$f;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$f;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->E0:Landroid/widget/Spinner;

    if-eqz v0, :cond_1

    .line 5
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$g;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$g;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->F0:Landroid/widget/Spinner;

    if-eqz v0, :cond_2

    .line 7
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$h;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$h;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 8
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->b1:Landroid/widget/Spinner;

    if-eqz v0, :cond_3

    .line 9
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$i;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$i;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 10
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->c1:Landroid/widget/Spinner;

    if-eqz v0, :cond_4

    .line 11
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$j;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$j;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 12
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->B0:Landroid/widget/SeekBar;

    const/16 v1, 0xff

    if-eqz v0, :cond_5

    .line 13
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->B0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/c1$k;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/c1$k;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 15
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->C0:Landroid/widget/SeekBar;

    if-eqz v0, :cond_6

    .line 16
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->C0:Landroid/widget/SeekBar;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$m;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$m;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 18
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    if-eqz v0, :cond_7

    .line 19
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$n;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$n;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 20
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->D0:Landroid/widget/Spinner;

    if-eqz v0, :cond_8

    .line 21
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/c1;->Z1(Landroid/content/Context;)V

    .line 22
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->d1:Landroid/widget/Spinner;

    if-eqz v0, :cond_9

    .line 23
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$o;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$o;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 24
    :cond_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->e1:Landroid/widget/Spinner;

    if-eqz v0, :cond_a

    .line 25
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$p;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$p;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 26
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->f1:Landroid/widget/Spinner;

    if-eqz v0, :cond_b

    .line 27
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$q;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$q;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 28
    :cond_b
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->g1:Landroid/widget/Spinner;

    if-eqz v0, :cond_c

    .line 29
    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$r;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$r;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    :cond_c
    return-void
.end method

.method f2()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->F0:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->F0:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    if-eqz v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->E0:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_1

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->E0:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 7
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    if-eqz v0, :cond_2

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->d1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_2

    .line 9
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->d1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 10
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    const/16 v3, 0x80

    const/16 v4, 0xff

    if-lt v0, v3, :cond_4

    if-eq v0, v4, :cond_3

    .line 11
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    sub-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x64

    div-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 12
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    const-string v3, "50"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 13
    :cond_4
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    mul-int/lit8 v0, v0, 0x64

    div-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 14
    :goto_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSelected(Z)V

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    if-eqz v0, :cond_5

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->e1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_4

    .line 17
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->e1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 18
    :goto_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->u:Z

    if-eqz v0, :cond_6

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->f1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_5

    .line 20
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->f1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 21
    :goto_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->t:Z

    if-eqz v0, :cond_7

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->g1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_6

    .line 23
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->g1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 24
    :goto_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    const/4 v3, 0x3

    if-eqz v0, :cond_c

    const/16 v4, 0x2d

    if-lez v0, :cond_8

    if-gt v0, v4, :cond_8

    .line 25
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 26
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    const/16 v5, 0x4b

    if-le v0, v4, :cond_9

    if-gt v0, v5, :cond_9

    .line 27
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 28
    :cond_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    const/16 v4, 0x69

    if-le v0, v5, :cond_a

    if-gt v0, v4, :cond_a

    .line 29
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 30
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    const/16 v5, 0x87

    if-le v0, v4, :cond_b

    if-gt v0, v5, :cond_b

    .line 31
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 32
    :cond_b
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    if-le v0, v5, :cond_c

    const/16 v4, 0x12c

    if-gt v0, v4, :cond_c

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    const/4 v4, 0x5

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 34
    :cond_c
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->v:Z

    if-eqz v0, :cond_d

    .line 35
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->c1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_7

    .line 36
    :cond_d
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->c1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 37
    :goto_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    if-eqz v0, :cond_e

    .line 38
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->b1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_8

    .line 39
    :cond_e
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->b1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 40
    :goto_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->C0:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->B0:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    int-to-float v0, v0

    .line 43
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f120455

    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float v0, v0, v5

    const/high16 v6, 0x437f0000    # 255.0f

    div-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " V"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 44
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/c1;->G0:Landroid/widget/TextView;

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    int-to-float v1, v1

    .line 46
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const v8, 0x7f120456

    invoke-virtual {p0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-float v1, v1, v5

    div-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->H0:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method g2()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    const-string v1, "LCM"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$s0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$s0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    const-string v1, "LSZ"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$t0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$t0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method h2(Landroid/view/View;)V
    .locals 6

    const v0, 0x7f0903b4

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    const v0, 0x7f09049b

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->H0:Landroid/widget/TextView;

    const v0, 0x7f090103

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->G0:Landroid/widget/TextView;

    const v0, 0x7f090407

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->E0:Landroid/widget/Spinner;

    const v0, 0x7f0903d9

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->C0:Landroid/widget/SeekBar;

    const v0, 0x7f0903da

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->B0:Landroid/widget/SeekBar;

    const v0, 0x7f090415

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->b1:Landroid/widget/Spinner;

    const v0, 0x7f09040b

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->c1:Landroid/widget/Spinner;

    const v0, 0x7f09040a

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->e1:Landroid/widget/Spinner;

    const v0, 0x7f090408

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->F0:Landroid/widget/Spinner;

    const v0, 0x7f090406

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->d1:Landroid/widget/Spinner;

    const v0, 0x7f090409

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->f1:Landroid/widget/Spinner;

    const v0, 0x7f09040d

    .line 13
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->g1:Landroid/widget/Spinner;

    const v0, 0x7f09002f

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    const v0, 0x7f090435

    .line 15
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->t1:Landroid/widget/TextView;

    const v0, 0x7f0904b9

    .line 16
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->I0:Landroid/widget/TextView;

    const v0, 0x7f090163

    .line 17
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->J0:Landroid/widget/TextView;

    const v0, 0x7f090165

    .line 18
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->K0:Landroid/widget/TextView;

    const v0, 0x7f090164

    .line 19
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->L0:Landroid/widget/TextView;

    const v0, 0x7f0901bb

    .line 20
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->M0:Landroid/widget/TextView;

    const v0, 0x7f09000d

    .line 21
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->N0:Landroid/widget/TextView;

    const v0, 0x7f09000c

    .line 22
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->O0:Landroid/widget/TextView;

    const v0, 0x7f090069

    .line 23
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->P0:Landroid/widget/TextView;

    const v0, 0x7f090030

    .line 24
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Q0:Landroid/widget/TextView;

    const v0, 0x7f0903f0

    .line 25
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->R0:Landroid/widget/TextView;

    const v0, 0x7f0904a3

    .line 26
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->S0:Landroid/widget/TextView;

    const v0, 0x7f0901bc

    .line 27
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    .line 28
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const v1, 0x7f030052

    const v2, 0x7f0c00e0

    invoke-static {v0, v1, v2}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v0

    .line 29
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const v3, 0x7f030002

    invoke-static {v1, v3, v2}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v1

    const v3, 0x7f0c00df

    .line 30
    invoke-virtual {v0, v3}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 31
    invoke-virtual {v1, v3}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 32
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1;->E0:Landroid/widget/Spinner;

    invoke-virtual {v4, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 33
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/c1;->F0:Landroid/widget/Spinner;

    invoke-virtual {v4, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 34
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->d1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 35
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->e1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 36
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->f1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 37
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->g1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 38
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->c1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 39
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->b1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const v0, 0x7f090405

    .line 40
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    .line 41
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const v1, 0x7f030006

    invoke-static {v0, v1, v2}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v0

    .line 42
    invoke-virtual {v0, v3}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 43
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->h1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 44
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$w0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$w0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 45
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$b;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$c;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$d;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$d;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v0, 0x7f090404

    .line 48
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->D0:Landroid/widget/Spinner;

    .line 49
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 50
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    .line 51
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/c1;->Z1(Landroid/content/Context;)V

    .line 52
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A0:Landroid/widget/EditText;

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Lcom/e39/ak/e39ibus/app/c2;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    const-string v4, "0"

    const-string v5, "50"

    invoke-direct {v2, v4, v5, v3}, Lcom/e39/ak/e39ibus/app/c2;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 53
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/c1;->o1:Z

    .line 54
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/c1;->p1:Z

    .line 55
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/c1;->q1:Z

    .line 56
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->A3:Z

    .line 57
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/c1;->n2(Landroid/view/View;)V

    return-void
.end method

.method j2(Landroid/view/View;)V
    .locals 9

    const v0, 0x7f090412

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->P1:Landroid/widget/Spinner;

    const v0, 0x7f090411

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Q1:Landroid/widget/Spinner;

    const v0, 0x7f090410

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->R1:Landroid/widget/Spinner;

    const v0, 0x7f09040e

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->S1:Landroid/widget/Spinner;

    const v0, 0x7f09040f

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->T1:Landroid/widget/Spinner;

    const v0, 0x7f09040c

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->U1:Landroid/widget/Spinner;

    const v0, 0x7f09004c

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->V0:Landroid/widget/TextView;

    const v0, 0x7f09004b

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->W0:Landroid/widget/TextView;

    const v0, 0x7f09004a

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->X0:Landroid/widget/TextView;

    const v0, 0x7f090048

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Y0:Landroid/widget/TextView;

    const v0, 0x7f090049

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Z0:Landroid/widget/TextView;

    const v0, 0x7f090047

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->a1:Landroid/widget/TextView;

    .line 13
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const v1, 0x7f030052

    const v2, 0x7f0c00e0

    invoke-static {v0, v1, v2}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v0

    const v1, 0x7f0c00df

    .line 14
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    const-string v3, "2"

    const-string v4, "3"

    const-string v5, "4"

    const-string v6, "5"

    const-string v7, "6"

    const-string v8, "7"

    .line 15
    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const v5, 0x7f1203da

    .line 16
    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const v5, 0x7f12039f

    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    .line 17
    new-instance v5, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v7

    invoke-direct {v5, v7, v2, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 18
    new-instance v4, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v7

    invoke-direct {v4, v7, v2, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 19
    invoke-virtual {v5, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 20
    invoke-virtual {v4, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 21
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->U1:Landroid/widget/Spinner;

    invoke-virtual {v1, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 22
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->T1:Landroid/widget/Spinner;

    invoke-virtual {v1, v4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const v1, 0x7f0903b5

    .line 23
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->u0:Landroid/widget/ScrollView;

    .line 24
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->P1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 25
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->Q1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 26
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->R1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 27
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1;->S1:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 28
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->P1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$a0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$a0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 29
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Q1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$b0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$b0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 30
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->R1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$c0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$c0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 31
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->S1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$d0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$d0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 32
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->T1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$e0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$e0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->U1:Landroid/widget/Spinner;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$f0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$f0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const v0, 0x7f09004e

    .line 34
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    const v0, 0x7f090437

    .line 35
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->v1:Landroid/widget/TextView;

    .line 36
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/c1;->o2(Landroid/view/View;)V

    .line 37
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$g0;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$g0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$h0;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$h0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$i0;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$i0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$j0;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/c1$j0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 41
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 42
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    invoke-virtual {p1, v6}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method k2()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/m2;->l:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->P1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->P1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/m2;->m:Z

    if-eqz v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Q1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_1

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->Q1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 7
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/m2;->n:Z

    if-eqz v0, :cond_2

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->R1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_2

    .line 9
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->R1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 10
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/m2;->o:Z

    if-eqz v0, :cond_3

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->S1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_3

    .line 12
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->S1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 13
    :goto_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/m2;->p:Z

    if-eqz v0, :cond_4

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->U1:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_4

    .line 15
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->U1:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 16
    :goto_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_5

    .line 17
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/c1;->T1:Landroid/widget/Spinner;

    sub-int/2addr v0, v1

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_5
    return-void
.end method

.method l2()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    const-string v1, "PDC"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$v0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/c1$v0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method m2(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f09038d

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w1:Landroid/widget/TableRow;

    const v0, 0x7f090396

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->x1:Landroid/widget/TableRow;

    const v0, 0x7f090397

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->y1:Landroid/widget/TableRow;

    const v0, 0x7f090398

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z1:Landroid/widget/TableRow;

    const v0, 0x7f090399

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TableRow;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->A1:Landroid/widget/TableRow;

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->w1:Landroid/widget/TableRow;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->x1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->y1:Landroid/widget/TableRow;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->z1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->A1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    return-void
.end method

.method n2(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f090396

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->x1:Landroid/widget/TableRow;

    const v0, 0x7f090397

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->y1:Landroid/widget/TableRow;

    const v0, 0x7f090398

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z1:Landroid/widget/TableRow;

    const v0, 0x7f090399

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A1:Landroid/widget/TableRow;

    const v0, 0x7f09039a

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->B1:Landroid/widget/TableRow;

    const v0, 0x7f09039b

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->C1:Landroid/widget/TableRow;

    const v0, 0x7f09039c

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->D1:Landroid/widget/TableRow;

    const v0, 0x7f09039d

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->E1:Landroid/widget/TableRow;

    const v0, 0x7f09038e

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->F1:Landroid/widget/TableRow;

    const v0, 0x7f09038f

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->G1:Landroid/widget/TableRow;

    const v0, 0x7f090390

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->H1:Landroid/widget/TableRow;

    const v0, 0x7f090391

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->I1:Landroid/widget/TableRow;

    const v0, 0x7f090392

    .line 13
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->J1:Landroid/widget/TableRow;

    const v0, 0x7f090393

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->K1:Landroid/widget/TableRow;

    const v0, 0x7f090394

    .line 15
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->L1:Landroid/widget/TableRow;

    const v0, 0x7f090395

    .line 16
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TableRow;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->M1:Landroid/widget/TableRow;

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->x1:Landroid/widget/TableRow;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->y1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 19
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->z1:Landroid/widget/TableRow;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->A1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->B1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->C1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->D1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->E1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->F1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->G1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->H1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->I1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 29
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->J1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 30
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->K1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 31
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->L1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 32
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->M1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    return-void
.end method

.method o2(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f09038d

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->w1:Landroid/widget/TableRow;

    const v0, 0x7f090396

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->x1:Landroid/widget/TableRow;

    const v0, 0x7f090397

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->y1:Landroid/widget/TableRow;

    const v0, 0x7f090398

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->z1:Landroid/widget/TableRow;

    const v0, 0x7f090399

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->A1:Landroid/widget/TableRow;

    const v0, 0x7f09039a

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->B1:Landroid/widget/TableRow;

    const v0, 0x7f09039b

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableRow;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/c1;->C1:Landroid/widget/TableRow;

    const v0, 0x7f09039c

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TableRow;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->D1:Landroid/widget/TableRow;

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->w1:Landroid/widget/TableRow;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->x1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->y1:Landroid/widget/TableRow;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->z1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->A1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->B1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->C1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1;->D1:Landroid/widget/TableRow;

    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->setVisibility(I)V

    return-void
.end method

.method public p2(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/c1$k0;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/c1$k0;-><init>(Lcom/e39/ak/e39ibus/app/c1;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c004b

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    check-cast p2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/e;->J()Landroidx/appcompat/app/a;

    move-result-object p2

    const p3, 0x7f120567

    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroidx/appcompat/app/a;->y(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 3
    invoke-virtual {p2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 4
    :goto_0
    sget p2, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    invoke-static {p1, v0, p2, v0, v0}, Lcom/e39/ak/e39ibus/app/c1;->i2(Landroid/view/View;IIII)V

    const p2, 0x7f09015e

    .line 5
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    const p2, 0x7f09015b

    .line 6
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/appcompat/widget/SwitchCompat;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->n1:Landroidx/appcompat/widget/SwitchCompat;

    const p2, 0x7f09036f

    .line 7
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->i1:Landroid/widget/Button;

    const p2, 0x7f0904c3

    .line 8
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const p2, 0x7f090383

    .line 9
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->k1:Landroid/widget/Button;

    .line 10
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->n1:Landroidx/appcompat/widget/SwitchCompat;

    const/4 p3, 0x4

    invoke-virtual {p2, p3}, Landroid/widget/CompoundButton;->setVisibility(I)V

    .line 11
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->n1:Landroidx/appcompat/widget/SwitchCompat;

    new-instance p3, Lcom/e39/ak/e39ibus/app/c1$l;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/c1$l;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p2, p3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f09017e

    .line 12
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->Z1:Landroid/widget/Spinner;

    .line 13
    new-instance p2, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p3

    const v0, 0x1090011

    invoke-direct {p2, p3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const p3, 0x7f12009f

    .line 14
    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-string p3, "LCM/LSZ"

    .line 15
    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-string p3, "PDC"

    .line 16
    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 17
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->m0()Z

    move-result p3

    if-eqz p3, :cond_0

    const-string p3, "DSP"

    .line 18
    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 19
    :cond_0
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/c1;->Z1:Landroid/widget/Spinner;

    invoke-virtual {p3, p2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 20
    sget-object p2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string p3, "Light"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 21
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->Z1:Landroid/widget/Spinner;

    const p3, 0x7f060068

    invoke-virtual {p2, p3}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 22
    :cond_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->Z1:Landroid/widget/Spinner;

    new-instance p3, Lcom/e39/ak/e39ibus/app/c1$w;

    invoke-direct {p3, p0, p1}, Lcom/e39/ak/e39ibus/app/c1$w;-><init>(Lcom/e39/ak/e39ibus/app/c1;Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 23
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/c1;->T1()V

    .line 24
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/c1;->X1()V

    .line 25
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1;->m1:Landroid/widget/Button;

    new-instance p3, Lcom/e39/ak/e39ibus/app/c1$r0;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/c1$r0;-><init>(Lcom/e39/ak/e39ibus/app/c1;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

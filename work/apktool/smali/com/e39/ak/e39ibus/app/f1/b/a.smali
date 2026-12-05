.class public Lcom/e39/ak/e39ibus/app/f1/b/a;
.super Landroidx/fragment/app/Fragment;
.source "Equalizer.java"


# static fields
.field static c0:Z = false

.field static d0:Z = true

.field static e0:[I

.field static f0:[I


# instance fields
.field A0:Landroid/widget/TextView;

.field B0:Landroid/widget/TextView;

.field C0:Landroid/widget/TextView;

.field D0:Landroid/widget/TextView;

.field E0:Lcom/e39/ak/e39ibus/app/g3/a;

.field F0:I

.field G0:I

.field H0:Lcom/e39/ak/e39ibus/app/e1;

.field I0:Landroid/content/BroadcastReceiver;

.field g0:Landroid/content/SharedPreferences;

.field h0:Landroid/widget/SeekBar;

.field i0:Landroid/widget/SeekBar;

.field j0:Landroid/widget/SeekBar;

.field k0:Landroid/widget/SeekBar;

.field l0:Landroid/widget/SeekBar;

.field m0:Landroid/widget/SeekBar;

.field n0:Landroid/widget/SeekBar;

.field o0:Landroid/widget/SeekBar;

.field p0:Landroid/widget/Button;

.field q0:Landroid/widget/Button;

.field r0:Landroid/widget/Button;

.field s0:Landroid/widget/Button;

.field t0:Landroid/widget/Button;

.field u0:Landroid/widget/TextView;

.field v0:Landroid/widget/TextView;

.field w0:Landroid/widget/TextView;

.field x0:Landroid/widget/TextView;

.field y0:Landroid/widget/TextView;

.field z0:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x6

    new-array v1, v0, [I

    .line 1
    fill-array-data v1, :array_0

    sput-object v1, Lcom/e39/ak/e39ibus/app/f1/b/a;->e0:[I

    new-array v0, v0, [I

    .line 2
    fill-array-data v0, :array_1

    sput-object v0, Lcom/e39/ak/e39ibus/app/f1/b/a;->f0:[I

    return-void

    :array_0
    .array-data 4
        0x3f
        0x4
        0x6a
        0x8
        0x53
        0xa
    .end array-data

    :array_1
    .array-data 4
        0x3f
        0x4
        0x6a
        0x8
        0x45
        0x1c
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->G0:I

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$j;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$j;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->I0:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-string v0, "Equalizer"

    const-string v1, "resumed"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->I0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public Q0()V
    .locals 6

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "Equalizer"

    const-string v1, "paused"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->I0:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.e39.ak.e39ibus.app.NEW_DSP_DATA"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 5
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v1, 0x7f1201d7

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v3, 0x7f12022a

    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->E0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->b2(I)V

    goto :goto_1

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v3, 0x7f1201c8

    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x28

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->b2(I)V

    .line 8
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v3, 0x7f12052f

    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "DSP-Memo"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    .line 10
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f120094

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 12
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->U1()V

    .line 13
    sget-object v1, Lcom/e39/ak/e39ibus/app/f1/a;->l:[I

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 14
    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f12016a

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 15
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->U1()V

    .line 16
    sget-object v1, Lcom/e39/ak/e39ibus/app/f1/a;->m:[I

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 17
    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f12006a

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 18
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->U1()V

    .line 19
    sget-object v1, Lcom/e39/ak/e39ibus/app/f1/a;->n:[I

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 20
    :cond_3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 21
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->V1()V

    .line 22
    sget-object v1, Lcom/e39/ak/e39ibus/app/f1/a;->o:[I

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 23
    :cond_4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f120530

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 24
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->V1()V

    .line 25
    sget-object v1, Lcom/e39/ak/e39ibus/app/f1/a;->p:[I

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 26
    :cond_5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f120531

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 27
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/f1/b/a;->V1()V

    .line 28
    sget-object v0, Lcom/e39/ak/e39ibus/app/f1/a;->q:[I

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 29
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v1, 0x7f1201c3

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 30
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->w0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 31
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->x0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 32
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->y0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->z0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 34
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->A0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 35
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->B0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 36
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->C0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 37
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->D0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 38
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->w0:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 39
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->x0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->y0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->z0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->A0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 43
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->B0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 44
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->C0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 45
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->D0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method T1(Landroid/view/View;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v1, 0x7f120255

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Dark"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2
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
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_1
    const-string v1, "Light"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const-string v1, "Green"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    const-string v1, "Blue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_4
    const-string v1, "Red"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_5
    const-string v1, "Yellow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    const v0, 0x7f0600e4

    packed-switch v2, :pswitch_data_0

    const v1, 0x7f0801d7

    const v2, 0x7f080366

    const v3, 0x7f08036d

    const v4, 0x7f0801f8

    goto :goto_1

    :pswitch_0
    const v1, 0x7f0801dd

    const v2, 0x7f080374

    const v3, 0x7f080372

    const v4, 0x7f0801fd

    goto :goto_1

    :pswitch_1
    const v1, 0x7f0801db

    const v0, 0x7f060022

    const v2, 0x7f08036b

    const v3, 0x7f080370

    const v4, 0x7f0801fb

    goto :goto_1

    :pswitch_2
    const v1, 0x7f0801e1

    const v2, 0x7f08036a

    const v3, 0x7f08036f

    const v4, 0x7f0801fa

    goto :goto_1

    :pswitch_3
    const v1, 0x7f0801d9

    const v2, 0x7f080367

    const v3, 0x7f08036e

    const v4, 0x7f0801f9

    goto :goto_1

    :pswitch_4
    const v1, 0x7f0801dc

    const v2, 0x7f08036c

    const v3, 0x7f080371

    const v4, 0x7f0801fc

    goto :goto_1

    :pswitch_5
    const v1, 0x7f0801ea

    const v2, 0x7f080375

    const v3, 0x7f080373

    const v4, 0x7f0801fe

    .line 3
    :goto_1
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v5, v6, :cond_6

    .line 4
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->r0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->s0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 6
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->t0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->q0:Landroid/widget/Button;

    if-eqz v5, :cond_7

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    if-eqz v6, :cond_7

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 9
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 10
    :cond_6
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->r0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 11
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->s0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 12
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->t0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 13
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->q0:Landroid/widget/Button;

    if-eqz v5, :cond_7

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    if-eqz v6, :cond_7

    .line 14
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 15
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 16
    :cond_7
    :goto_2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 17
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 18
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 19
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 20
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 21
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 22
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 23
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 24
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 25
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 26
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 27
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 28
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 29
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 30
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 31
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 32
    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/c/b;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/j2/c/b;-><init>()V

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, p1, v0}, Lcom/e39/ak/e39ibus/app/j2/c/b;->a(Landroid/view/ViewGroup;I)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x625eaf6c -> :sswitch_5
        0x14071 -> :sswitch_4
        0x1fa47a -> :sswitch_3
        0x41ddee3 -> :sswitch_2
        0x46044f6 -> :sswitch_1
        0x4fadc09 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public U1()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    return-void
.end method

.method public V1()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    return-void
.end method

.method public W1([I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/f1/b/a$i;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/a$i;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;[I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public X1()V
    .locals 6

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1200c0

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const v2, 0x7f1200c3

    .line 3
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f12004e

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const-string v4, "DSP Source"

    const-string v5, "Tuner"

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v3

    .line 5
    new-instance v3, Lcom/e39/ak/e39ibus/app/f1/b/a$l;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$l;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public Y1()V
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
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    const v3, 0x1090011

    invoke-direct {v1, v2, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120094

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12016a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12006a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12052f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120530

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120531

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 10
    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/a$k;

    invoke-direct {v2, p0, v1}, Lcom/e39/ak/e39ibus/app/f1/b/a$k;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 11
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method Z1(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f090011

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->r0:Landroid/widget/Button;

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/f1/b/a$m;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$m;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090192

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v0, 0x7f090193

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    const v0, 0x7f090012

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->t0:Landroid/widget/Button;

    const v0, 0x7f090015

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    const v0, 0x7f090014

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->q0:Landroid/widget/Button;

    const v0, 0x7f090010

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->s0:Landroid/widget/Button;

    const v0, 0x7f0903cb

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    const v0, 0x7f0903cd

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    const v0, 0x7f0903cf

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    const v0, 0x7f0903ca

    .line 13
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    const v0, 0x7f0903d0

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    const v0, 0x7f0903cc

    .line 15
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    const v0, 0x7f0903ce

    .line 16
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    const v0, 0x7f0903dc

    .line 17
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    const v0, 0x7f09000f

    .line 18
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->w0:Landroid/widget/TextView;

    const v0, 0x7f090029

    .line 19
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->x0:Landroid/widget/TextView;

    const v0, 0x7f090025

    .line 20
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->y0:Landroid/widget/TextView;

    const v0, 0x7f090027

    .line 21
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->z0:Landroid/widget/TextView;

    const v0, 0x7f09023c

    .line 22
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->A0:Landroid/widget/TextView;

    const v0, 0x7f09023e

    .line 23
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->B0:Landroid/widget/TextView;

    const v0, 0x7f090240

    .line 24
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->C0:Landroid/widget/TextView;

    const v0, 0x7f09023b

    .line 25
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->D0:Landroid/widget/TextView;

    return-void
.end method

.method a2(Landroid/view/View;)V
    .locals 5

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->s0:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$n;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$n;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v0, 0x7f12023e

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->c0:Z

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->t0:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$o;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$o;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const-string v2, "80Hz"

    const/16 v3, 0xa

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    const/16 v0, 0x14

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/a$p;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$p;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const-string v4, "200Hz"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/a$q;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$q;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const-string v4, "500Hz"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/a$r;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$r;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const-string v4, "1kHz"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/a$s;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$s;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const-string v4, "2kHz"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/a$t;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$t;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 19
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/a$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$a;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const-string v4, "12kHz"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$b;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v0, 0x7f1201d7

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v0, 0x7f12022a

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$c;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->q0:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$d;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$d;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    const/16 v0, 0x1e

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 29
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->E0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 30
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$e;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    goto :goto_0

    .line 31
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$f;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$f;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->q0:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$g;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$g;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    const v2, 0x7f1200d0

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 34
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    const/16 v0, 0x57

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 35
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$h;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 36
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->w0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->x0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->y0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->z0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->A0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->B0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->C0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->D0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->c0:Z

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    .line 45
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 46
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->q0:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 47
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 48
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 49
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->q0:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 50
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->p0:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method public b2(I)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->o0:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 p1, 0x1

    .line 3
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 1
    new-instance p3, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->H0:Lcom/e39/ak/e39ibus/app/e1;

    const p3, 0x7f0c004e

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    .line 4
    new-instance p2, Lcom/e39/ak/e39ibus/app/g3/a;

    new-instance p3, Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {p3}, Lcom/e39/ak/e39ibus/app/f3/b;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Lcom/e39/ak/e39ibus/app/g3/a;-><init>(Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a;->E0:Lcom/e39/ak/e39ibus/app/g3/a;

    .line 5
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    check-cast p2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/e;->J()Landroidx/appcompat/app/a;

    move-result-object p2

    const-string p3, ""

    invoke-virtual {p2, p3}, Landroidx/appcompat/app/a;->y(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 6
    invoke-virtual {p2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 7
    :goto_0
    sget-object p2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string p3, "Light"

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f06006c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    .line 9
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f060022

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 10
    :goto_1
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/a;->Z1(Landroid/view/View;)V

    .line 11
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/a;->a2(Landroid/view/View;)V

    .line 12
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/a;->T1(Landroid/view/View;)V

    return-object p1
.end method

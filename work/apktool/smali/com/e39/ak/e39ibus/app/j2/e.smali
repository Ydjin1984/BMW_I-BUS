.class public Lcom/e39/ak/e39ibus/app/j2/e;
.super Landroidx/fragment/app/Fragment;
.source "PDC.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/j2/e$m;
    }
.end annotation


# static fields
.field public static c0:Z = true

.field public static d0:Z = false

.field public static e0:Z = false

.field static f0:[I


# instance fields
.field A0:Landroid/widget/ImageView;

.field B0:Landroid/widget/ImageView;

.field C0:Landroid/widget/ImageView;

.field D0:Landroid/widget/ImageView;

.field E0:Landroid/widget/ImageView;

.field F0:Landroid/widget/ImageView;

.field G0:Landroid/widget/ImageView;

.field H0:Landroid/widget/ImageView;

.field I0:Landroid/widget/ImageView;

.field J0:Landroid/content/SharedPreferences;

.field K0:Landroid/content/SharedPreferences;

.field L0:I

.field M0:Landroid/os/CountDownTimer;

.field N0:[Z

.field O0:J

.field P0:I

.field Q0:Landroid/content/BroadcastReceiver;

.field final g0:I

.field final h0:I

.field final i0:I

.field final j0:I

.field final k0:I

.field l0:I

.field public m0:Lcom/e39/ak/e39ibus/app/s0;

.field n0:Lcom/e39/ak/e39ibus/app/g3/a;

.field o0:Landroid/widget/TextView;

.field p0:Landroid/widget/TextView;

.field q0:Landroid/widget/Button;

.field r0:Landroid/widget/Button;

.field s0:Landroid/widget/Button;

.field t0:Landroid/widget/ImageView;

.field u0:Landroid/widget/ImageView;

.field v0:Landroid/widget/ImageView;

.field w0:Landroid/widget/ImageView;

.field x0:Landroid/widget/ImageView;

.field y0:Landroid/widget/ImageView;

.field z0:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/e;->f0:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x3f
        0x3
        0x60
        0x1b
        0x47
    .end array-data
.end method

.method public constructor <init>()V
    .locals 8

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/16 v0, 0xfa

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->g0:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->h0:I

    const/16 v0, 0x46

    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->i0:I

    const/16 v0, 0x28

    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->j0:I

    const/16 v0, 0x14

    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->k0:I

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->l0:I

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->L0:I

    .line 5
    new-instance v7, Lcom/e39/ak/e39ibus/app/j2/e$d;

    const-wide/16 v3, 0x7d0

    const-wide/16 v5, 0x3e8

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/e39/ak/e39ibus/app/j2/e$d;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;JJ)V

    iput-object v7, p0, Lcom/e39/ak/e39ibus/app/j2/e;->M0:Landroid/os/CountDownTimer;

    const/16 v1, 0x18

    new-array v1, v1, [Z

    .line 6
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->N0:[Z

    const-wide/16 v1, 0x7d0

    .line 7
    iput-wide v1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->O0:J

    .line 8
    iput v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->P0:I

    .line 9
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e$e;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/j2/e$e;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->Q0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static c2([I)[Ljava/lang/String;
    .locals 17

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x5

    .line 1
    aget v2, p0, v1

    .line 2
    aget v3, p0, v1

    const-string v4, " in"

    const-wide v5, 0x400451eb851eb852L    # 2.54

    const-string v7, " cm"

    const-string v8, "mls"

    const-string v9, "---"

    const/16 v10, 0x1e

    const/16 v11, 0x50

    const/16 v12, 0x8

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v1, 0xff

    if-lt v3, v1, :cond_1

    const/4 v3, 0x6

    aget v3, p0, v3

    if-lt v3, v1, :cond_1

    const/4 v3, 0x7

    aget v3, p0, v3

    if-lt v3, v1, :cond_1

    aget v3, p0, v12

    if-ge v3, v1, :cond_0

    goto :goto_0

    :cond_0
    aput-object v9, v0, v15

    const/4 v2, 0x0

    goto :goto_3

    :cond_1
    :goto_0
    move v3, v2

    const/4 v2, 0x5

    :goto_1
    if-ge v2, v12, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 3
    aget v12, p0, v2

    if-le v3, v12, :cond_2

    aget v3, p0, v2

    :cond_2
    const/16 v12, 0x8

    goto :goto_1

    :cond_3
    if-ge v3, v11, :cond_4

    const/4 v2, 0x2

    goto :goto_2

    :cond_4
    const/4 v2, 0x1

    :goto_2
    if-ge v3, v10, :cond_5

    const/4 v2, 0x3

    .line 4
    :cond_5
    sget-object v12, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    invoke-static {v12, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 5
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    int-to-double v13, v3

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v13, v5

    double-to-int v3, v13

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v15

    goto :goto_3

    .line 6
    :cond_6
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v15

    :goto_3
    const/16 v3, 0x9

    .line 7
    aget v12, p0, v3

    const/16 v13, 0xc

    if-lt v12, v1, :cond_8

    const/16 v12, 0xa

    aget v12, p0, v12

    if-lt v12, v1, :cond_8

    const/16 v12, 0xb

    aget v12, p0, v12

    if-lt v12, v1, :cond_8

    aget v12, p0, v13

    if-ge v12, v1, :cond_7

    goto :goto_4

    :cond_7
    aput-object v9, v0, v16

    goto :goto_8

    .line 8
    :cond_8
    :goto_4
    aget v1, p0, v3

    :cond_9
    :goto_5
    if-ge v3, v13, :cond_a

    add-int/lit8 v3, v3, 0x1

    .line 9
    aget v9, p0, v3

    if-le v1, v9, :cond_9

    .line 10
    aget v1, p0, v3

    goto :goto_5

    :cond_a
    if-ge v1, v11, :cond_b

    const/4 v3, 0x2

    goto :goto_6

    :cond_b
    const/4 v3, 0x1

    :goto_6
    if-ge v1, v10, :cond_c

    const/4 v15, 0x3

    goto :goto_7

    :cond_c
    move v15, v3

    .line 11
    :goto_7
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    invoke-static {v3, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    int-to-double v7, v1

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v5

    double-to-int v1, v7

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v16

    goto :goto_8

    .line 13
    :cond_d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v16

    .line 14
    :goto_8
    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v0, v3

    .line 15
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method


# virtual methods
.method public L0()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-string v0, "PDC"

    const-string v1, "paused"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    if-eqz v1, :cond_0

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120361

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 5
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->Q0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 6
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    :goto_0
    const/4 v1, 0x0

    .line 7
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 8
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->K0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->P0:Z

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public Q0()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "PDC"

    const-string v1, "resumed"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/l2;->a(Landroid/view/View;)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->m0:Lcom/e39/ak/e39ibus/app/s0;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V

    .line 6
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.e39.ak.e39ibus.app.NEW_PDC_DATA"

    .line 7
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.e39.ak.e39ibus.app.NEW_DOOR_DATA"

    .line 8
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.e39.ak.e39ibus.app.NEW_LIGHT_DATA"

    .line 9
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->Q0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    :catch_0
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/e;->T1()V

    .line 12
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/e;->b2()V

    .line 13
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->n1:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->R0:Z

    if-eqz v0, :cond_1

    .line 14
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/e;->Z1()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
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
    const/16 v0, 0x17

    const v1, 0x7f0801d7

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    const v1, 0x7f0801dd

    goto/16 :goto_2

    :pswitch_1
    const v1, 0x7f0801db

    .line 2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v3, 0x7f06006c

    const v4, 0x7f060022

    if-lt v2, v0, :cond_7

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->p0:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->o0:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    .line 7
    :cond_7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->p0:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 8
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->o0:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 11
    :cond_8
    :goto_1
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f09031a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f060068

    invoke-static {v3, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v3

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v5}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 12
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090343

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v3

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v2

    .line 13
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    :pswitch_2
    const v1, 0x7f0801da

    goto :goto_2

    :pswitch_3
    const v1, 0x7f0801d9

    goto :goto_2

    :pswitch_4
    const v1, 0x7f0801dc

    goto :goto_2

    :pswitch_5
    const v1, 0x7f0801de

    .line 14
    :goto_2
    :pswitch_6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    if-eqz v2, :cond_a

    .line 15
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v0, :cond_9

    .line 16
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    .line 19
    :cond_9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 20
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 21
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_a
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
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_6
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public U1([II)V
    .locals 3

    .line 1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 2
    aget v0, p1, v0

    const/4 v1, 0x3

    const/16 v2, 0x3f

    if-ne v0, v2, :cond_0

    aget v0, p1, v1

    const/16 v2, 0xa0

    if-ne v0, v2, :cond_0

    array-length v0, p1

    const/16 v2, 0xd

    if-le v0, v2, :cond_0

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->i0()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v2, Lcom/e39/ak/e39ibus/app/j2/e$l;

    invoke-direct {v2, p0, p1}, Lcom/e39/ak/e39ibus/app/j2/e$l;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;[I)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 5
    :cond_0
    :goto_0
    aget p1, p1, v1

    const/4 v0, 0x7

    if-ne p1, v0, :cond_1

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->a0()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 6
    iput p2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->l0:I

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->M0:Landroid/os/CountDownTimer;

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->cancel()V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->M0:Landroid/os/CountDownTimer;

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 9
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/e;->V1()V

    const/4 p1, 0x1

    .line 10
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->P0:Z

    :cond_1
    return-void
.end method

.method public V1()V
    .locals 4

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->c0()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    if-nez v0, :cond_1

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120362

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    if-eqz v0, :cond_0

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f120360

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 7
    :cond_0
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    .line 8
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 9
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e$m;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j2/e$m;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method public W1([I)V
    .locals 2

    .line 1
    array-length v0, p1

    const/16 v1, 0xd

    if-le v0, v1, :cond_1

    .line 2
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/j2/e;->c2([I)[Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->o0:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 4
    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->p0:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 6
    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public X1()V
    .locals 4

    const/4 v0, 0x6

    new-array v1, v0, [I

    .line 1
    fill-array-data v1, :array_0

    new-array v0, v0, [I

    .line 2
    fill-array-data v0, :array_1

    .line 3
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 4
    invoke-static {v1, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/j2/e;->V1()V

    goto :goto_0

    .line 6
    :cond_0
    invoke-static {v0, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120364

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 8
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const/4 v0, 0x0

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    .line 10
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    :goto_0
    return-void

    :array_0
    .array-data 4
        0x3f
        0x4
        0x60
        0xc
        0x80
        0xd7
    .end array-data

    :array_1
    .array-data 4
        0x3f
        0x4
        0x60
        0xc
        0x40
        0x17
    .end array-data
.end method

.method public Y1([I)V
    .locals 16

    move-object/from16 v0, p0

    .line 1
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2b

    const/4 v1, 0x5

    .line 2
    aget v2, p1, v1

    const/16 v3, 0x8

    const/4 v4, 0x7

    const/4 v5, 0x6

    const/16 v7, 0x28

    const/16 v8, 0x46

    const/16 v9, 0x64

    const/16 v10, 0xfa

    const/16 v11, 0xff

    const/4 v12, 0x0

    const/4 v13, 0x4

    if-le v2, v11, :cond_0

    aget v2, p1, v5

    if-le v2, v11, :cond_0

    aget v2, p1, v4

    if-le v2, v11, :cond_0

    aget v2, p1, v3

    if-gt v2, v11, :cond_15

    .line 3
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v14, 0x7f090322

    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 4
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v14

    const v15, 0x7f09031e

    invoke-virtual {v14, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/ImageView;

    .line 5
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v15

    const v11, 0x7f090320

    invoke-virtual {v15, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    .line 6
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v15

    const v6, 0x7f09031c

    invoke-virtual {v15, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 7
    aget v15, p1, v1

    if-ge v15, v10, :cond_1

    .line 8
    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 9
    :cond_1
    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 10
    :goto_0
    aget v2, p1, v5

    if-ge v2, v10, :cond_2

    .line 11
    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 12
    :cond_2
    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 13
    :goto_1
    aget v2, p1, v4

    if-ge v2, v10, :cond_3

    .line 14
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 15
    :cond_3
    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 16
    :goto_2
    aget v2, p1, v3

    if-ge v2, v10, :cond_4

    .line 17
    invoke-virtual {v14, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    .line 18
    :cond_4
    invoke-virtual {v14, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 19
    :goto_3
    aget v2, p1, v1

    if-gt v2, v9, :cond_5

    .line 20
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->B0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4

    .line 21
    :cond_5
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->B0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 22
    :goto_4
    aget v2, p1, v5

    if-gt v2, v9, :cond_6

    .line 23
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->C0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_5

    .line 24
    :cond_6
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->C0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 25
    :goto_5
    aget v2, p1, v4

    if-gt v2, v9, :cond_7

    .line 26
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->D0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_6

    .line 27
    :cond_7
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->D0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 28
    :goto_6
    aget v2, p1, v3

    if-gt v2, v9, :cond_8

    .line 29
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->E0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_7

    .line 30
    :cond_8
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->E0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 31
    :goto_7
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v6, 0x7f090332

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 32
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v6

    const v11, 0x7f09032c

    invoke-virtual {v6, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 33
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v11

    const v14, 0x7f090330

    invoke-virtual {v11, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    .line 34
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v14

    const v15, 0x7f09032e

    invoke-virtual {v14, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/ImageView;

    .line 35
    aget v15, p1, v1

    if-gt v15, v8, :cond_9

    .line 36
    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_8

    .line 37
    :cond_9
    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 38
    :goto_8
    aget v2, p1, v5

    if-gt v2, v8, :cond_a

    .line 39
    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_9

    .line 40
    :cond_a
    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 41
    :goto_9
    aget v2, p1, v4

    if-gt v2, v8, :cond_b

    .line 42
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_a

    .line 43
    :cond_b
    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 44
    :goto_a
    aget v2, p1, v3

    if-gt v2, v8, :cond_c

    .line 45
    invoke-virtual {v14, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_b

    .line 46
    :cond_c
    invoke-virtual {v14, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 47
    :goto_b
    aget v2, p1, v1

    if-gt v2, v7, :cond_d

    .line 48
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->F0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_c

    .line 49
    :cond_d
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->F0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 50
    :goto_c
    aget v2, p1, v5

    if-gt v2, v7, :cond_e

    .line 51
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->G0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_d

    .line 52
    :cond_e
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->G0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 53
    :goto_d
    aget v2, p1, v4

    if-gt v2, v7, :cond_f

    .line 54
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->H0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_e

    .line 55
    :cond_f
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->H0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 56
    :goto_e
    aget v2, p1, v3

    if-gt v2, v7, :cond_10

    .line 57
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->I0:Landroid/widget/ImageView;

    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_f

    .line 58
    :cond_10
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/e;->I0:Landroid/widget/ImageView;

    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 59
    :goto_f
    aget v1, p1, v1

    const/16 v2, 0x14

    if-gt v1, v2, :cond_11

    .line 60
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->t0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_10

    .line 61
    :cond_11
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->t0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 62
    :goto_10
    aget v1, p1, v5

    if-gt v1, v2, :cond_12

    .line 63
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->u0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_11

    .line 64
    :cond_12
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->u0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 65
    :goto_11
    aget v1, p1, v4

    if-gt v1, v2, :cond_13

    .line 66
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->v0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_12

    .line 67
    :cond_13
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->v0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 68
    :goto_12
    aget v1, p1, v3

    if-gt v1, v2, :cond_14

    .line 69
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->w0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_13

    .line 70
    :cond_14
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->w0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_15
    :goto_13
    const/16 v1, 0x9

    .line 71
    aget v2, p1, v1

    const/16 v3, 0xc

    const/16 v4, 0xb

    const/16 v5, 0xa

    const/16 v6, 0xff

    if-le v2, v6, :cond_16

    aget v2, p1, v5

    if-le v2, v6, :cond_16

    aget v2, p1, v4

    if-le v2, v6, :cond_16

    aget v2, p1, v3

    if-gt v2, v6, :cond_2b

    .line 72
    :cond_16
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v6, 0x7f090321

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 73
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v6

    const v11, 0x7f09031b

    invoke-virtual {v6, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 74
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v11

    const v14, 0x7f09031f

    invoke-virtual {v11, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    .line 75
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v14

    const v15, 0x7f09031d

    invoke-virtual {v14, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/ImageView;

    .line 76
    aget v15, p1, v1

    if-ge v15, v10, :cond_17

    .line 77
    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_14

    .line 78
    :cond_17
    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 79
    :goto_14
    aget v2, p1, v5

    if-ge v2, v10, :cond_18

    .line 80
    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_15

    .line 81
    :cond_18
    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 82
    :goto_15
    aget v2, p1, v4

    if-ge v2, v10, :cond_19

    .line 83
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_16

    .line 84
    :cond_19
    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 85
    :goto_16
    aget v2, p1, v3

    if-ge v2, v10, :cond_1a

    .line 86
    invoke-virtual {v14, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_17

    .line 87
    :cond_1a
    invoke-virtual {v14, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 88
    :goto_17
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v6, 0x7f090329

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 89
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v6

    const v10, 0x7f090323

    invoke-virtual {v6, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 90
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v10

    const v11, 0x7f090327

    invoke-virtual {v10, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/ImageView;

    .line 91
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v11

    const v14, 0x7f090325

    invoke-virtual {v11, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    .line 92
    aget v14, p1, v1

    if-gt v14, v9, :cond_1b

    .line 93
    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_18

    .line 94
    :cond_1b
    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 95
    :goto_18
    aget v2, p1, v5

    if-gt v2, v9, :cond_1c

    .line 96
    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_19

    .line 97
    :cond_1c
    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 98
    :goto_19
    aget v2, p1, v4

    if-gt v2, v9, :cond_1d

    .line 99
    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1a

    .line 100
    :cond_1d
    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 101
    :goto_1a
    aget v2, p1, v3

    if-gt v2, v9, :cond_1e

    .line 102
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1b

    .line 103
    :cond_1e
    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 104
    :goto_1b
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v6, 0x7f090331

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 105
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v6

    const v9, 0x7f09032b

    invoke-virtual {v6, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 106
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v9

    const v10, 0x7f09032f

    invoke-virtual {v9, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/ImageView;

    .line 107
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v10

    const v11, 0x7f09032d

    invoke-virtual {v10, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/ImageView;

    .line 108
    aget v11, p1, v1

    if-gt v11, v8, :cond_1f

    .line 109
    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1c

    .line 110
    :cond_1f
    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 111
    :goto_1c
    aget v2, p1, v5

    if-gt v2, v8, :cond_20

    .line 112
    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1d

    .line 113
    :cond_20
    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 114
    :goto_1d
    aget v2, p1, v4

    if-gt v2, v8, :cond_21

    .line 115
    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1e

    .line 116
    :cond_21
    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 117
    :goto_1e
    aget v2, p1, v3

    if-gt v2, v8, :cond_22

    .line 118
    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1f

    .line 119
    :cond_22
    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 120
    :goto_1f
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v2

    const v6, 0x7f090339

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 121
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v6

    const v8, 0x7f090333

    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 122
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v8

    const v9, 0x7f090337

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    .line 123
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v9

    const v10, 0x7f090335

    invoke-virtual {v9, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/ImageView;

    .line 124
    aget v10, p1, v1

    if-gt v10, v7, :cond_23

    .line 125
    invoke-virtual {v2, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_20

    .line 126
    :cond_23
    invoke-virtual {v2, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 127
    :goto_20
    aget v2, p1, v5

    if-gt v2, v7, :cond_24

    .line 128
    invoke-virtual {v6, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_21

    .line 129
    :cond_24
    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 130
    :goto_21
    aget v2, p1, v4

    if-gt v2, v7, :cond_25

    .line 131
    invoke-virtual {v8, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_22

    .line 132
    :cond_25
    invoke-virtual {v8, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 133
    :goto_22
    aget v2, p1, v3

    if-gt v2, v7, :cond_26

    .line 134
    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_23

    .line 135
    :cond_26
    invoke-virtual {v9, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 136
    :goto_23
    aget v1, p1, v1

    const/16 v2, 0x14

    if-gt v1, v2, :cond_27

    .line 137
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->x0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_24

    .line 138
    :cond_27
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->x0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 139
    :goto_24
    aget v1, p1, v5

    if-gt v1, v2, :cond_28

    .line 140
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->y0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_25

    .line 141
    :cond_28
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->y0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 142
    :goto_25
    aget v1, p1, v4

    if-gt v1, v2, :cond_29

    .line 143
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->z0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_26

    .line 144
    :cond_29
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->z0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 145
    :goto_26
    aget v1, p1, v3

    if-gt v1, v2, :cond_2a

    .line 146
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->A0:Landroid/widget/ImageView;

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_27

    .line 147
    :cond_2a
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->A0:Landroid/widget/ImageView;

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2b
    :goto_27
    return-void
.end method

.method public Z1()V
    .locals 6

    .line 1
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/e$a;

    invoke-direct {v1, p0, v0}, Lcom/e39/ak/e39ibus/app/j2/e$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;Ljava/util/Timer;)V

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x96

    .line 3
    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method a2()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1200e6

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f1200e7

    .line 3
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12058f

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/j2/e$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/j2/e$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12058e

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/j2/e$c;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/j2/e$c;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method b2()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v0

    add-int/lit8 v1, v0, -0x8

    .line 2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->o0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/j2/e;->e2(Landroid/widget/TextView;I)V

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->p0:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v0}, Lcom/e39/ak/e39ibus/app/j2/e;->e2(Landroid/widget/TextView;I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    if-eqz v0, :cond_0

    int-to-float v1, v1

    .line 5
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    :cond_0
    return-void
.end method

.method d2(Landroid/widget/Button;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e$j;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/j2/e$j;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method e2(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    int-to-float p2, p2

    .line 1
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method f2(Landroid/widget/Button;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e$k;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/j2/e$k;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 9

    .line 1
    new-instance p3, Lcom/e39/ak/e39ibus/app/s0;

    invoke-direct {p3}, Lcom/e39/ak/e39ibus/app/s0;-><init>()V

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/j2/e;->m0:Lcom/e39/ak/e39ibus/app/s0;

    .line 2
    new-instance p3, Lcom/e39/ak/e39ibus/app/g3/a;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/f3/b;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {p3, v0, v1}, Lcom/e39/ak/e39ibus/app/g3/a;-><init>(Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/j2/e;->n0:Lcom/e39/ak/e39ibus/app/g3/a;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/j2/e;->J0:Landroid/content/SharedPreferences;

    const-string v0, "PDC gradient"

    const/4 v1, 0x1

    .line 4
    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    const v2, 0x7f0c0061

    const/4 v3, 0x0

    if-eqz p3, :cond_2

    const/4 p3, 0x0

    .line 5
    :try_start_0
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    const v6, 0x7f09004d

    const v7, 0x7f0c0064

    if-lt v4, v5, :cond_0

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    .line 8
    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5}, Landroid/graphics/Point;-><init>()V

    .line 9
    invoke-virtual {v4, v5}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 10
    iget v4, v5, Landroid/graphics/Point;->y:I

    .line 11
    invoke-virtual {p1, v7, p2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 12
    invoke-virtual {p3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/RelativeLayout;

    .line 13
    invoke-virtual {v5}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    .line 14
    iput v4, v8, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 15
    invoke-virtual {v5, v8}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 16
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    if-ne v4, v1, :cond_1

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 18
    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    .line 19
    invoke-virtual {v1, v4}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 20
    iget v1, v4, Landroid/graphics/Point;->y:I

    .line 21
    invoke-virtual {p1, v7, p2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 22
    invoke-virtual {p3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RelativeLayout;

    .line 23
    invoke-virtual {v4}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 24
    iput v1, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 25
    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    if-nez p3, :cond_3

    const v1, 0x7f0c0060

    .line 26
    invoke-virtual {p1, v1, p2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 27
    invoke-virtual {v1}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 28
    :try_start_1
    invoke-virtual {p1, v2, p2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 29
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->J0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    .line 30
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    .line 31
    :cond_2
    invoke-virtual {p1, v2, p2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    :cond_3
    :goto_1
    const p1, 0x7f090346

    .line 32
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    const p1, 0x7f0902a0

    .line 33
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    const p1, 0x7f09029f

    .line 34
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    const p1, 0x7f090342

    .line 35
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->t0:Landroid/widget/ImageView;

    const p1, 0x7f09033c

    .line 36
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->u0:Landroid/widget/ImageView;

    const p1, 0x7f090340

    .line 37
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->v0:Landroid/widget/ImageView;

    const p1, 0x7f09033e

    .line 38
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->w0:Landroid/widget/ImageView;

    const p1, 0x7f090341

    .line 39
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->x0:Landroid/widget/ImageView;

    const p1, 0x7f09033b

    .line 40
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->y0:Landroid/widget/ImageView;

    const p1, 0x7f09033f

    .line 41
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->z0:Landroid/widget/ImageView;

    const p1, 0x7f09033d

    .line 42
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->A0:Landroid/widget/ImageView;

    const p1, 0x7f09032a

    .line 43
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->B0:Landroid/widget/ImageView;

    const p1, 0x7f090324

    .line 44
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->C0:Landroid/widget/ImageView;

    const p1, 0x7f090328

    .line 45
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->D0:Landroid/widget/ImageView;

    const p1, 0x7f090326

    .line 46
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->E0:Landroid/widget/ImageView;

    const p1, 0x7f09033a

    .line 47
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->F0:Landroid/widget/ImageView;

    const p1, 0x7f090334

    .line 48
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->G0:Landroid/widget/ImageView;

    const p1, 0x7f090338

    .line 49
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->H0:Landroid/widget/ImageView;

    const p1, 0x7f090336

    .line 50
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->I0:Landroid/widget/ImageView;

    .line 51
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->K0:Landroid/content/SharedPreferences;

    const p1, 0x7f09031a

    .line 52
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    .line 53
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/j2/e;->c0:Z

    if-eqz p2, :cond_4

    .line 54
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    :cond_4
    const/4 p2, 0x4

    .line 55
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_5
    :goto_2
    const p1, 0x7f090345

    .line 56
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->o0:Landroid/widget/TextView;

    const p1, 0x7f090344

    .line 57
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->p0:Landroid/widget/TextView;

    .line 58
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    if-eqz p1, :cond_9

    .line 59
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/j2/e;->d0:Z

    if-eqz p2, :cond_6

    .line 60
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f120360

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 61
    :cond_6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->q0:Landroid/widget/Button;

    new-instance p2, Lcom/e39/ak/e39ibus/app/j2/e$f;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/j2/e$f;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->J0:Landroid/content/SharedPreferences;

    const p2, 0x7f12020a

    invoke-virtual {p0, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 63
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 64
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/j2/e;->d2(Landroid/widget/Button;)V

    .line 67
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/j2/e;->f2(Landroid/widget/Button;)V

    goto :goto_3

    .line 68
    :cond_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/j2/e;->d2(Landroid/widget/Button;)V

    .line 69
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/j2/e;->f2(Landroid/widget/Button;)V

    .line 70
    :goto_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->J0:Landroid/content/SharedPreferences;

    const p2, 0x7f1201ce

    invoke-virtual {p0, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 71
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 72
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 73
    :cond_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    new-instance p2, Lcom/e39/ak/e39ibus/app/j2/e$g;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/j2/e$g;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 74
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    new-instance p2, Lcom/e39/ak/e39ibus/app/j2/e$h;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/j2/e$h;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_9
    const p1, 0x7f090046

    .line 75
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    if-eqz p1, :cond_a

    .line 76
    new-instance p2, Lcom/e39/ak/e39ibus/app/j2/e$i;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/j2/e$i;-><init>(Lcom/e39/ak/e39ibus/app/j2/e;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_a
    return-object p3
.end method

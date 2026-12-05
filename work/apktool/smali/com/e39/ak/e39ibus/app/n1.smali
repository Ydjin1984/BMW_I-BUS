.class public Lcom/e39/ak/e39ibus/app/n1;
.super Landroidx/fragment/app/Fragment;
.source "HeightControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field A0:Z

.field B0:F

.field C0:Z

.field D0:Z

.field E0:Landroid/content/SharedPreferences;

.field F0:Landroid/content/BroadcastReceiver;

.field c0:Landroid/widget/Button;

.field d0:Landroid/widget/Button;

.field e0:Landroid/widget/Button;

.field f0:Landroid/widget/Button;

.field g0:Landroid/widget/Button;

.field h0:Landroid/widget/Button;

.field i0:Landroid/widget/ImageView;

.field j0:Landroid/widget/ImageView;

.field k0:Landroid/widget/ImageView;

.field l0:Landroid/widget/TextView;

.field m0:Landroid/widget/TextView;

.field n0:Landroid/widget/TextView;

.field o0:Landroid/widget/TextView;

.field p0:Landroid/widget/TextView;

.field q0:Landroid/widget/TextView;

.field r0:Landroid/widget/TextView;

.field s0:Landroid/widget/TextView;

.field t0:Landroid/widget/TextView;

.field u0:Landroid/widget/EditText;

.field v0:Z

.field w0:I

.field x0:I

.field y0:Lcom/e39/ak/e39ibus/app/e1;

.field z0:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n1;->v0:Z

    const/4 v1, -0x1

    .line 3
    iput v1, p0, Lcom/e39/ak/e39ibus/app/n1;->w0:I

    .line 4
    iput v1, p0, Lcom/e39/ak/e39ibus/app/n1;->x0:I

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n1;->A0:Z

    const/high16 v1, -0x40800000    # -1.0f

    .line 6
    iput v1, p0, Lcom/e39/ak/e39ibus/app/n1;->B0:F

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n1;->C0:Z

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n1;->D0:Z

    .line 9
    new-instance v0, Lcom/e39/ak/e39ibus/app/n1$n;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/n1$n;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->F0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic T1(Lcom/e39/ak/e39ibus/app/n1;)Landroid/view/animation/Animation;
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/n1;->a2()Landroid/view/animation/Animation;

    move-result-object p0

    return-object p0
.end method

.method private a2()Landroid/view/animation/Animation;
    .locals 10

    .line 1
    new-instance v9, Landroid/view/animation/TranslateAnimation;

    const/4 v1, 0x1

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x1

    const/high16 v4, -0x41000000    # -0.5f

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    const-wide/16 v0, 0xbb8

    .line 2
    invoke-virtual {v9, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 v0, -0x1

    .line 3
    invoke-virtual {v9, v0}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 4
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v9, v0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    return-object v9
.end method


# virtual methods
.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n1;->F0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/n1;->b2()V

    return-void
.end method

.method public Q0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    .line 2
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.e39.ak.e39ibus.app.DEEP_OBD_OBD_DATA"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.e39.ak.e39ibus.app.NEW_OBC_DATA"

    .line 4
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n1;->F0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 6
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/n1;->c2()V

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->E0:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "showHeightControlWarning"

    .line 8
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 9
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/n1;->U1()V

    :cond_0
    return-void
.end method

.method public U1()V
    .locals 7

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

    const v4, 0x7f090114

    .line 7
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 8
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    const/4 v5, 0x0

    .line 9
    invoke-virtual {v0, v5}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 10
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setEnabled(Z)V

    const/4 v5, 0x4

    .line 11
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setVisibility(I)V

    const v5, 0x7f09042b

    .line 12
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 13
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f12045d

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 14
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 15
    new-instance v1, Lcom/e39/ak/e39ibus/app/n1$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/n1$c;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 16
    new-instance v1, Lcom/e39/ak/e39ibus/app/n1$d;

    invoke-direct {v1, p0, v4}, Lcom/e39/ak/e39ibus/app/n1$d;-><init>(Lcom/e39/ak/e39ibus/app/n1;Landroid/widget/Button;)V

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 17
    new-instance v1, Lcom/e39/ak/e39ibus/app/n1$e;

    invoke-direct {v1, p0, v0}, Lcom/e39/ak/e39ibus/app/n1$e;-><init>(Lcom/e39/ak/e39ibus/app/n1;Landroid/app/AlertDialog;)V

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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

.method V1()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120017

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1200f9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x1040013

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/n1$f;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/n1$f;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/n1$g;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/n1$g;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method W1()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "H\u00f6he zur\u00fccksetzen"

    .line 2
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Soll die H\u00f6he auf die Startwerte zur\u00fcckgesetzt werden?"

    .line 3
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x1040013

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/n1$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/n1$a;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/n1$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/n1$b;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method X1(I)V
    .locals 12

    .line 1
    new-instance v9, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Neue H\u00f6he setzen"

    .line 2
    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x11

    .line 4
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 5
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6
    new-instance v7, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "L:"

    .line 7
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    new-instance v8, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "R:"

    .line 9
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    new-instance v3, Landroid/widget/EditText;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    .line 11
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Landroid/text/InputFilter;

    .line 12
    new-instance v4, Lcom/e39/ak/e39ibus/app/c2;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    const-string v10, "0"

    const-string v11, "255"

    invoke-direct {v4, v10, v11, v5}, Lcom/e39/ak/e39ibus/app/c2;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    const/4 v5, 0x0

    aput-object v4, v2, v5

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 13
    new-instance v4, Landroid/widget/EditText;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-direct {v4, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 14
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setInputType(I)V

    new-array v0, v1, [Landroid/text/InputFilter;

    .line 15
    new-instance v1, Lcom/e39/ak/e39ibus/app/c2;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v10, v11, v2}, Lcom/e39/ak/e39ibus/app/c2;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    aput-object v1, v0, v5

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 16
    :sswitch_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 18
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 19
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 20
    :sswitch_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 21
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 22
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 23
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 24
    :sswitch_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 25
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 26
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 27
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 28
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 29
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 31
    :sswitch_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->o0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 32
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 33
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 34
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 35
    :sswitch_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->o0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 36
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 37
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 39
    :sswitch_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->o0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 42
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 44
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 46
    :goto_0
    invoke-virtual {v9, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v0, 0x1040013

    .line 47
    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/e39/ak/e39ibus/app/n1$o;

    move-object v0, v11

    move-object v1, p0

    move v2, p1

    move-object v5, v9

    invoke-direct/range {v0 .. v8}, Lcom/e39/ak/e39ibus/app/n1$o;-><init>(Lcom/e39/ak/e39ibus/app/n1;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog$Builder;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v9, v10, v11}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 p1, 0x1040000

    .line 48
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/n1$p;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/n1$p;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {v9, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 49
    invoke-virtual {v9}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09018e -> :sswitch_5
        0x7f09018f -> :sswitch_4
        0x7f090190 -> :sswitch_3
        0x7f090425 -> :sswitch_2
        0x7f090426 -> :sswitch_1
        0x7f090429 -> :sswitch_0
    .end sparse-switch
.end method

.method Y1(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->c0:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->d0:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->e0:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->f0:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->g0:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->h0:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->o0:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    return-void
.end method

.method public Z1(ZZZ)V
    .locals 2

    if-eqz p2, :cond_1

    if-nez p3, :cond_1

    if-eqz p1, :cond_0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    const p2, 0x7f08020c

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    const p2, 0x7f080209

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_1
    if-nez p2, :cond_3

    if-eqz p3, :cond_3

    if-eqz p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    const p2, 0x7f08020d

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 4
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    const p2, 0x7f08020a

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    const p2, 0x7f08020b

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 6
    :cond_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    const p2, 0x7f080208

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 7
    :goto_0
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Lcom/e39/ak/e39ibus/app/n1$m;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/n1$m;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method b2()V
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.holeschak.bmw_deep_obd.Action.Command"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "action"

    const-string v2, "new_page:I-BUS_App"

    .line 2
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method c2()V
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.holeschak.bmw_deep_obd.Action.Command"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "action"

    const-string v2, "new_page:EHC"

    .line 2
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public d2(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f09020e

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->c0:Landroid/widget/Button;

    const v0, 0x7f09020d

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->d0:Landroid/widget/Button;

    const v0, 0x7f090215

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->e0:Landroid/widget/Button;

    const v0, 0x7f090214

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->f0:Landroid/widget/Button;

    const v0, 0x7f09021b

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->g0:Landroid/widget/Button;

    const v0, 0x7f09021a

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->h0:Landroid/widget/Button;

    return-void
.end method

.method e2(Landroid/view/View;)V
    .locals 5

    const v0, 0x7f090425

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    const v0, 0x7f090426

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    const v0, 0x7f090429

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    const v0, 0x7f09018e

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->o0:Landroid/widget/TextView;

    const v0, 0x7f09018f

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    const v0, 0x7f090190

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    const v0, 0x7f0902e7

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    const v0, 0x7f090428

    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->r0:Landroid/widget/TextView;

    const v0, 0x7f0901cb

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->s0:Landroid/widget/TextView;

    const v0, 0x7f0904a9

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->t0:Landroid/widget/TextView;

    const v0, 0x7f0904a8

    .line 11
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->k0:Landroid/widget/ImageView;

    const v0, 0x7f0901cc

    .line 12
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->j0:Landroid/widget/ImageView;

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    new-instance v0, Lcom/e39/ak/e39ibus/app/n1$h;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/n1$h;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->o0:Landroid/widget/TextView;

    new-instance v0, Lcom/e39/ak/e39ibus/app/n1$i;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/n1$i;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    new-instance v0, Lcom/e39/ak/e39ibus/app/n1$j;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/n1$j;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    new-instance v0, Lcom/e39/ak/e39ibus/app/n1$k;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/n1$k;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 19
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->o0:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->c0:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->d0:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->e0:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->f0:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->g0:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->h0:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 29
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->r0:Landroid/widget/TextView;

    new-instance v0, Lcom/e39/ak/e39ibus/app/n1$l;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/n1$l;-><init>(Lcom/e39/ak/e39ibus/app/n1;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/text/InputFilter;

    new-instance v1, Lcom/e39/ak/e39ibus/app/c2;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    const-string v3, "1"

    const-string v4, "50"

    invoke-direct {v1, v3, v4, v2}, Lcom/e39/ak/e39ibus/app/c2;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 31
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextSize(F)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/n1;->V1()V

    goto/16 :goto_1

    .line 3
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 4
    :sswitch_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v0, v3

    invoke-static {v2, p1, v0}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 5
    invoke-virtual {p0, v2, v1, v2}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto/16 :goto_0

    .line 6
    :sswitch_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v1, p1, v0}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 7
    invoke-virtual {p0, v1, v1, v2}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto/16 :goto_0

    .line 8
    :sswitch_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr p1, v0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v2, p1, v0}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 9
    invoke-virtual {p0, v2, v2, v1}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto/16 :goto_0

    .line 10
    :sswitch_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, p1, v0}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 11
    invoke-virtual {p0, v1, v2, v1}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto/16 :goto_0

    .line 12
    :sswitch_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr p1, v0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v0, v3

    invoke-static {v2, p1, v0}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 13
    invoke-virtual {p0, v2, v2, v2}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto :goto_0

    .line 14
    :sswitch_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v1, p1, v0}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 15
    invoke-virtual {p0, v1, v2, v2}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto :goto_0

    .line 16
    :sswitch_6
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/n1;->X1(I)V

    .line 17
    :goto_0
    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/n1;->A0:Z

    if-eqz p1, :cond_1

    .line 18
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    :cond_1
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09018e -> :sswitch_6
        0x7f09018f -> :sswitch_6
        0x7f090190 -> :sswitch_6
        0x7f09020d -> :sswitch_5
        0x7f09020e -> :sswitch_4
        0x7f090214 -> :sswitch_3
        0x7f090215 -> :sswitch_2
        0x7f09021a -> :sswitch_1
        0x7f09021b -> :sswitch_0
        0x7f090425 -> :sswitch_6
        0x7f090426 -> :sswitch_6
        0x7f090429 -> :sswitch_6
    .end sparse-switch
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c006e

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0901c1

    .line 2
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/n1;->i0:Landroid/widget/ImageView;

    .line 3
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/n1;->d2(Landroid/view/View;)V

    .line 4
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/n1;->e2(Landroid/view/View;)V

    .line 5
    new-instance p2, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/n1;->y0:Lcom/e39/ak/e39ibus/app/e1;

    .line 6
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1;->k0:Landroid/widget/ImageView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 7
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1;->t0:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1;->k0:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->clearAnimation()V

    return-object p1
.end method

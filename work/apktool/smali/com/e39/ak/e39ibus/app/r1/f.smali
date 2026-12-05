.class public Lcom/e39/ak/e39ibus/app/r1/f;
.super Landroidx/fragment/app/Fragment;
.source "ServiceInfoFragment.java"


# instance fields
.field A0:Landroid/widget/TextView;

.field B0:Landroid/widget/TextView;

.field C0:Landroid/widget/TextView;

.field D0:Landroid/widget/TextView;

.field E0:Landroid/widget/TextView;

.field F0:Landroid/widget/TextView;

.field G0:Landroid/widget/TextView;

.field H0:[Landroid/widget/ImageView;

.field I0:Landroid/widget/ImageView;

.field J0:Landroid/widget/ImageView;

.field K0:Landroid/widget/ImageView;

.field L0:Landroid/widget/ImageView;

.field M0:Landroid/widget/ImageView;

.field N0:Landroid/widget/ImageView;

.field O0:Landroid/widget/ImageView;

.field P0:Landroid/widget/ImageView;

.field c0:Landroid/content/SharedPreferences;

.field d0:Ljava/lang/String;

.field e0:Ljava/lang/String;

.field f0:Ljava/lang/String;

.field g0:[Landroid/widget/TextView;

.field h0:Landroid/widget/TextView;

.field i0:Landroid/widget/TextView;

.field j0:Landroid/widget/TextView;

.field k0:Landroid/widget/TextView;

.field l0:Landroid/widget/TextView;

.field m0:Landroid/widget/TextView;

.field n0:Landroid/widget/TextView;

.field o0:Landroid/widget/TextView;

.field p0:[Landroid/widget/TextView;

.field q0:Landroid/widget/TextView;

.field r0:Landroid/widget/TextView;

.field s0:Landroid/widget/TextView;

.field t0:Landroid/widget/TextView;

.field u0:Landroid/widget/TextView;

.field v0:Landroid/widget/TextView;

.field w0:Landroid/widget/TextView;

.field x0:Landroid/widget/TextView;

.field y0:[Landroid/widget/TextView;

.field z0:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-string v0, "Next Alert "

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/f;->d0:Ljava/lang/String;

    const-string v0, "DateOption "

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/f;->e0:Ljava/lang/String;

    const-string v0, "KMOption "

    .line 4
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/f;->f0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-string v0, "ServiceInfo"

    const-string v1, "paused"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public Q0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "ServiceInfo"

    const-string v1, "resumed"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public T1(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 7

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p2}, Landroid/widget/TextView;->getId()I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p2

    .line 3
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Edit "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_custom_name"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 6
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v2, 0x104000a

    .line 7
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/r1/f$b;

    invoke-direct {v3, p0, v1, p1, p2}, Lcom/e39/ak/e39ibus/app/r1/f$b;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 p1, 0x1040000

    .line 8
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/e39/ak/e39ibus/app/r1/f$c;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/r1/f$c;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method U1(Landroid/view/View;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v0

    .line 2
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/r1/f;->V1(Landroid/view/ViewGroup;I)V

    return-void
.end method

.method public V1(Landroid/view/ViewGroup;I)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 2
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 3
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {p0, v1, p2}, Lcom/e39/ak/e39ibus/app/r1/f;->V1(Landroid/view/ViewGroup;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 4
    :goto_1
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 5
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {p0, v1, p2}, Lcom/e39/ak/e39ibus/app/r1/f;->Z1(Landroid/widget/TextView;I)V

    .line 6
    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/ImageView;

    if-eqz v1, :cond_1

    .line 7
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    add-int/lit8 v2, p2, 0x3

    int-to-float v2, v2

    .line 8
    invoke-virtual {p0, v2}, Lcom/e39/ak/e39ibus/app/r1/f;->W1(F)F

    move-result v2

    float-to-int v2, v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 9
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public W1(F)F
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v0, v0

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr v0, v1

    mul-float p1, p1, v0

    return p1
.end method

.method public X1(Landroid/widget/DatePicker;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;)V
    .locals 6

    .line 1
    invoke-virtual {p1}, Landroid/widget/DatePicker;->getYear()I

    move-result v0

    .line 2
    invoke-virtual {p1}, Landroid/widget/DatePicker;->getMonth()I

    move-result v1

    const-string v2, "---"

    .line 3
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    const-string v2, "/"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 4
    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 5
    aget-object v0, p2, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 6
    aget-object p2, p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    add-int/lit8 v1, p2, -0x1

    .line 7
    :cond_0
    new-instance p2, Lcom/e39/ak/e39ibus/app/r1/f$a;

    invoke-direct {p2, p0, p3, p4}, Lcom/e39/ak/e39ibus/app/r1/f$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Ljava/lang/String;Landroid/widget/CheckBox;)V

    invoke-virtual {p1, v0, v1, v4, p2}, Landroid/widget/DatePicker;->init(IIILandroid/widget/DatePicker$OnDateChangedListener;)V

    .line 8
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    const/16 p4, 0x8

    if-lt p2, p3, :cond_1

    .line 9
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p2

    const-string p3, "day"

    const-string v0, "id"

    const-string v1, "android"

    invoke-virtual {p2, p3, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_4

    .line 10
    invoke-virtual {p1, p2}, Landroid/widget/DatePicker;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 11
    invoke-virtual {p1, p4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 12
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p2

    .line 13
    array-length p3, p2

    :goto_0
    if-ge v3, p3, :cond_4

    aget-object v0, p2, v3

    .line 14
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mDayPicker"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mDaySpinner"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 15
    :cond_2
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v1, 0x0

    .line 16
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 18
    :goto_1
    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, p4}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method public Y1(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 11

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c0024

    const/4 v3, 0x0

    .line 3
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 4
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p2, 0x7f09036e

    .line 5
    invoke-virtual {v1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    const v2, 0x7f09036d

    .line 6
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    const v3, 0x7f0903e2

    .line 7
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/DatePicker;

    const v4, 0x7f0903e6

    .line 8
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/NumberPicker;

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {p1}, Landroid/widget/TextView;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v5

    .line 10
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/r1/f;->e0:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_0

    .line 11
    invoke-virtual {v2, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 12
    :cond_0
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/f;->f0:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v9, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 13
    invoke-virtual {p2, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 14
    :cond_1
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "Date"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "---"

    invoke-interface {v6, v7, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v3, v6, v5, v2}, Lcom/e39/ak/e39ibus/app/r1/f;->X1(Landroid/widget/DatePicker;Ljava/lang/String;Ljava/lang/String;Landroid/widget/CheckBox;)V

    .line 15
    new-instance v3, Lcom/e39/ak/e39ibus/app/r1/f$g;

    invoke-direct {v3, p0, v5}, Lcom/e39/ak/e39ibus/app/r1/f$g;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 16
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/f$h;

    invoke-direct {v2, p0, v5}, Lcom/e39/ak/e39ibus/app/r1/f$h;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/16 v2, 0x65

    new-array v3, v2, [Ljava/lang/String;

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v2, :cond_2

    mul-int/lit16 v7, v6, 0x3e8

    .line 17
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 18
    :cond_2
    invoke-virtual {v4, v3}, Landroid/widget/NumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    .line 19
    invoke-virtual {v4, v8}, Landroid/widget/NumberPicker;->setMinValue(I)V

    const/16 v2, 0x64

    .line 20
    invoke-virtual {v4, v2}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    .line 21
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/f$i;

    invoke-direct {v2, p0, v5, v3, p2}, Lcom/e39/ak/e39ibus/app/r1/f$i;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/CheckBox;)V

    invoke-virtual {v4, v2}, Landroid/widget/NumberPicker;->setOnValueChangedListener(Landroid/widget/NumberPicker$OnValueChangeListener;)V

    const p2, 0x7f120521

    .line 22
    invoke-virtual {p0, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/f$j;

    invoke-direct {v2, p0, v5, p1}, Lcom/e39/ak/e39ibus/app/r1/f$j;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v0, p2, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 23
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 24
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method Z1(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    int-to-float p2, p2

    .line 1
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method public a2(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-string v1, "en"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "."

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, ","

    .line 2
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-le v1, v2, :cond_3

    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 5
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v2, :cond_2

    .line 6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_3
    return-object p1
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 18

    move-object/from16 v1, p0

    const-string v0, "/"

    const-string v2, "0"

    const-string v3, "KM"

    const v4, 0x7f0c0066

    const/4 v5, 0x0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    .line 1
    invoke-virtual {v6, v4, v7, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    .line 2
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-static {v6}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    const v6, 0x7f0902e8

    .line 3
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->h0:Landroid/widget/TextView;

    const v6, 0x7f0902e9

    .line 4
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->m0:Landroid/widget/TextView;

    const v6, 0x7f0902ea

    .line 5
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->n0:Landroid/widget/TextView;

    const v6, 0x7f0902eb

    .line 6
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->j0:Landroid/widget/TextView;

    const v6, 0x7f0902ee

    .line 7
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->l0:Landroid/widget/TextView;

    const v6, 0x7f0902ef

    .line 8
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->k0:Landroid/widget/TextView;

    const v6, 0x7f0902ec

    .line 9
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->i0:Landroid/widget/TextView;

    const v6, 0x7f0902ed

    .line 10
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->o0:Landroid/widget/TextView;

    const v6, 0x7f0902c4

    .line 11
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->q0:Landroid/widget/TextView;

    const v6, 0x7f0902c5

    .line 12
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->v0:Landroid/widget/TextView;

    const v6, 0x7f0902c6

    .line 13
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->w0:Landroid/widget/TextView;

    const v6, 0x7f0902c7

    .line 14
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->s0:Landroid/widget/TextView;

    const v6, 0x7f0902ca

    .line 15
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->u0:Landroid/widget/TextView;

    const v6, 0x7f0902cb

    .line 16
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->t0:Landroid/widget/TextView;

    const v6, 0x7f0902c8

    .line 17
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->r0:Landroid/widget/TextView;

    const v6, 0x7f0902c9

    .line 18
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->x0:Landroid/widget/TextView;

    const v6, 0x7f09013d

    .line 19
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->z0:Landroid/widget/TextView;

    const v6, 0x7f09013e

    .line 20
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->E0:Landroid/widget/TextView;

    const v6, 0x7f09013f

    .line 21
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->F0:Landroid/widget/TextView;

    const v6, 0x7f090140

    .line 22
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->B0:Landroid/widget/TextView;

    const v6, 0x7f090144

    .line 23
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->D0:Landroid/widget/TextView;

    const v6, 0x7f090145

    .line 24
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->C0:Landroid/widget/TextView;

    const v6, 0x7f090141

    .line 25
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->A0:Landroid/widget/TextView;

    const v6, 0x7f090142

    .line 26
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->G0:Landroid/widget/TextView;

    const v6, 0x7f0900cc

    .line 27
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->I0:Landroid/widget/ImageView;

    const v6, 0x7f0900cd

    .line 28
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->N0:Landroid/widget/ImageView;

    const v6, 0x7f0900ce

    .line 29
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->O0:Landroid/widget/ImageView;

    const v6, 0x7f0900d0

    .line 30
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->K0:Landroid/widget/ImageView;

    const v6, 0x7f0900d3

    .line 31
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->M0:Landroid/widget/ImageView;

    const v6, 0x7f0900d4

    .line 32
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->L0:Landroid/widget/ImageView;

    const v6, 0x7f0900d1

    .line 33
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->J0:Landroid/widget/ImageView;

    const v6, 0x7f0900d2

    .line 34
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->P0:Landroid/widget/ImageView;

    const/16 v7, 0x8

    new-array v8, v7, [Landroid/widget/ImageView;

    .line 35
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/f;->I0:Landroid/widget/ImageView;

    aput-object v9, v8, v5

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/f;->J0:Landroid/widget/ImageView;

    const/4 v10, 0x1

    aput-object v9, v8, v10

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/f;->L0:Landroid/widget/ImageView;

    const/4 v11, 0x2

    aput-object v9, v8, v11

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/f;->M0:Landroid/widget/ImageView;

    const/4 v12, 0x3

    aput-object v9, v8, v12

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/f;->K0:Landroid/widget/ImageView;

    const/4 v13, 0x4

    aput-object v9, v8, v13

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/f;->O0:Landroid/widget/ImageView;

    const/4 v14, 0x5

    aput-object v9, v8, v14

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/f;->N0:Landroid/widget/ImageView;

    const/4 v15, 0x6

    aput-object v9, v8, v15

    const/4 v9, 0x7

    aput-object v6, v8, v9

    iput-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    new-array v6, v7, [Landroid/widget/TextView;

    .line 36
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->z0:Landroid/widget/TextView;

    aput-object v8, v6, v5

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->A0:Landroid/widget/TextView;

    aput-object v8, v6, v10

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->C0:Landroid/widget/TextView;

    aput-object v8, v6, v11

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->D0:Landroid/widget/TextView;

    aput-object v8, v6, v12

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->B0:Landroid/widget/TextView;

    aput-object v8, v6, v13

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->F0:Landroid/widget/TextView;

    aput-object v8, v6, v14

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->E0:Landroid/widget/TextView;

    aput-object v8, v6, v15

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->G0:Landroid/widget/TextView;

    aput-object v8, v6, v9

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    new-array v6, v7, [Landroid/widget/TextView;

    .line 37
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->q0:Landroid/widget/TextView;

    aput-object v8, v6, v5

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->r0:Landroid/widget/TextView;

    aput-object v8, v6, v10

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->t0:Landroid/widget/TextView;

    aput-object v8, v6, v11

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->u0:Landroid/widget/TextView;

    aput-object v8, v6, v12

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->s0:Landroid/widget/TextView;

    aput-object v8, v6, v13

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->w0:Landroid/widget/TextView;

    aput-object v8, v6, v14

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->v0:Landroid/widget/TextView;

    aput-object v8, v6, v15

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->x0:Landroid/widget/TextView;

    aput-object v8, v6, v9

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->p0:[Landroid/widget/TextView;

    new-array v6, v7, [Landroid/widget/TextView;

    .line 38
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->h0:Landroid/widget/TextView;

    aput-object v8, v6, v5

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->i0:Landroid/widget/TextView;

    aput-object v8, v6, v10

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->k0:Landroid/widget/TextView;

    aput-object v8, v6, v11

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->l0:Landroid/widget/TextView;

    aput-object v8, v6, v12

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->j0:Landroid/widget/TextView;

    aput-object v8, v6, v13

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->n0:Landroid/widget/TextView;

    aput-object v8, v6, v14

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->m0:Landroid/widget/TextView;

    aput-object v8, v6, v15

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/f;->o0:Landroid/widget/TextView;

    aput-object v8, v6, v9

    iput-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/f;->g0:[Landroid/widget/TextView;

    .line 39
    array-length v8, v6

    const/4 v9, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v9, v8, :cond_9

    aget-object v13, v6, v9

    .line 40
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v13}, Landroid/widget/TextView;->getId()I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v14

    .line 41
    iget-object v15, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->e0:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v15, v5, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 42
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "Date"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v15, "---"

    invoke-interface {v5, v7, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 43
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 45
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 46
    invoke-virtual {v7, v11}, Ljava/util/Calendar;->get(I)I

    move-result v15

    add-int/2addr v15, v10

    .line 47
    invoke-virtual {v7, v10}, Ljava/util/Calendar;->get(I)I

    move-result v7

    .line 48
    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 49
    aget-object v16, v5, v10

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-lt v7, v11, :cond_3

    const/4 v11, 0x0

    .line 50
    aget-object v16, v5, v11

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-lt v15, v11, :cond_0

    .line 51
    sget-object v11, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v0

    const-string v0, "index "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "id "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v0, v0, v12

    invoke-virtual {v0}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 52
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v0, v0, v12

    const/16 v10, 0x8

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 53
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v0, v0, v12

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 54
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v0, v0, v12

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f060034

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v10, v11}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 55
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v10, 0x7f060034

    invoke-virtual {v0, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x0

    .line 56
    aget-object v10, v5, v0

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-le v15, v0, :cond_1

    .line 57
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v10, 0x7f0600d0

    invoke-virtual {v0, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 58
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v0, v0, v12

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f0600d0

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v10, v11}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/4 v0, 0x1

    const/16 v16, 0x1

    goto :goto_1

    :cond_0
    move-object/from16 v17, v0

    :cond_1
    const/4 v0, 0x1

    const/16 v16, 0x0

    .line 59
    :goto_1
    aget-object v5, v5, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-le v7, v5, :cond_2

    .line 60
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v5, v5, v12

    const/16 v7, 0x8

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 61
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v5, v5, v12

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 62
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v5, v5, v12

    invoke-virtual {v5}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f0600d0

    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v7, v11}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 63
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v11, 0x1

    goto :goto_2

    :cond_2
    move/from16 v11, v16

    goto :goto_2

    :cond_3
    move-object/from16 v17, v0

    const/4 v0, 0x1

    const/4 v11, 0x0

    .line 64
    :goto_2
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/r1/f;->f0:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    invoke-interface {v5, v7, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 65
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/e39/ak/e39ibus/app/r1/f;->a2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    const v10, 0x7f1202b2

    invoke-virtual {v1, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const-string v15, "km"

    invoke-interface {v7, v10, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 66
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/e39/ak/e39ibus/app/r1/f;->e0:Ljava/lang/String;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v15, 0x0

    invoke-interface {v7, v10, v15}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 67
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 68
    :cond_4
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    :goto_3
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v7, 0x7d0

    if-gt v5, v7, :cond_6

    .line 70
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v5, v5, v12

    const/16 v7, 0x8

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 71
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v5, v5, v12

    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 72
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v5, v5, v12

    invoke-virtual {v5}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v15

    const v0, 0x7f060034

    invoke-virtual {v15, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v15

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v15, v7}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    if-nez v11, :cond_5

    .line 73
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 74
    :cond_5
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_7

    .line 75
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v5, 0x7f0600d0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 76
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v0, v0, v12

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f0600d0

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v5, v7}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_4

    :cond_6
    const/4 v10, 0x0

    .line 77
    :cond_7
    :goto_4
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->p0:[Landroid/widget/TextView;

    aget-object v0, v0, v12

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "_custom_name"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/f;->p0:[Landroid/widget/TextView;

    aget-object v11, v11, v12

    invoke-virtual {v11}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-interface {v11}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v7, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->e0()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 79
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/f$d;

    invoke-direct {v0, v1, v13, v12}, Lcom/e39/ak/e39ibus/app/r1/f$d;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Landroid/widget/TextView;I)V

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->p0:[Landroid/widget/TextView;

    aget-object v0, v0, v12

    new-instance v5, Lcom/e39/ak/e39ibus/app/r1/f$e;

    invoke-direct {v5, v1, v12, v13}, Lcom/e39/ak/e39ibus/app/r1/f$e;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;ILandroid/widget/TextView;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 81
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/f;->p0:[Landroid/widget/TextView;

    aget-object v0, v0, v12

    new-instance v5, Lcom/e39/ak/e39ibus/app/r1/f$f;

    invoke-direct {v5, v1, v13, v12}, Lcom/e39/ak/e39ibus/app/r1/f$f;-><init>(Lcom/e39/ak/e39ibus/app/r1/f;Landroid/widget/TextView;I)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_8
    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v17

    const/4 v5, 0x0

    const/16 v7, 0x8

    const/4 v10, 0x1

    const/4 v11, 0x2

    goto/16 :goto_0

    .line 82
    :cond_9
    invoke-virtual {v1, v4}, Lcom/e39/ak/e39ibus/app/r1/f;->U1(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 83
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_5
    return-object v4
.end method

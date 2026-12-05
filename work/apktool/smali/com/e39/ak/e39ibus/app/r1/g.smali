.class public Lcom/e39/ak/e39ibus/app/r1/g;
.super Landroidx/fragment/app/Fragment;
.source "VehicleInfoFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/r1/g$o;,
        Lcom/e39/ak/e39ibus/app/r1/g$p;
    }
.end annotation


# instance fields
.field c0:Landroid/widget/TextView;

.field d0:Landroid/widget/ProgressBar;

.field e0:Landroid/widget/TextView;

.field f0:Landroid/widget/TextView;

.field g0:Landroid/widget/TextView;

.field h0:Landroid/widget/TextView;

.field i0:Landroid/widget/TextView;

.field j0:Landroid/widget/TextView;

.field k0:Landroid/widget/TextView;

.field l0:Landroid/widget/TextView;

.field m0:Landroid/widget/TextView;

.field n0:Landroid/widget/TextView;

.field o0:Landroid/widget/TextView;

.field p0:Landroid/widget/TextView;

.field q0:Landroid/widget/TextView;

.field r0:Landroid/widget/ImageView;

.field s0:Lcom/e39/ak/e39ibus/app/e1;

.field t0:Z

.field u0:Z

.field v0:I

.field w0:Z

.field x0:C

.field y0:I

.field z0:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->t0:Z

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->u0:Z

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->v0:I

    const/16 v1, 0x39

    .line 5
    iput-char v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->x0:C

    .line 6
    iput v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->y0:I

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/g$f;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/r1/g$f;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->z0:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->w0:Z

    const-string v0, "VehicleInfo"

    const-string v1, "paused"

    .line 3
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->z0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Q0()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "VehicleInfo"

    const-string v1, "resumed"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/g$p;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/r1/g$p;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->w0:Z

    .line 5
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/g$o;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/r1/g$o;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->z0:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.e39.ak.e39ibus.app.NEW_VEHINF_DATA"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public T1(Landroid/widget/ProgressBar;I)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/g$k;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/r1/g$k;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;Landroid/widget/ProgressBar;I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method U1()V
    .locals 22

    move-object/from16 v0, p0

    .line 1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f12049d

    .line 2
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 4
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5
    new-instance v4, Landroid/widget/Spinner;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 6
    new-instance v5, Landroid/widget/Spinner;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 7
    new-instance v6, Landroid/widget/Spinner;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 8
    new-instance v7, Landroid/widget/Spinner;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 9
    new-instance v8, Landroid/widget/Spinner;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 10
    new-instance v9, Landroid/widget/Spinner;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 11
    new-instance v10, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v11

    const v12, 0x1090003

    invoke-direct {v10, v11, v12}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 12
    new-instance v11, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v13

    invoke-direct {v11, v13, v12}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 13
    new-instance v13, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v14

    invoke-direct {v13, v14, v12}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 14
    new-instance v14, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v15

    invoke-direct {v14, v15, v12}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 15
    new-instance v15, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-direct {v15, v3, v12}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 16
    new-instance v3, Landroid/widget/ArrayAdapter;

    move-object/from16 v16, v1

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v3, v1, v12}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f120146

    .line 17
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const v1, 0x7f120106

    .line 18
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const v1, 0x7f120108

    .line 19
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const v1, 0x7f120169

    .line 20
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const v1, 0x7f1203d9

    .line 21
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const v1, 0x7f12012c

    .line 22
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const v1, 0x7f1200f1

    .line 23
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const v1, 0x7f1203a6

    .line 24
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 25
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v12, 0x7f03002a

    invoke-virtual {v1, v12}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 26
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v12

    move-object/from16 v17, v2

    const v2, 0x7f03002b

    invoke-virtual {v12, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 27
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v12

    const v0, 0x7f03002d

    invoke-virtual {v12, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 28
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v12

    move-object/from16 v18, v9

    const v9, 0x7f030029

    invoke-virtual {v12, v9}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v9

    .line 29
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v12

    move-object/from16 v19, v8

    const v8, 0x7f03002c

    invoke-virtual {v12, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v8

    .line 30
    invoke-virtual {v11, v1}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 31
    invoke-virtual {v13, v2}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 32
    invoke-virtual {v14, v0}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 33
    invoke-virtual {v15, v9}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 34
    invoke-virtual {v3, v8}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 35
    invoke-virtual {v4, v10}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 36
    invoke-virtual {v5, v11}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 37
    invoke-virtual {v6, v13}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 38
    invoke-virtual {v7, v14}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    move-object/from16 v0, v19

    .line 39
    invoke-virtual {v0, v15}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    move-object/from16 v1, v18

    .line 40
    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 41
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string v8, "Light"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const v8, 0x7f060068

    if-eqz v2, :cond_0

    .line 42
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 43
    invoke-virtual {v5, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 44
    invoke-virtual {v6, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 45
    invoke-virtual {v7, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 46
    invoke-virtual {v0, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 47
    invoke-virtual {v1, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    goto :goto_0

    .line 48
    :cond_0
    invoke-virtual {v5, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 49
    invoke-virtual {v6, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 50
    invoke-virtual {v7, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 51
    invoke-virtual {v0, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 52
    invoke-virtual {v1, v8}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    :goto_0
    const/16 v2, 0x9

    new-array v2, v2, [I

    const/16 v8, 0x3b

    const/4 v9, 0x0

    aput v8, v2, v9

    const/4 v8, 0x7

    const/4 v10, 0x1

    aput v8, v2, v10

    const/16 v10, 0x80

    const/4 v12, 0x2

    aput v10, v2, v12

    const/16 v10, 0x15

    const/4 v12, 0x3

    aput v10, v2, v12

    .line 53
    sget v10, Lcom/e39/ak/e39ibus/app/o1;->D0:I

    const/4 v12, 0x4

    aput v10, v2, v12

    const/4 v10, 0x5

    aput v9, v2, v10

    const/4 v12, 0x6

    aput v9, v2, v12

    sget v20, Lcom/e39/ak/e39ibus/app/o1;->E0:I

    aput v20, v2, v8

    const/16 v20, 0x8

    aput v9, v2, v20

    .line 54
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    .line 55
    new-instance v10, Lcom/e39/ak/e39ibus/app/r1/g$l;

    move-object/from16 v12, p0

    invoke-direct {v10, v12, v2}, Lcom/e39/ak/e39ibus/app/r1/g$l;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;[I)V

    invoke-virtual {v4, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 56
    new-instance v10, Lcom/e39/ak/e39ibus/app/r1/g$m;

    invoke-direct {v10, v12, v2}, Lcom/e39/ak/e39ibus/app/r1/g$m;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;[I)V

    invoke-virtual {v5, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 57
    new-instance v10, Lcom/e39/ak/e39ibus/app/r1/g$n;

    invoke-direct {v10, v12, v2}, Lcom/e39/ak/e39ibus/app/r1/g$n;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;[I)V

    invoke-virtual {v6, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 58
    new-instance v10, Lcom/e39/ak/e39ibus/app/r1/g$a;

    invoke-direct {v10, v12, v2}, Lcom/e39/ak/e39ibus/app/r1/g$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;[I)V

    invoke-virtual {v1, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 59
    new-instance v10, Lcom/e39/ak/e39ibus/app/r1/g$b;

    invoke-direct {v10, v12, v2}, Lcom/e39/ak/e39ibus/app/r1/g$b;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;[I)V

    invoke-virtual {v7, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 60
    new-instance v10, Lcom/e39/ak/e39ibus/app/r1/g$c;

    invoke-direct {v10, v12, v5, v2}, Lcom/e39/ak/e39ibus/app/r1/g$c;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;Landroid/widget/Spinner;[I)V

    invoke-virtual {v0, v10}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const v10, 0x7f1202ad

    .line 61
    invoke-virtual {v12, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v9, v10, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v21

    sparse-switch v21, :sswitch_data_0

    :goto_1
    const/16 v21, -0x1

    goto/16 :goto_2

    :sswitch_0
    const-string v10, "ru"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_1

    :cond_1
    const/16 v21, 0x7

    goto :goto_2

    :sswitch_1
    const-string v10, "nl"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_1

    :cond_2
    const/16 v21, 0x6

    goto :goto_2

    :sswitch_2
    const-string v10, "it"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_1

    :cond_3
    const/16 v21, 0x5

    goto :goto_2

    :sswitch_3
    const-string v10, "fr"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_1

    :cond_4
    const/16 v21, 0x4

    goto :goto_2

    :sswitch_4
    const-string v10, "es"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_1

    :cond_5
    const/16 v21, 0x3

    goto :goto_2

    :sswitch_5
    const-string v10, "en"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_1

    :cond_6
    const/16 v21, 0x2

    goto :goto_2

    :sswitch_6
    const-string v10, "de"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    goto :goto_1

    :cond_7
    const/16 v21, 0x1

    goto :goto_2

    :sswitch_7
    const-string v10, ""

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    goto :goto_1

    :cond_8
    const/16 v21, 0x0

    :goto_2
    packed-switch v21, :pswitch_data_0

    const/4 v8, 0x1

    .line 62
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_3

    :pswitch_0
    const/4 v8, 0x7

    .line 63
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_3

    :pswitch_1
    const/4 v8, 0x6

    .line 64
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_3

    :pswitch_2
    const/4 v8, 0x3

    .line 65
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_3

    :pswitch_3
    const/4 v8, 0x5

    .line 66
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_3

    :pswitch_4
    const/4 v8, 0x4

    .line 67
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_3

    :pswitch_5
    const/4 v8, 0x1

    .line 68
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    :goto_3
    const/4 v10, 0x0

    goto :goto_4

    :pswitch_6
    const/4 v8, 0x1

    const/4 v10, 0x0

    .line 69
    invoke-virtual {v4, v10}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_4

    :pswitch_7
    const/4 v8, 0x1

    const/4 v10, 0x0

    .line 70
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 71
    :goto_4
    sget-object v8, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v13, v10}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 72
    invoke-virtual {v6, v10}, Landroid/widget/Spinner;->setSelection(I)V

    const/4 v8, 0x1

    goto :goto_5

    :cond_9
    const/4 v8, 0x1

    .line 73
    invoke-virtual {v6, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 74
    :goto_5
    sget-object v13, Lcom/e39/ak/e39ibus/app/j2/a;->s0:Ljava/lang/String;

    invoke-virtual {v11, v10}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    .line 75
    invoke-virtual {v5, v10}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_6

    .line 76
    :cond_a
    invoke-virtual {v5, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 77
    :goto_6
    sget-object v11, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v3, v10}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 78
    invoke-virtual {v1, v10}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_7

    .line 79
    :cond_b
    invoke-virtual {v1, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 80
    :goto_7
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->A0:Ljava/lang/String;

    invoke-virtual {v14, v10}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 81
    invoke-virtual {v7, v10}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_8

    .line 82
    :cond_c
    invoke-virtual {v7, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 83
    :goto_8
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->u0:Ljava/lang/String;

    invoke-virtual {v15, v10}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 84
    invoke-virtual {v0, v10}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_9

    .line 85
    :cond_d
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->u0:Ljava/lang/String;

    invoke-virtual {v15, v8}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 86
    invoke-virtual {v0, v8}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_9

    :cond_e
    const/4 v3, 0x2

    .line 87
    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 88
    :goto_9
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v8, 0x7f120582

    .line 89
    invoke-virtual {v12, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    new-instance v8, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v10, 0x7f12006e

    .line 91
    invoke-virtual {v12, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v10, v17

    .line 92
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v0, 0x32

    const/4 v1, 0x0

    .line 100
    invoke-virtual {v10, v0, v1, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 101
    new-instance v3, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v3, v0, v1, v0, v1}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 103
    invoke-virtual {v3, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    move-object/from16 v0, v16

    .line 104
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f120521

    .line 105
    invoke-virtual {v12, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/e39/ak/e39ibus/app/r1/g$d;

    invoke-direct {v3, v12, v2, v9}, Lcom/e39/ak/e39ibus/app/r1/g$d;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;[ILandroid/content/SharedPreferences;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 106
    invoke-virtual {v12, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/g$e;

    invoke-direct {v2, v12}, Lcom/e39/ak/e39ibus/app/r1/g$e;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 107
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_7
        0xc81 -> :sswitch_6
        0xca9 -> :sswitch_5
        0xcae -> :sswitch_4
        0xccc -> :sswitch_3
        0xd2b -> :sswitch_2
        0xdbe -> :sswitch_1
        0xe43 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method V1()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/c/b;->b(Landroid/content/res/Resources;)I

    move-result v0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->l0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->m0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->n0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->o0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->p0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->q0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->c0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->e0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 10
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->i0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 11
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->f0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 12
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->j0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 13
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->g0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->k0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    .line 15
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->h0:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/e39/ak/e39ibus/app/r1/g;->a2(Landroid/widget/TextView;I)V

    return-void
.end method

.method public W1([I)V
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->U([I)V

    const/4 p1, 0x1

    .line 2
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->u0:Z

    return-void
.end method

.method public X1([I)V
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->I0([I)[Ljava/lang/String;

    const/4 p1, 0x1

    .line 2
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->t0:Z

    return-void
.end method

.method public Y1()V
    .locals 4

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->I0:Ljava/lang/String;

    const-string v1, "1"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, " "

    if-eqz v0, :cond_0

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->I0:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120540

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 3
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->I0:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120541

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4
    :goto_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->e0:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 5
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->J0:Ljava/lang/String;

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->f0:Landroid/widget/TextView;

    if-eqz v2, :cond_2

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120542

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->f0:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->g0:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 11
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->H0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->k0:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 13
    sget-char v1, Lcom/e39/ak/e39ibus/app/o1;->Q0:C

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 14
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->h0:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 15
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 16
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->i0:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    .line 17
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->s0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->j0:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->t0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->v0:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->u0:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->w0:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->y0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 20
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/g;->j0:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public Z1()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->t0:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v2, "InfoFragment"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->F0:[I

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_0
    const-wide/16 v2, 0xc8

    .line 4
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 6
    :goto_0
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/g;->u0:Z

    if-nez v0, :cond_1

    .line 7
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->p0:[I

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_1
    return-void
.end method

.method a2(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    int-to-float p2, p2

    .line 1
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method public b2(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/g$j;

    invoke-direct {v1, p0, p1, p2}, Lcom/e39/ak/e39ibus/app/r1/g$j;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c006a

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2
    sget p2, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    invoke-static {p1, v0, p2, v0, v0}, Lcom/e39/ak/e39ibus/app/c1;->i2(Landroid/view/View;IIII)V

    .line 3
    new-instance p2, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->s0:Lcom/e39/ak/e39ibus/app/e1;

    const p2, 0x7f090360

    .line 4
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->d0:Landroid/widget/ProgressBar;

    .line 5
    sget-object p2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string p3, "Light"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 6
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->d0:Landroid/widget/ProgressBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f080380

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ProgressBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7
    :cond_0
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

    .line 8
    invoke-virtual {p2}, Ljava/lang/NullPointerException;->printStackTrace()V

    :goto_0
    const p2, 0x7f090302

    .line 9
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->c0:Landroid/widget/TextView;

    const p2, 0x7f0902a2

    .line 10
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->l0:Landroid/widget/TextView;

    const p2, 0x7f090242

    .line 11
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->m0:Landroid/widget/TextView;

    const p2, 0x7f09049e

    .line 12
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->n0:Landroid/widget/TextView;

    const p2, 0x7f0903e1

    .line 13
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->o0:Landroid/widget/TextView;

    const p2, 0x7f090201

    .line 14
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->q0:Landroid/widget/TextView;

    const p2, 0x7f090082

    .line 15
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->p0:Landroid/widget/TextView;

    const p2, 0x7f0903e3

    .line 16
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->e0:Landroid/widget/TextView;

    const p2, 0x7f0903e4

    .line 17
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->f0:Landroid/widget/TextView;

    const p2, 0x7f0904b3

    .line 18
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->g0:Landroid/widget/TextView;

    const p2, 0x7f0902a3

    .line 19
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->h0:Landroid/widget/TextView;

    const p2, 0x7f090243

    .line 20
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->i0:Landroid/widget/TextView;

    const p2, 0x7f09049f

    .line 21
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->j0:Landroid/widget/TextView;

    const p2, 0x7f090202

    .line 22
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->k0:Landroid/widget/TextView;

    const p2, 0x7f0903e8

    .line 23
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->r0:Landroid/widget/ImageView;

    .line 24
    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/g$g;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/g$g;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 25
    sget-object p2, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string p3, "E46"

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    sget p2, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    if-nez p2, :cond_1

    .line 26
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->d0:Landroid/widget/ProgressBar;

    const/4 p3, 0x4

    invoke-virtual {p2, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 27
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->c0:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 28
    :cond_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->d0:Landroid/widget/ProgressBar;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/g$h;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/g$h;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;)V

    invoke-virtual {p2, p3}, Landroid/widget/ProgressBar;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 29
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g;->d0:Landroid/widget/ProgressBar;

    new-instance p3, Lcom/e39/ak/e39ibus/app/r1/g$i;

    invoke-direct {p3, p0}, Lcom/e39/ak/e39ibus/app/r1/g$i;-><init>(Lcom/e39/ak/e39ibus/app/r1/g;)V

    invoke-virtual {p2, p3}, Landroid/widget/ProgressBar;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 30
    :goto_1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/r1/g;->V1()V

    return-object p1
.end method

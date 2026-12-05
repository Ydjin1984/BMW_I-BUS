.class public Lcom/e39/ak/e39ibus/app/PrefsFragment;
.super Landroidx/preference/g;
.source "PrefsFragment.java"


# static fields
.field public static l0:Z

.field public static m0:Z

.field static n0:Z

.field static o0:[Ljava/lang/String;

.field static p0:I

.field static q0:Ljava/lang/String;

.field public static final r0:Ljava/lang/String;


# instance fields
.field s0:I

.field t0:Ljava/lang/String;

.field u0:Lcom/e39/ak/e39ibus/app/e1;

.field v0:Z

.field w0:Landroid/widget/ListView;

.field x0:Landroid/content/BroadcastReceiver;

.field private y0:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/e39/ak/e39ibus/app/s1/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e4fba38230125L    # 3.7200417153799248E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->r0:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->l0:Z

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->m0:Z

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->n0:Z

    .line 4
    sput v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    const-wide v0, 0x2d5e4fa338230125L    # 3.7199986439574616E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroidx/preference/g;-><init>()V

    const-wide v0, 0x2d5e4aef38230125L    # 3.717743948625042E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->t0:Ljava/lang/String;

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->v0:Z

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o2;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->x0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic A2(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method static synthetic B2(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method static synthetic C2(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method static synthetic D2(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method static synthetic E2(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method private F2()V
    .locals 2

    .line 1
    :try_start_0
    new-instance v0, Lcom/e39/ak/e39ibus/app/s1/d;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/s1/d;-><init>(Landroid/app/Activity;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/AsyncTask;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->y0:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private G2(Landroid/view/View;I)V
    .locals 7

    const v0, 0x7f0900e3

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->w0:Landroid/widget/ListView;

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 3
    new-instance p1, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->y0:Ljava/util/List;

    const v4, 0x7f0c0074

    move-object v1, p1

    move-object v2, p0

    move v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/e39/ak/e39ibus/app/PrefsFragment$e2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroid/content/Context;ILjava/util/List;I)V

    .line 4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->y0:Ljava/util/List;

    new-instance v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$f2;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$f2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-static {p2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 5
    new-instance p2, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/s1/c;-><init>()V

    const-wide v1, 0x2d5e4fef38230125L    # 3.7201409669186443E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    const v1, 0x7f120443

    .line 7
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x108005a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->y0:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 10
    new-instance p2, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/s1/c;-><init>()V

    const-wide v1, 0x2d5e4fee38230125L    # 3.7201390942481024E-90

    .line 11
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    const-wide v1, 0x2d5e4fe538230125L    # 3.7201222402132255E-90

    .line 12
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    .line 13
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080230

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->y0:Ljava/util/List;

    invoke-interface {v1, v0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 15
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->w0:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method static synthetic o2(Lcom/e39/ak/e39ibus/app/PrefsFragment;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->y0:Ljava/util/List;

    return-object p0
.end method

.method private p2(Landroid/app/AlertDialog;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->w0:Landroid/widget/ListView;

    new-instance v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;

    invoke-direct {v1, p0, p2, p1}, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;ILandroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method static synthetic y2(Landroid/widget/EditText;)V
    .locals 1

    const/16 v0, 0x10

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method

.method static synthetic z2(Landroid/widget/EditText;)V
    .locals 1

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setInputType(I)V

    return-void
.end method


# virtual methods
.method H2(Landroidx/preference/Preference;)V
    .locals 0

    return-void
.end method

.method public L0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->x0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    const-wide v0, 0x2d5e4f0d38230125L    # 3.71971774337618E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e4f0338230125L    # 3.7196990166707613E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public Q0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    .line 2
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5e48ba38230125L    # 3.7166858897688814E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e488338230125L    # 3.716582892889078E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e4f5a38230125L    # 3.7198619390079046E-90

    .line 5
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->x0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    const-wide v0, 0x2d5e4f2738230125L    # 3.719766432810269E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e4f1538230125L    # 3.719732724740515E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public T0()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroidx/preference/g;->T0()V

    .line 2
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-wide v1, 0x2d5e4ffa38230125L    # 3.720161566294605E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public b2(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 41

    move-object/from16 v15, p0

    move-object/from16 v1, p2

    const-wide v2, 0x2d5e4ac538230125L    # 3.717665296462283E-90

    .line 1
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e4abb38230125L    # 3.7176465697568642E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->t()Landroid/os/Bundle;

    move-result-object v2

    const v3, 0x7f150002

    if-eqz v2, :cond_0

    .line 3
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->t()Landroid/os/Bundle;

    move-result-object v2

    const-wide v4, 0x2d5e4aad38230125L    # 3.717620352369278E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 4
    invoke-virtual {v15, v3, v2}, Landroidx/preference/g;->l2(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5
    :catch_0
    invoke-virtual {v15, v3, v1}, Landroidx/preference/g;->l2(ILjava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {v15, v3, v1}, Landroidx/preference/g;->l2(ILjava/lang/String;)V

    .line 7
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroidx/preference/g;->X1()Landroidx/preference/PreferenceScreen;

    move-result-object v1

    .line 8
    invoke-virtual {v15, v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->H2(Landroidx/preference/Preference;)V

    .line 9
    :try_start_1
    new-instance v1, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v1, v15, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    const-wide v1, 0x2d5e4aa538230125L    # 3.717605371004943E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Lcom/bytehamster/lib/preferencesearch/SearchPreference;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6

    if-eqz v1, :cond_1

    .line 11
    :try_start_2
    invoke-virtual {v1}, Lcom/bytehamster/lib/preferencesearch/SearchPreference;->M0()Lcom/bytehamster/lib/preferencesearch/t;

    move-result-object v1

    .line 12
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/app/e;

    invoke-virtual {v1, v2}, Lcom/bytehamster/lib/preferencesearch/t;->k(Landroidx/appcompat/app/e;)V

    .line 13
    invoke-virtual {v1, v3}, Lcom/bytehamster/lib/preferencesearch/t;->f(I)Lcom/bytehamster/lib/preferencesearch/t$b;

    const v2, 0x7f150003

    .line 14
    invoke-virtual {v1, v2}, Lcom/bytehamster/lib/preferencesearch/t;->f(I)Lcom/bytehamster/lib/preferencesearch/t$b;

    const v2, 0x7f150004

    .line 15
    invoke-virtual {v1, v2}, Lcom/bytehamster/lib/preferencesearch/t;->f(I)Lcom/bytehamster/lib/preferencesearch/t$b;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v1, v0

    move-object v2, v15

    goto/16 :goto_23

    :cond_1
    :goto_1
    const/4 v14, 0x0

    .line 16
    :try_start_3
    iput-boolean v14, v15, Lcom/e39/ak/e39ibus/app/PrefsFragment;->v0:Z

    const v1, 0x7f12029b

    .line 17
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/SwitchPreference;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_6

    const/4 v13, 0x1

    if-eqz v1, :cond_3

    .line 18
    :try_start_4
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v2, :cond_2

    const v2, 0x7f120439

    .line 19
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 20
    invoke-virtual {v1, v13}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    goto :goto_2

    :cond_2
    const v2, 0x7f12043a

    .line 21
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 22
    invoke-virtual {v1, v14}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 23
    :goto_2
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;

    invoke-direct {v2, v15, v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/SwitchPreference;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 24
    iput-boolean v13, v15, Lcom/e39/ak/e39ibus/app/PrefsFragment;->v0:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :cond_3
    const v1, 0x7f12029a

    .line 25
    :try_start_5
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/ListPreference;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_6

    const/16 v3, 0x15

    if-eqz v2, :cond_d

    .line 26
    :try_start_6
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    const-wide v5, 0x2d5e4a9438230125L    # 3.717573535605731E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/usb/UsbManager;

    if-eqz v4, :cond_a

    .line 27
    invoke-virtual {v4}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v4

    .line 28
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 29
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 30
    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 31
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v8}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v8

    .line 32
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v9}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v9

    const-wide v10, 0x2d5e4a9038230125L    # 3.7175660449235635E-90

    .line 33
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 34
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-static {v10}, Lcom/e39/ak/e39ibus/app/d3/b/i;->n(Landroid/hardware/usb/UsbDevice;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 35
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    if-lt v10, v3, :cond_7

    .line 36
    :try_start_7
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getSerialNumber()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_5

    .line 37
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getSerialNumber()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    const-wide v11, 0x2d5e4a9338230125L    # 3.717571662935189E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 38
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getSerialNumber()Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x2d5e4a8838230125L    # 3.7175510635592285E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 39
    aget-object v10, v10, v14

    goto :goto_4

    .line 40
    :cond_5
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getProductName()Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x2d5e4a8a38230125L    # 3.7175548089003123E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    const-wide v10, 0x2d5e497f38230125L    # 3.717054805865631E-90

    .line 41
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    .line 42
    :cond_6
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getProductName()Ljava/lang/String;

    move-result-object v10
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_4

    .line 43
    :catch_2
    :try_start_8
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getProductName()Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    .line 44
    :cond_7
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v10

    .line 45
    :goto_4
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v16, 0x2d5e496d38230125L    # 3.7170210977958774E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v11, 0x2d5e496538230125L    # 3.7170061164315424E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5e496738230125L    # 3.717009861772626E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    .line 47
    :cond_8
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v7, v4, [Ljava/lang/String;

    .line 48
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-array v8, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v4, :cond_9

    .line 49
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    aput-object v10, v7, v9

    .line 50
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    aput-object v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 51
    :cond_9
    invoke-virtual {v2, v7}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 52
    invoke-virtual {v2, v8}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 53
    :cond_a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const v5, 0x7f120437

    invoke-virtual {v15, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e496138230125L    # 3.716998625749375E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 54
    sget-object v5, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5e496238230125L    # 3.7170004984199167E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e495738230125L    # 3.716979899043956E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v14

    const-wide v6, 0x2d5e495138230125L    # 3.716968663020705E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    sget-object v5, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e494c38230125L    # 3.7169592996679954E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v1, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0x2d5e494138230125L    # 3.716938700292035E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_6

    .line 55
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    .line 56
    :cond_c
    :goto_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e493c38230125L    # 3.7169293369393254E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 57
    :goto_7
    invoke-virtual {v2, v1}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 58
    new-instance v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$k3;

    invoke-direct {v1, v15, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$k3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v2, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    :cond_d
    const v1, 0x7f1201b8

    .line 59
    :try_start_9
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    if-eqz v1, :cond_e

    .line 60
    :try_start_a
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$v3;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$v3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    :cond_e
    const v1, 0x7f12021a

    .line 61
    :try_start_b
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6

    if-eqz v1, :cond_f

    .line 62
    :try_start_c
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$g4;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$g4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    :cond_f
    const v1, 0x7f12024e

    .line 63
    :try_start_d
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_6

    if-eqz v1, :cond_10

    .line 64
    :try_start_e
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$r4;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$r4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1

    :cond_10
    const v1, 0x7f12023c

    .line 65
    :try_start_f
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_6

    if-eqz v1, :cond_11

    .line 66
    :try_start_10
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$c5;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$c5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_1

    :cond_11
    const v1, 0x7f12019e

    .line 67
    :try_start_11
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/ListPreference;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_6

    if-eqz v1, :cond_12

    .line 68
    :try_start_12
    invoke-virtual {v1}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 69
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$n5;

    invoke-direct {v2, v15, v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment$n5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_1

    :cond_12
    const v1, 0x7f12017e

    .line 70
    :try_start_13
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_6

    if-eqz v1, :cond_13

    .line 71
    :try_start_14
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_1

    :cond_13
    const v1, 0x7f1202ad

    .line 72
    :try_start_15
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/ListPreference;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_6

    if-eqz v1, :cond_19

    .line 73
    :try_start_16
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f030040

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 74
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 75
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    .line 76
    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_14

    .line 77
    new-instance v5, Ljava/util/Locale;

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    :cond_14
    const/4 v6, 0x0

    .line 78
    :goto_8
    array-length v7, v2

    if-ge v6, v7, :cond_15

    .line 79
    new-instance v7, Ljava/util/Locale;

    aget-object v8, v2, v6

    invoke-direct {v7, v8}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 80
    :cond_15
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$k;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$k;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-static {v4, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 81
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 82
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 83
    invoke-virtual {v4, v14, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 84
    :cond_16
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    .line 85
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    .line 86
    :goto_9
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_18

    .line 87
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-ne v5, v8, :cond_17

    .line 88
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Locale;

    .line 89
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v14, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    goto :goto_a

    .line 90
    :cond_17
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Locale;

    .line 91
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v14, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5e492438230125L    # 3.7168843928463204E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-virtual {v8, v8}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v14, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v8}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    .line 93
    :goto_a
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Locale;

    invoke-virtual {v8}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_9

    .line 94
    :cond_18
    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 95
    invoke-virtual {v1, v6}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 96
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$v;

    invoke-direct {v2, v15, v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment$v;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 97
    invoke-virtual {v1}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_1

    :cond_19
    const v1, 0x7f1204cd

    .line 98
    :try_start_17
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_6

    if-eqz v1, :cond_1a

    .line 99
    :try_start_18
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$g0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$g0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_1

    :cond_1a
    const v1, 0x7f1202af

    .line 100
    :try_start_19
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_6

    if-eqz v1, :cond_1b

    .line 101
    :try_start_1a
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$r0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$r0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_1

    :cond_1b
    const v1, 0x7f1202b0

    .line 102
    :try_start_1b
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_6

    if-eqz v1, :cond_1c

    .line 103
    :try_start_1c
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$c1;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$c1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_1

    :cond_1c
    const v2, 0x7f1202a1

    .line 104
    :try_start_1d
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_6

    if-eqz v1, :cond_1d

    .line 105
    :try_start_1e
    new-instance v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$n1;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$n1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v2, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_1

    :cond_1d
    const v1, 0x7f1202a9

    .line 106
    :try_start_1f
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_6

    if-eqz v1, :cond_1e

    .line 107
    :try_start_20
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$y1;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$y1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_1

    :cond_1e
    const v1, 0x7f120238

    .line 108
    :try_start_21
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_6

    if-eqz v1, :cond_1f

    .line 109
    :try_start_22
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$j2;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_1

    :cond_1f
    const v1, 0x7f120187

    .line 110
    :try_start_23
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_6

    if-eqz v1, :cond_20

    .line 111
    :try_start_24
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$m2;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$m2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_1

    :cond_20
    const v1, 0x7f1204d3

    .line 112
    :try_start_25
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_6

    if-eqz v1, :cond_21

    .line 113
    :try_start_26
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$n2;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$n2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_1

    :cond_21
    const v1, 0x7f120242

    .line 114
    :try_start_27
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_6

    if-eqz v1, :cond_22

    .line 115
    :try_start_28
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$p2;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$p2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_1

    :cond_22
    const v1, 0x7f1204c2

    .line 116
    :try_start_29
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_6

    if-eqz v1, :cond_23

    .line 117
    :try_start_2a
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$q2;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$q2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_1

    :cond_23
    const v1, 0x7f1201a5

    .line 118
    :try_start_2b
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_6

    if-eqz v1, :cond_24

    .line 119
    :try_start_2c
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$r2;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$r2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_1

    :cond_24
    const v2, 0x7f1201f6

    .line 120
    :try_start_2d
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_6

    if-eqz v2, :cond_25

    .line 121
    :try_start_2e
    new-instance v4, Lcom/e39/ak/e39ibus/app/PrefsFragment$s2;

    invoke-direct {v4, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$s2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v2, v4}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_1

    :cond_25
    const v4, 0x7f1201a6

    .line 122
    :try_start_2f
    invoke-virtual {v15, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_6

    if-eqz v4, :cond_26

    .line 123
    :try_start_30
    new-instance v5, Lcom/e39/ak/e39ibus/app/PrefsFragment$t2;

    invoke-direct {v5, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$t2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v4, v5}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_1

    :cond_26
    const v5, 0x7f1201f7

    .line 124
    :try_start_31
    invoke-virtual {v15, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_6

    if-eqz v5, :cond_27

    .line 125
    :try_start_32
    new-instance v6, Lcom/e39/ak/e39ibus/app/PrefsFragment$u2;

    invoke-direct {v6, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$u2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v5, v6}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_1

    :cond_27
    const v6, 0x7f1201a9

    .line 126
    :try_start_33
    invoke-virtual {v15, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_33} :catch_6

    if-eqz v6, :cond_28

    .line 127
    :try_start_34
    new-instance v7, Lcom/e39/ak/e39ibus/app/PrefsFragment$v2;

    invoke-direct {v7, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$v2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v6, v7}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_1

    :cond_28
    const v7, 0x7f1201aa

    .line 128
    :try_start_35
    invoke-virtual {v15, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_6

    if-eqz v7, :cond_29

    .line 129
    :try_start_36
    new-instance v8, Lcom/e39/ak/e39ibus/app/PrefsFragment$w2;

    invoke-direct {v8, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$w2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v7, v8}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_1

    :cond_29
    const v8, 0x7f120192

    .line 130
    :try_start_37
    invoke-virtual {v15, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15, v8}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v8

    check-cast v8, Landroidx/preference/MultiSelectListPreference;
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_6

    const/4 v9, 0x5

    const/4 v10, 0x4

    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eqz v8, :cond_2b

    :try_start_38
    new-array v3, v9, [Ljava/lang/String;

    const v9, 0x7f1203e5

    .line 131
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v3, v14

    const v9, 0x7f1203e6

    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v3, v13

    const v9, 0x7f1203e7

    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v3, v12

    const v9, 0x7f1203e4

    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v3, v11

    const v9, 0x7f1203e2

    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v3, v10

    const/4 v9, 0x5

    new-array v10, v9, [Ljava/lang/String;

    const-wide v17, 0x2d5e492038230125L    # 3.716876902164153E-90

    .line 132
    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v10, v14

    const-wide v17, 0x2d5e492238230125L    # 3.7168806475052366E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v10, v13

    const-wide v17, 0x2d5e491c38230125L    # 3.7168694114819853E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v10, v12

    const-wide v17, 0x2d5e491e38230125L    # 3.716873156823069E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v10, v11

    const-wide v17, 0x2d5e491838230125L    # 3.716861920799818E-90

    invoke-static/range {v17 .. v18}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    const/16 v16, 0x4

    aput-object v9, v10, v16

    .line 133
    invoke-virtual {v8, v10}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 134
    invoke-virtual {v8, v3}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V

    .line 135
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$x2;

    invoke-direct {v3, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$x2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v8, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 136
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->l5:Z

    if-eqz v3, :cond_2a

    .line 137
    invoke-virtual {v1, v13}, Landroidx/preference/Preference;->q0(Z)V

    .line 138
    invoke-virtual {v2, v13}, Landroidx/preference/Preference;->q0(Z)V

    goto :goto_b

    .line 139
    :cond_2a
    invoke-virtual {v1, v14}, Landroidx/preference/Preference;->q0(Z)V

    .line 140
    invoke-virtual {v2, v14}, Landroidx/preference/Preference;->q0(Z)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_1

    :cond_2b
    :goto_b
    const v3, 0x7f120249

    .line 141
    :try_start_39
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_39} :catch_6

    if-eqz v3, :cond_2c

    .line 142
    :try_start_3a
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$y2;

    invoke-direct {v9, v15, v1, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$y2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;Landroidx/preference/Preference;)V

    invoke-virtual {v3, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_1

    :cond_2c
    const v3, 0x7f1201d6

    .line 143
    :try_start_3b
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/CheckBoxPreference;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3b} :catch_6

    if-eqz v3, :cond_2d

    .line 144
    :try_start_3c
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$a3;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$a3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v3, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3c} :catch_1

    :cond_2d
    const v9, 0x7f1201ee

    .line 145
    :try_start_3d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/MultiSelectListPreference;
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_3d} :catch_6

    if-eqz v9, :cond_2e

    const/4 v10, 0x4

    :try_start_3e
    new-array v11, v10, [Ljava/lang/String;

    const v10, 0x7f1202f4

    .line 146
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v18

    aput-object v18, v11, v14

    const v14, 0x7f12015b

    invoke-virtual {v15, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v19

    aput-object v19, v11, v13

    const v13, 0x7f1200a4

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v20

    aput-object v20, v11, v12

    const v12, 0x7f120154

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v21

    const/16 v17, 0x3

    aput-object v21, v11, v17

    invoke-virtual {v9, v11}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V

    const/4 v11, 0x4

    new-array v12, v11, [Ljava/lang/String;

    .line 147
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    aput-object v10, v12, v11

    invoke-virtual {v15, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    aput-object v10, v12, v11

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v12, v11

    const v10, 0x7f120154

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x3

    aput-object v10, v12, v11

    invoke-virtual {v9, v12}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 148
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$b3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$b3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_3e} :catch_1

    :cond_2e
    const v9, 0x7f1204c6

    .line 149
    :try_start_3f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_3f} :catch_6

    if-eqz v9, :cond_2f

    .line 150
    :try_start_40
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$c3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$c3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_40} :catch_1

    :cond_2f
    const v9, 0x7f1201a3

    .line 151
    :try_start_41
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    move-object v14, v9

    check-cast v14, Landroidx/preference/ListPreference;
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_41} :catch_6

    if-eqz v14, :cond_30

    .line 152
    :try_start_42
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$d3;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$d3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v14, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_42} :catch_1

    :cond_30
    const v9, 0x7f120297

    .line 153
    :try_start_43
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    move-object v13, v9

    check-cast v13, Landroidx/preference/ListPreference;
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_43} :catch_6

    if-eqz v13, :cond_32

    .line 154
    :try_start_44
    sget-object v9, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v10, 0x2d5e491a38230125L    # 3.7168656661409016E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_31

    const v9, 0x7f03001a

    .line 155
    invoke-virtual {v13, v9}, Landroidx/preference/ListPreference;->Z0(I)V

    const v9, 0x7f030038

    .line 156
    invoke-virtual {v13, v9}, Landroidx/preference/ListPreference;->b1(I)V

    .line 157
    :cond_31
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$e3;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$e3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v13, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 158
    sget-object v9, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v10, 0x2d5e491638230125L    # 3.716858175458734E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_32

    const/4 v9, 0x0

    .line 159
    invoke-virtual {v13, v9}, Landroidx/preference/Preference;->q0(Z)V

    const v9, 0x7f120336

    .line 160
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_44} :catch_1

    :cond_32
    const v9, 0x7f1204bd

    .line 161
    :try_start_45
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Landroidx/preference/ListPreference;
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_45} :catch_6

    if-eqz v12, :cond_33

    .line 162
    :try_start_46
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$f3;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$f3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v12, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_46} :catch_1

    :cond_33
    const v9, 0x7f1201bf

    .line 163
    :try_start_47
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Landroidx/preference/MultiSelectListPreference;
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_47} :catch_6

    if-eqz v11, :cond_34

    .line 164
    :try_start_48
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$g3;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$g3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v11, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_48} :catch_1

    :cond_34
    const v9, 0x7f1204c1

    .line 165
    :try_start_49
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_49} :catch_6

    if-eqz v9, :cond_35

    .line 166
    :try_start_4a
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$h3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$h3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_4a} :catch_1

    :cond_35
    const v9, 0x7f120226

    .line 167
    :try_start_4b
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_4b} :catch_6

    if-eqz v9, :cond_36

    .line 168
    :try_start_4c
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$i3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$i3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_4c} :catch_1

    :cond_36
    const v9, 0x7f1202a8

    .line 169
    :try_start_4d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_4d} :catch_6

    if-eqz v9, :cond_38

    .line 170
    :try_start_4e
    sget-object v10, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v21, 0x2d5e491238230125L    # 3.7168506847765666E-90

    move-object/from16 v23, v12

    invoke-static/range {v21 .. v22}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v12}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_37

    const v10, 0x7f030010

    .line 171
    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->Z0(I)V

    const v10, 0x7f03002f

    .line 172
    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->b1(I)V

    .line 173
    :cond_37
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$j3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_4e} :catch_1

    goto :goto_c

    :cond_38
    move-object/from16 v23, v12

    :goto_c
    const v9, 0x7f1204c3

    .line 174
    :try_start_4f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_4f} :catch_6

    if-eqz v9, :cond_39

    .line 175
    :try_start_50
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$l3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$l3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_50} :catch_1

    :cond_39
    const v9, 0x7f120227

    .line 176
    :try_start_51
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_51} :catch_6

    if-eqz v9, :cond_3a

    .line 177
    :try_start_52
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$m3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$m3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_52} :catch_1

    :cond_3a
    const v9, 0x7f120225

    .line 178
    :try_start_53
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_53} :catch_6

    if-eqz v9, :cond_3b

    .line 179
    :try_start_54
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$n3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$n3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_54} :catch_1

    :cond_3b
    const v9, 0x7f120228

    .line 180
    :try_start_55
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_55} :catch_6

    if-eqz v9, :cond_3c

    .line 181
    :try_start_56
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$o3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_56} :catch_1

    :cond_3c
    const v9, 0x7f1204c4

    .line 182
    :try_start_57
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_57} :catch_6

    if-eqz v9, :cond_3d

    .line 183
    :try_start_58
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$p3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$p3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_58} :catch_1

    :cond_3d
    const v9, 0x7f1204c5

    .line 184
    :try_start_59
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_59} :catch_6

    if-eqz v9, :cond_3e

    .line 185
    :try_start_5a
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$q3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$q3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5a} :catch_1

    :cond_3e
    const v9, 0x7f1204d1

    .line 186
    :try_start_5b
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5b} :catch_6

    if-eqz v9, :cond_40

    .line 187
    :try_start_5c
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->W0()[Ljava/lang/CharSequence;

    move-result-object v10

    array-length v10, v10

    const/4 v12, 0x1

    sub-int/2addr v10, v12

    new-array v12, v10, [Ljava/lang/String;

    move-object/from16 v21, v13

    .line 188
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->U0()[Ljava/lang/CharSequence;

    move-result-object v13

    array-length v13, v13

    const/16 v19, 0x1

    add-int/lit8 v13, v13, -0x1

    new-array v13, v13, [Ljava/lang/String;

    move-object/from16 v22, v14

    const/4 v14, 0x0

    :goto_d
    if-ge v14, v10, :cond_3f

    .line 189
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->W0()[Ljava/lang/CharSequence;

    move-result-object v24

    add-int/lit8 v25, v14, 0x1

    aget-object v24, v24, v25

    aput-object v24, v12, v14

    .line 190
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->U0()[Ljava/lang/CharSequence;

    move-result-object v24

    aget-object v24, v24, v25

    aput-object v24, v13, v14

    move/from16 v14, v25

    goto :goto_d

    .line 191
    :cond_3f
    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 192
    invoke-virtual {v9, v13}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 193
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$r3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$r3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5c} :catch_1

    goto :goto_e

    :cond_40
    move-object/from16 v21, v13

    move-object/from16 v22, v14

    :goto_e
    const v9, 0x7f1204c0

    .line 194
    :try_start_5d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/MultiSelectListPreference;
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_5d} :catch_6

    if-eqz v9, :cond_41

    .line 195
    :try_start_5e
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$s3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$s3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_5e} :catch_1

    :cond_41
    const v9, 0x7f1202ab

    .line 196
    :try_start_5f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_5f} :catch_6

    if-eqz v9, :cond_42

    .line 197
    :try_start_60
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$t3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$t3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_60} :catch_1

    :cond_42
    const v9, 0x7f1204d4

    .line 198
    :try_start_61
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_61} :catch_6

    if-eqz v9, :cond_43

    .line 199
    :try_start_62
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$u3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$u3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_62} :catch_1

    :cond_43
    const v9, 0x7f1202ac

    .line 200
    :try_start_63
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_63} :catch_6

    if-eqz v9, :cond_44

    .line 201
    :try_start_64
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$w3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$w3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 202
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$x3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$x3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_64} :catch_1

    :cond_44
    const v9, 0x7f1204d2

    .line 203
    :try_start_65
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_65} :catch_6

    if-eqz v9, :cond_45

    .line 204
    :try_start_66
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$y3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$y3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 205
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$z3;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$z3;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_66} :catch_1

    :cond_45
    const v9, 0x7f1204cf

    .line 206
    :try_start_67
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_67} :catch_6

    if-eqz v9, :cond_46

    .line 207
    :try_start_68
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$a4;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$a4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_68} :catch_1

    :cond_46
    const v9, 0x7f1202a6

    .line 208
    :try_start_69
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_69} :catch_6

    if-eqz v9, :cond_47

    .line 209
    :try_start_6a
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$b4;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$b4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_6a} :catch_1

    :cond_47
    const v9, 0x7f1204ce

    .line 210
    :try_start_6b
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_6b} :catch_6

    if-eqz v9, :cond_48

    .line 211
    :try_start_6c
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$c4;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$c4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_6c} :catch_1

    :cond_48
    const v9, 0x7f1202b3

    .line 212
    :try_start_6d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_6d} :catch_6

    if-eqz v9, :cond_49

    .line 213
    :try_start_6e
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$d4;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$d4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 214
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_6e} :catch_1

    :cond_49
    const v9, 0x7f1202b1

    .line 215
    :try_start_6f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_6f} :catch_6

    if-eqz v9, :cond_4a

    .line 216
    :try_start_70
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$e4;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$e4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 217
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_70} :catch_1

    :cond_4a
    const v9, 0x7f1201dd

    .line 218
    :try_start_71
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_71} :catch_6

    if-eqz v9, :cond_4b

    const/4 v10, 0x2

    :try_start_72
    new-array v12, v10, [Ljava/lang/String;

    const v10, 0x7f120444

    .line 219
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v13, 0x0

    aput-object v10, v12, v13

    const v10, 0x7f120445

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v13, 0x1

    aput-object v10, v12, v13

    .line 220
    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 221
    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 222
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$f4;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$f4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 223
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_72} :catch_1

    :cond_4b
    const v9, 0x7f1202b2

    .line 224
    :try_start_73
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_73} :catch_6

    if-eqz v9, :cond_4c

    .line 225
    :try_start_74
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$h4;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$h4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 226
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_74} :catch_1

    :cond_4c
    const v9, 0x7f1202b4

    .line 227
    :try_start_75
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_75} :catch_6

    if-eqz v9, :cond_4d

    .line 228
    :try_start_76
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$i4;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$i4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 229
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_76} :catch_1

    :cond_4d
    const v9, 0x7f1202b5

    .line 230
    :try_start_77
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_77} :catch_6

    if-eqz v9, :cond_4e

    .line 231
    :try_start_78
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$j4;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 232
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_78} :catch_1

    :cond_4e
    const v9, 0x7f1201b6

    .line 233
    :try_start_79
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/MultiSelectListPreference;
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_79} :catch_6

    const/high16 v10, 0x7f120000

    if-eqz v9, :cond_4f

    const/4 v12, 0x4

    :try_start_7a
    new-array v13, v12, [Ljava/lang/String;

    const v12, 0x7f120400

    .line 234
    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    aput-object v12, v13, v14

    const v12, 0x7f12009d

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x1

    aput-object v12, v13, v14

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x2

    aput-object v12, v13, v14

    const v12, 0x7f120389

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x3

    aput-object v12, v13, v14

    .line 235
    sget-object v12, Lcom/e39/ak/e39ibus/app/o1;->u2:[Ljava/lang/String;

    invoke-virtual {v9, v12}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 236
    invoke-virtual {v9, v13}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V

    .line 237
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$k4;

    invoke-direct {v12, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$k4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/MultiSelectListPreference;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 238
    invoke-virtual {v9}, Landroidx/preference/MultiSelectListPreference;->W0()Ljava/util/Set;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_7a} :catch_1

    :cond_4f
    const v9, 0x7f120200

    .line 239
    :try_start_7b
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_7b} :catch_6

    if-eqz v9, :cond_50

    .line 240
    :try_start_7c
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$l4;

    invoke-direct {v12, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$l4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_7c} :catch_1

    :cond_50
    const v9, 0x7f1201dc

    .line 241
    :try_start_7d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_7d} :catch_6

    if-eqz v9, :cond_51

    .line 242
    :try_start_7e
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$m4;

    invoke-direct {v12, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$m4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 243
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_7e .. :try_end_7e} :catch_1

    :cond_51
    const v9, 0x7f12021c

    .line 244
    :try_start_7f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_7f} :catch_6

    if-eqz v9, :cond_52

    .line 245
    :try_start_80
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$n4;

    invoke-direct {v12, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$n4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 246
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_80} :catch_1

    :cond_52
    const v9, 0x7f12029e

    .line 247
    :try_start_81
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_81} :catch_6

    if-eqz v9, :cond_53

    .line 248
    :try_start_82
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$o4;

    invoke-direct {v12, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 249
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_82} :catch_1

    :cond_53
    const v9, 0x7f12020f

    .line 250
    :try_start_83
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_83} :catch_6

    if-eqz v9, :cond_54

    .line 251
    :try_start_84
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$p4;

    invoke-direct {v12, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$p4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_84} :catch_1

    :cond_54
    const v9, 0x7f12021b

    .line 252
    :try_start_85
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_85} :catch_6

    if-eqz v9, :cond_55

    .line 253
    :try_start_86
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$q4;

    invoke-direct {v12, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$q4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_86} :catch_1

    :cond_55
    const v9, 0x7f1201e8

    .line 254
    :try_start_87
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_87} :catch_6

    if-eqz v9, :cond_56

    .line 255
    :try_start_88
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$s4;

    invoke-direct {v12, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$s4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_88} :catch_1

    :cond_56
    const v9, 0x7f12029c

    .line 256
    :try_start_89
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_89} :catch_6

    if-eqz v9, :cond_57

    .line 257
    :try_start_8a
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$t4;

    invoke-direct {v12, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$t4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_8a} :catch_1

    :cond_57
    const v9, 0x7f120224

    .line 258
    :try_start_8b
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_8b} :catch_6

    if-eqz v9, :cond_58

    .line 259
    :try_start_8c
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$u4;

    invoke-direct {v12, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$u4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_8c} :catch_1

    :cond_58
    const v9, 0x7f12021f

    .line 260
    :try_start_8d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_8d .. :try_end_8d} :catch_6

    if-eqz v9, :cond_59

    .line 261
    :try_start_8e
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$v4;

    invoke-direct {v12, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$v4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_8e} :catch_1

    :cond_59
    const v9, 0x7f1201ba

    .line 262
    :try_start_8f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    move-object v14, v9

    check-cast v14, Landroidx/preference/CheckBoxPreference;
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_8f} :catch_6

    if-eqz v14, :cond_5a

    .line 263
    :try_start_90
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$w4;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$w4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v14, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_90} :catch_1

    :cond_5a
    const v9, 0x7f1201bc

    .line 264
    :try_start_91
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    move-object v13, v9

    check-cast v13, Landroidx/preference/CheckBoxPreference;
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_91} :catch_6

    if-eqz v13, :cond_5b

    .line 265
    :try_start_92
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$x4;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$x4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v13, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_92} :catch_1

    :cond_5b
    const v9, 0x7f1201eb

    .line 266
    :try_start_93
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Landroidx/preference/CheckBoxPreference;
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_93} :catch_6

    if-eqz v12, :cond_5d

    .line 267
    :try_start_94
    invoke-virtual {v12}, Landroidx/preference/Preference;->C()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-wide v24, 0x2d5e490e38230125L    # 3.716843194094399E-90

    .line 268
    invoke-static/range {v24 .. v25}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    sget v24, Lcom/e39/ak/e39ibus/app/o1;->h3:I

    move-object/from16 v25, v13

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v10, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    .line 269
    sget-object v10, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-wide v27, 0x2d5e490a38230125L    # 3.7168357034122316E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5c

    const-wide v27, 0x2d5e490638230125L    # 3.716828212730064E-90

    .line 270
    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    sget-object v13, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v9, v10, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    .line 271
    :cond_5c
    invoke-virtual {v12, v9}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 272
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$y4;

    invoke-direct {v9, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$y4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v12, v9}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_94} :catch_1

    goto :goto_f

    :cond_5d
    move-object/from16 v25, v13

    :goto_f
    const v9, 0x7f1204bf

    .line 273
    :try_start_95
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_95} :catch_6

    if-eqz v9, :cond_5e

    .line 274
    :try_start_96
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$z4;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$z4;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_96} :catch_1

    :cond_5e
    const v9, 0x7f12017c

    .line 275
    :try_start_97
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_97} :catch_6

    if-eqz v9, :cond_5f

    .line 276
    :try_start_98
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$a5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$a5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_98} :catch_1

    :cond_5f
    const v9, 0x7f1201df

    .line 277
    :try_start_99
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_99} :catch_6

    if-eqz v9, :cond_60

    .line 278
    :try_start_9a
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$b5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$b5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_9a .. :try_end_9a} :catch_1

    :cond_60
    const v9, 0x7f12022f

    .line 279
    :try_start_9b
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/MultiSelectListPreference;
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_9b} :catch_6

    if-eqz v9, :cond_61

    .line 280
    :try_start_9c
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$d5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$d5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/MultiSelectListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_9c} :catch_1

    :cond_61
    const v9, 0x7f1201a0

    .line 281
    :try_start_9d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_9d .. :try_end_9d} :catch_6

    if-eqz v9, :cond_62

    .line 282
    :try_start_9e
    sget-object v10, Lcom/e39/ak/e39ibus/app/h;->a:Lcom/e39/ak/e39ibus/app/h;

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 283
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$e5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$e5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_9e .. :try_end_9e} :catch_1

    :cond_62
    const v9, 0x7f1202a7

    .line 284
    :try_start_9f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_9f} :catch_6

    if-eqz v9, :cond_63

    .line 285
    :try_start_a0
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/CheckBoxPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_a0} :catch_1

    :cond_63
    const v9, 0x7f120245

    .line 286
    :try_start_a1
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_a1 .. :try_end_a1} :catch_6

    if-eqz v9, :cond_64

    .line 287
    :try_start_a2
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$g5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$g5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_a2} :catch_1

    :cond_64
    const v9, 0x7f1201de

    .line 288
    :try_start_a3
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_a3 .. :try_end_a3} :catch_6

    if-eqz v9, :cond_65

    .line 289
    :try_start_a4
    sget-object v10, Lcom/e39/ak/e39ibus/app/f;->a:Lcom/e39/ak/e39ibus/app/f;

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 290
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$h5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$h5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 291
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v27, 0x2d5e49fd38230125L    # 3.7172907623539076E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v13, Lcom/e39/ak/e39ibus/app/j2/a;->z0:Ljava/lang/String;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_a4} :catch_1

    :cond_65
    const v9, 0x7f12029f

    .line 292
    :try_start_a5
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_a5
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_a5} :catch_6

    if-eqz v9, :cond_66

    .line 293
    :try_start_a6
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$i5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$i5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 294
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$j5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_a6} :catch_1

    :cond_66
    const v9, 0x7f120255

    .line 295
    :try_start_a7
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_a7 .. :try_end_a7} :catch_6

    if-eqz v9, :cond_67

    .line 296
    :try_start_a8
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 297
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_a8} :catch_1

    :cond_67
    const v9, 0x7f12024a

    .line 298
    :try_start_a9
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_a9
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_a9} :catch_6

    if-eqz v9, :cond_68

    .line 299
    :try_start_aa
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$l5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$l5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_aa} :catch_1

    :cond_68
    const v9, 0x7f120294

    .line 300
    :try_start_ab
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_ab .. :try_end_ab} :catch_6

    if-eqz v9, :cond_69

    .line 301
    :try_start_ac
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$m5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$m5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_ac} :catch_1

    :cond_69
    const v9, 0x7f120252

    .line 302
    :try_start_ad
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_ad .. :try_end_ad} :catch_6

    if-eqz v9, :cond_6a

    const/4 v10, 0x4

    :try_start_ae
    new-array v13, v10, [Ljava/lang/String;

    const-wide v27, 0x2d5e49ff38230125L    # 3.7172945076949914E-90

    .line 303
    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v18, 0x0

    aput-object v10, v13, v18

    const-wide v27, 0x2d5e49f938230125L    # 3.71728327167174E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v19, 0x1

    aput-object v10, v13, v19

    const-wide v27, 0x2d5e49fb38230125L    # 3.717287017012824E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v20, 0x2

    aput-object v10, v13, v20

    const-wide v27, 0x2d5e49f538230125L    # 3.7172757809895726E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v17, 0x3

    aput-object v10, v13, v17

    move-object/from16 v24, v14

    const/4 v10, 0x4

    new-array v14, v10, [Ljava/lang/String;

    const-wide v27, 0x2d5e49f738230125L    # 3.7172795263306564E-90

    .line 304
    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v18, 0x0

    aput-object v10, v14, v18

    const-wide v27, 0x2d5e49f138230125L    # 3.717268290307405E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v19, 0x1

    aput-object v10, v14, v19

    const-wide v27, 0x2d5e49f338230125L    # 3.717272035648489E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v20, 0x2

    aput-object v10, v14, v20

    const-wide v27, 0x2d5e49ed38230125L    # 3.7172607996252376E-90

    invoke-static/range {v27 .. v28}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/16 v17, 0x3

    aput-object v10, v14, v17

    .line 305
    invoke-virtual {v9, v13}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 306
    invoke-virtual {v9, v14}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 307
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$p5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$p5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_ae} :catch_1

    goto :goto_10

    :cond_6a
    move-object/from16 v24, v14

    :goto_10
    const v14, 0x7f120182

    .line 308
    :try_start_af
    invoke-virtual {v15, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_af} :catch_6

    const/16 v13, 0x8

    const/4 v14, 0x6

    if-eqz v9, :cond_6b

    :try_start_b0
    new-array v10, v13, [Ljava/lang/String;

    const-wide v29, 0x2d5e49ef38230125L    # 3.7172645449663214E-90

    .line 309
    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    const/16 v18, 0x0

    aput-object v29, v10, v18

    const-wide v29, 0x2d5e49eb38230125L    # 3.717257054284154E-90

    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    const/16 v19, 0x1

    aput-object v29, v10, v19

    const-wide v29, 0x2d5e49e738230125L    # 3.7172495636019864E-90

    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    const/16 v20, 0x2

    aput-object v29, v10, v20

    const-wide v29, 0x2d5e49e338230125L    # 3.717242072919819E-90

    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    const/16 v17, 0x3

    aput-object v29, v10, v17

    const-wide v29, 0x2d5e49df38230125L    # 3.7172345822376513E-90

    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    const/16 v16, 0x4

    aput-object v29, v10, v16

    const-wide v29, 0x2d5e49db38230125L    # 3.717227091555484E-90

    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    const/16 v30, 0x5

    aput-object v29, v10, v30

    const-wide v29, 0x2d5e49d738230125L    # 3.7172196008733163E-90

    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    aput-object v29, v10, v14

    const-wide v29, 0x2d5e49cb38230125L    # 3.717197128826814E-90

    invoke-static/range {v29 .. v30}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v29

    const/16 v28, 0x7

    aput-object v29, v10, v28

    .line 310
    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 311
    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 312
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$q5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$q5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 313
    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_b0} :catch_1

    :cond_6b
    const v9, 0x7f120251

    .line 314
    :try_start_b1
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_b1
    .catch Ljava/lang/Exception; {:try_start_b1 .. :try_end_b1} :catch_6

    if-eqz v9, :cond_6c

    .line 315
    :try_start_b2
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$r5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$r5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_b2} :catch_1

    :cond_6c
    const v9, 0x7f1201a2

    .line 316
    :try_start_b3
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_b3 .. :try_end_b3} :catch_6

    if-eqz v9, :cond_6d

    .line 317
    :try_start_b4
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$s5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$s5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_b4 .. :try_end_b4} :catch_1

    :cond_6d
    const v9, 0x7f12021e

    .line 318
    :try_start_b5
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_b5} :catch_6

    if-eqz v9, :cond_6e

    .line 319
    :try_start_b6
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$t5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$t5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_b6} :catch_1

    :cond_6e
    const v9, 0x7f1202a5

    .line 320
    :try_start_b7
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_b7
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_b7} :catch_6

    if-eqz v9, :cond_6f

    .line 321
    :try_start_b8
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$u5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$u5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_b8 .. :try_end_b8} :catch_1

    :cond_6f
    const v9, 0x7f1201d8

    .line 322
    :try_start_b9
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_b9 .. :try_end_b9} :catch_6

    if-eqz v9, :cond_70

    .line 323
    :try_start_ba
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$v5;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$v5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_ba .. :try_end_ba} :catch_1

    :cond_70
    const v9, 0x7f120219

    .line 324
    :try_start_bb
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_bb .. :try_end_bb} :catch_6

    if-eqz v9, :cond_71

    .line 325
    :try_start_bc
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$w5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$w5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 326
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const v13, 0x7f120548

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v30, 0x2d5e49c638230125L    # 3.7171877654741044E-90

    invoke-static/range {v30 .. v31}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_bc
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_bc} :catch_1

    :cond_71
    const v9, 0x7f1201d4

    .line 327
    :try_start_bd
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_bd .. :try_end_bd} :catch_6

    if-eqz v9, :cond_72

    .line 328
    :try_start_be
    sget-object v10, Lcom/e39/ak/e39ibus/app/g;->a:Lcom/e39/ak/e39ibus/app/g;

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 329
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$x5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$x5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 330
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v30, 0x2d5e49c038230125L    # 3.717176529450853E-90

    invoke-static/range {v30 .. v31}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v13, 0x7f120382

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_be
    .catch Ljava/lang/Exception; {:try_start_be .. :try_end_be} :catch_1

    :cond_72
    const v9, 0x7f120232

    .line 331
    :try_start_bf
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_bf
    .catch Ljava/lang/Exception; {:try_start_bf .. :try_end_bf} :catch_6

    if-eqz v9, :cond_73

    .line 332
    :try_start_c0
    sget-object v10, Lcom/e39/ak/e39ibus/app/c;->a:Lcom/e39/ak/e39ibus/app/c;

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 333
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$y5;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$y5;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 334
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v30, 0x2d5e49c238230125L    # 3.717180274791937E-90

    invoke-static/range {v30 .. v31}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v13, 0x7f120382

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_c0} :catch_1

    :cond_73
    const v9, 0x7f120230

    .line 335
    :try_start_c1
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_c1} :catch_6

    if-eqz v9, :cond_74

    .line 336
    :try_start_c2
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$a;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$a;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 337
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$b;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$b;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_c2 .. :try_end_c2} :catch_1

    :cond_74
    const v9, 0x7f12020a

    .line 338
    :try_start_c3
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_c3 .. :try_end_c3} :catch_6

    if-eqz v9, :cond_75

    .line 339
    :try_start_c4
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$c;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$c;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_c4 .. :try_end_c4} :catch_1

    :cond_75
    const v9, 0x7f1201ff

    .line 340
    :try_start_c5
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_c5 .. :try_end_c5} :catch_6

    if-eqz v9, :cond_76

    .line 341
    :try_start_c6
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$d;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$d;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_c6 .. :try_end_c6} :catch_1

    :cond_76
    const v9, 0x7f120248

    .line 342
    :try_start_c7
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_c7
    .catch Ljava/lang/Exception; {:try_start_c7 .. :try_end_c7} :catch_6

    if-eqz v9, :cond_77

    .line 343
    :try_start_c8
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$e;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$e;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_c8
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_c8} :catch_1

    :cond_77
    const v9, 0x7f1201ea

    .line 344
    :try_start_c9
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_c9
    .catch Ljava/lang/Exception; {:try_start_c9 .. :try_end_c9} :catch_6

    if-eqz v9, :cond_78

    .line 345
    :try_start_ca
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$f;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$f;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_ca} :catch_1

    :cond_78
    const v9, 0x7f12017f

    .line 346
    :try_start_cb
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/SwitchPreference;
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_cb} :catch_6

    if-eqz v9, :cond_79

    .line 347
    :try_start_cc
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$g;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$g;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_cc
    .catch Ljava/lang/Exception; {:try_start_cc .. :try_end_cc} :catch_1

    :cond_79
    const v9, 0x7f120180

    .line 348
    :try_start_cd
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/MultiSelectListPreference;
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_cd .. :try_end_cd} :catch_6

    if-eqz v9, :cond_7b

    .line 349
    :try_start_ce
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v13

    const v10, 0x7f03000e

    invoke-virtual {v13, v10}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v10

    .line 350
    sget-object v13, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    move-object/from16 v27, v12

    const v14, 0x7f120182

    invoke-virtual {v15, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const-wide v32, 0x2d5e49bc38230125L    # 3.7171690387686856E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v12, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x2d5e49b838230125L    # 3.717161548086518E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7a

    const/4 v12, 0x6

    new-array v13, v12, [Ljava/lang/String;

    const-wide v32, 0x2d5e49b438230125L    # 3.7171540574043506E-90

    .line 351
    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49b638230125L    # 3.7171578027454344E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x1

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49b038230125L    # 3.717146566722183E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x2

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49b238230125L    # 3.717150312063267E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x3

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49ac38230125L    # 3.7171390760400156E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x4

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49ae38230125L    # 3.7171428213810994E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x5

    aput-object v12, v13, v14

    const/4 v12, 0x6

    new-array v14, v12, [Ljava/lang/String;

    const/4 v12, 0x1

    .line 352
    aget-object v19, v10, v12

    const/16 v18, 0x0

    aput-object v19, v14, v18

    const/16 v20, 0x2

    aget-object v19, v10, v20

    aput-object v19, v14, v12

    const/4 v12, 0x3

    aget-object v17, v10, v12

    aput-object v17, v14, v20

    const/16 v16, 0x4

    aget-object v17, v10, v16

    aput-object v17, v14, v12

    const/16 v12, 0xf

    aget-object v10, v10, v12

    aput-object v10, v14, v16

    const v10, 0x7f120464

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x5

    aput-object v10, v14, v12

    goto/16 :goto_11

    :cond_7a
    const/16 v12, 0x9

    new-array v13, v12, [Ljava/lang/String;

    const-wide v32, 0x2d5e49a838230125L    # 3.717131585357848E-90

    .line 353
    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49aa38230125L    # 3.717135330698932E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x1

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49a438230125L    # 3.7171240946756806E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x2

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49a638230125L    # 3.7171278400167644E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x3

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49a038230125L    # 3.717116603993513E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x4

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e49a238230125L    # 3.717120349334597E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x5

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e499c38230125L    # 3.7171091133113456E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x6

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e499e38230125L    # 3.7171128586524293E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x7

    aput-object v12, v13, v14

    const-wide v32, 0x2d5e499838230125L    # 3.717101622629178E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/16 v14, 0x8

    aput-object v12, v13, v14

    const/16 v12, 0x9

    new-array v14, v12, [Ljava/lang/String;

    const/4 v12, 0x1

    .line 354
    aget-object v19, v10, v12

    const/16 v18, 0x0

    aput-object v19, v14, v18

    const/16 v20, 0x2

    aget-object v19, v10, v20

    aput-object v19, v14, v12

    const/4 v12, 0x3

    aget-object v17, v10, v12

    aput-object v17, v14, v20

    const/16 v16, 0x4

    aget-object v17, v10, v16

    aput-object v17, v14, v12

    const/16 v12, 0xf

    aget-object v12, v10, v12

    aput-object v12, v14, v16

    const/16 v12, 0x10

    aget-object v12, v10, v12

    const/16 v32, 0x5

    aput-object v12, v14, v32

    const/16 v12, 0x14

    aget-object v12, v10, v12

    const/16 v31, 0x6

    aput-object v12, v14, v31

    const/16 v12, 0x15

    aget-object v10, v10, v12

    const/4 v12, 0x7

    aput-object v10, v14, v12

    const v10, 0x7f120464

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/16 v12, 0x8

    aput-object v10, v14, v12

    .line 355
    :goto_11
    invoke-virtual {v9, v13}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 356
    invoke-virtual {v9, v14}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V

    .line 357
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$h;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$h;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_ce
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_ce} :catch_1

    goto :goto_12

    :cond_7b
    move-object/from16 v27, v12

    :goto_12
    const v9, 0x7f1201e1

    .line 358
    :try_start_cf
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/SwitchPreference;
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_cf} :catch_6

    if-eqz v9, :cond_7d

    .line 359
    :try_start_d0
    sget-boolean v10, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v10, :cond_7c

    .line 360
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const v12, 0x7f120136

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e499a38230125L    # 3.717105367970262E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v12, 0x7f120314

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 361
    :cond_7c
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$i;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$i;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_d0
    .catch Ljava/lang/Exception; {:try_start_d0 .. :try_end_d0} :catch_1

    :cond_7d
    const v9, 0x7f1201d5

    .line 362
    :try_start_d1
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_d1 .. :try_end_d1} :catch_6

    if-eqz v9, :cond_7e

    .line 363
    :try_start_d2
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$j;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_d2 .. :try_end_d2} :catch_1

    :cond_7e
    const v9, 0x7f1201f1

    .line 364
    :try_start_d3
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_d3 .. :try_end_d3} :catch_6

    if-eqz v9, :cond_7f

    .line 365
    :try_start_d4
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$l;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$l;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_d4 .. :try_end_d4} :catch_1

    :cond_7f
    const v9, 0x7f120295

    .line 366
    :try_start_d5
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_d5 .. :try_end_d5} :catch_6

    if-eqz v9, :cond_80

    .line 367
    :try_start_d6
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$m;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$m;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_d6
    .catch Ljava/lang/Exception; {:try_start_d6 .. :try_end_d6} :catch_1

    :cond_80
    const v9, 0x7f12019f

    .line 368
    :try_start_d7
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_d7
    .catch Ljava/lang/Exception; {:try_start_d7 .. :try_end_d7} :catch_6

    if-eqz v9, :cond_81

    .line 369
    :try_start_d8
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$n;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$n;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_d8
    .catch Ljava/lang/Exception; {:try_start_d8 .. :try_end_d8} :catch_1

    :cond_81
    const v9, 0x7f1201a1

    .line 370
    :try_start_d9
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_d9
    .catch Ljava/lang/Exception; {:try_start_d9 .. :try_end_d9} :catch_6

    if-eqz v9, :cond_82

    .line 371
    :try_start_da
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$o;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_da
    .catch Ljava/lang/Exception; {:try_start_da .. :try_end_da} :catch_1

    :cond_82
    const v9, 0x7f1201c7

    .line 372
    :try_start_db
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_db
    .catch Ljava/lang/Exception; {:try_start_db .. :try_end_db} :catch_6

    if-eqz v9, :cond_83

    .line 373
    :try_start_dc
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$p;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$p;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_dc
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_dc} :catch_1

    :cond_83
    const v9, 0x7f1201d7

    .line 374
    :try_start_dd
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_dd
    .catch Ljava/lang/Exception; {:try_start_dd .. :try_end_dd} :catch_6

    if-eqz v9, :cond_84

    .line 375
    :try_start_de
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$q;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$q;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_de
    .catch Ljava/lang/Exception; {:try_start_de .. :try_end_de} :catch_1

    :cond_84
    const v9, 0x7f1201c8

    .line 376
    :try_start_df
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_df
    .catch Ljava/lang/Exception; {:try_start_df .. :try_end_df} :catch_6

    if-eqz v9, :cond_85

    .line 377
    :try_start_e0
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$r;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$r;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_e0
    .catch Ljava/lang/Exception; {:try_start_e0 .. :try_end_e0} :catch_1

    :cond_85
    const v9, 0x7f12024f

    .line 378
    :try_start_e1
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_e1
    .catch Ljava/lang/Exception; {:try_start_e1 .. :try_end_e1} :catch_6

    if-eqz v9, :cond_86

    .line 379
    :try_start_e2
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$s;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$s;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_e2
    .catch Ljava/lang/Exception; {:try_start_e2 .. :try_end_e2} :catch_1

    :cond_86
    const v9, 0x7f12028f

    .line 380
    :try_start_e3
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_e3} :catch_6

    if-eqz v9, :cond_87

    .line 381
    :try_start_e4
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$t;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$t;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_e4 .. :try_end_e4} :catch_1

    .line 382
    :cond_87
    :try_start_e5
    new-instance v9, Lcom/e39/ak/e39ibus/app/f3/b;

    invoke-direct {v9}, Lcom/e39/ak/e39ibus/app/f3/b;-><init>()V
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_e5} :catch_6

    const-wide v12, 0x2d5e499438230125L    # 3.7170941319470106E-90

    .line 383
    :try_start_e6
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/e39/ak/e39ibus/app/f3/b;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    iput v9, v15, Lcom/e39/ak/e39ibus/app/PrefsFragment;->s0:I
    :try_end_e6
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_e6} :catch_3

    goto :goto_13

    :catch_3
    const/16 v9, 0x1e

    .line 384
    :try_start_e7
    iput v9, v15, Lcom/e39/ak/e39ibus/app/PrefsFragment;->s0:I

    :goto_13
    const v9, 0x7f120234

    .line 385
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_e7
    .catch Ljava/lang/Exception; {:try_start_e7 .. :try_end_e7} :catch_6

    if-eqz v9, :cond_88

    .line 386
    :try_start_e8
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$u;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_e8 .. :try_end_e8} :catch_1

    :cond_88
    const v9, 0x7f120181

    .line 387
    :try_start_e9
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9
    :try_end_e9
    .catch Ljava/lang/Exception; {:try_start_e9 .. :try_end_e9} :catch_6

    if-eqz v9, :cond_89

    .line 388
    :try_start_ea
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$w;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$w;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_ea .. :try_end_ea} :catch_1

    :cond_89
    const v9, 0x7f120235

    .line 389
    :try_start_eb
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_eb
    .catch Ljava/lang/Exception; {:try_start_eb .. :try_end_eb} :catch_6

    if-eqz v9, :cond_8a

    .line 390
    :try_start_ec
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$x;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$x;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_ec
    .catch Ljava/lang/Exception; {:try_start_ec .. :try_end_ec} :catch_1

    :cond_8a
    const v9, 0x7f120236

    .line 391
    :try_start_ed
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_ed
    .catch Ljava/lang/Exception; {:try_start_ed .. :try_end_ed} :catch_6

    if-eqz v9, :cond_8b

    .line 392
    :try_start_ee
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$y;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$y;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_ee .. :try_end_ee} :catch_1

    :cond_8b
    const v9, 0x7f1201be

    .line 393
    :try_start_ef
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/MultiSelectListPreference;
    :try_end_ef
    .catch Ljava/lang/Exception; {:try_start_ef .. :try_end_ef} :catch_6

    if-eqz v9, :cond_8c

    const/4 v10, 0x2

    :try_start_f0
    new-array v12, v10, [Ljava/lang/String;

    const-wide v13, 0x2d5e498a38230125L    # 3.717075405241592E-90

    .line 394
    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/4 v13, 0x0

    aput-object v10, v12, v13

    const-wide v13, 0x2d5e498038230125L    # 3.717056678536173E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/4 v13, 0x1

    aput-object v10, v12, v13

    const/4 v10, 0x2

    new-array v13, v10, [Ljava/lang/String;

    const v10, 0x7f120421

    .line 395
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v14, 0x0

    aput-object v10, v13, v14

    const v10, 0x7f1203e9

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v14, 0x1

    aput-object v10, v13, v14

    .line 396
    invoke-virtual {v9, v12}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 397
    invoke-virtual {v9, v13}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V

    .line 398
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$z;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$z;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/MultiSelectListPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 399
    invoke-virtual {v9}, Landroidx/preference/MultiSelectListPreference;->W0()Ljava/util/Set;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_f0
    .catch Ljava/lang/Exception; {:try_start_f0 .. :try_end_f0} :catch_1

    :cond_8c
    const v9, 0x7f1201f0

    .line 400
    :try_start_f1
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_f1
    .catch Ljava/lang/Exception; {:try_start_f1 .. :try_end_f1} :catch_6

    if-eqz v9, :cond_8d

    .line 401
    :try_start_f2
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$a0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$a0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_f2 .. :try_end_f2} :catch_1

    :cond_8d
    const v9, 0x7f12022b

    .line 402
    :try_start_f3
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_f3
    .catch Ljava/lang/Exception; {:try_start_f3 .. :try_end_f3} :catch_6

    if-eqz v9, :cond_8e

    .line 403
    :try_start_f4
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$b0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$b0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_f4
    .catch Ljava/lang/Exception; {:try_start_f4 .. :try_end_f4} :catch_1

    :cond_8e
    const v9, 0x7f120253

    .line 404
    :try_start_f5
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_f5
    .catch Ljava/lang/Exception; {:try_start_f5 .. :try_end_f5} :catch_6

    if-eqz v9, :cond_8f

    .line 405
    :try_start_f6
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$c0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$c0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_f6
    .catch Ljava/lang/Exception; {:try_start_f6 .. :try_end_f6} :catch_1

    :cond_8f
    const v9, 0x7f120291

    .line 406
    :try_start_f7
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_f7
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_f7} :catch_6

    if-eqz v9, :cond_90

    .line 407
    :try_start_f8
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$d0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$d0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_f8
    .catch Ljava/lang/Exception; {:try_start_f8 .. :try_end_f8} :catch_1

    :cond_90
    const v9, 0x7f120293

    .line 408
    :try_start_f9
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/ListPreference;
    :try_end_f9
    .catch Ljava/lang/Exception; {:try_start_f9 .. :try_end_f9} :catch_6

    if-eqz v9, :cond_91

    .line 409
    :try_start_fa
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v10

    const v12, 0x7f03000f

    invoke-virtual {v10, v12}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x3

    new-array v13, v12, [Ljava/lang/String;

    const v12, 0x7f120424

    .line 410
    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    aput-object v12, v13, v14

    const v12, 0x7f120042

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/16 v18, 0x1

    aput-object v12, v13, v18

    aget-object v10, v10, v14

    const/4 v12, 0x2

    aput-object v10, v13, v12

    const/4 v10, 0x3

    new-array v12, v10, [Ljava/lang/String;

    const-wide v32, 0x2d5e487838230125L    # 3.7165622935131175E-90

    .line 411
    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v12, v14

    const-wide v32, 0x2d5e487438230125L    # 3.71655480283095E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/4 v14, 0x1

    aput-object v10, v12, v14

    const-wide v32, 0x2d5e486d38230125L    # 3.716541694137157E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/4 v14, 0x2

    aput-object v10, v12, v14

    .line 412
    invoke-virtual {v9, v13}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 413
    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    const v10, 0x7f12042d

    .line 414
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    .line 415
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v13, 0x2d5e486438230125L    # 3.71652484010228E-90

    invoke-static {v13, v14}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 416
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$e0;

    invoke-direct {v12, v15, v9, v10}, Lcom/e39/ak/e39ibus/app/PrefsFragment$e0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;Ljava/lang/String;)V

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_fa
    .catch Ljava/lang/Exception; {:try_start_fa .. :try_end_fa} :catch_1

    :cond_91
    const v9, 0x7f1202a3

    .line 417
    :try_start_fb
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/CheckBoxPreference;
    :try_end_fb
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_fb} :catch_6

    if-eqz v9, :cond_92

    .line 418
    :try_start_fc
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$f0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$f0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_fc
    .catch Ljava/lang/Exception; {:try_start_fc .. :try_end_fc} :catch_1

    :cond_92
    const v9, 0x7f120196

    .line 419
    :try_start_fd
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_fd
    .catch Ljava/lang/Exception; {:try_start_fd .. :try_end_fd} :catch_6

    if-eqz v9, :cond_93

    .line 420
    :try_start_fe
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$h0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$h0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 421
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$i0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$i0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 422
    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_fe
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_fe} :catch_1

    :cond_93
    const v9, 0x7f120195

    .line 423
    :try_start_ff
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_ff
    .catch Ljava/lang/Exception; {:try_start_ff .. :try_end_ff} :catch_6

    if-eqz v9, :cond_94

    .line 424
    :try_start_100
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$j0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 425
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$k0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$k0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 426
    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_100
    .catch Ljava/lang/Exception; {:try_start_100 .. :try_end_100} :catch_1

    :cond_94
    const v9, 0x7f1201db

    .line 427
    :try_start_101
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_101
    .catch Ljava/lang/Exception; {:try_start_101 .. :try_end_101} :catch_6

    if-eqz v9, :cond_95

    .line 428
    :try_start_102
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$l0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$l0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 429
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$m0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$m0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 430
    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_102
    .catch Ljava/lang/Exception; {:try_start_102 .. :try_end_102} :catch_1

    :cond_95
    const v9, 0x7f120170

    .line 431
    :try_start_103
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_103
    .catch Ljava/lang/Exception; {:try_start_103 .. :try_end_103} :catch_6

    if-eqz v9, :cond_96

    .line 432
    :try_start_104
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$n0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$n0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 433
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$o0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 434
    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_104
    .catch Ljava/lang/Exception; {:try_start_104 .. :try_end_104} :catch_1

    :cond_96
    const v9, 0x7f120237

    .line 435
    :try_start_105
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_105
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_105} :catch_6

    if-eqz v9, :cond_97

    .line 436
    :try_start_106
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$p0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$p0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 437
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$q0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$q0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 438
    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_106
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_106} :catch_1

    :cond_97
    const v9, 0x7f1201d3

    .line 439
    :try_start_107
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_107
    .catch Ljava/lang/Exception; {:try_start_107 .. :try_end_107} :catch_6

    if-eqz v9, :cond_98

    .line 440
    :try_start_108
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$s0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$s0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 441
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$t0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$t0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 442
    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_108
    .catch Ljava/lang/Exception; {:try_start_108 .. :try_end_108} :catch_1

    :cond_98
    const v9, 0x7f120201

    .line 443
    :try_start_109
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_109 .. :try_end_109} :catch_6

    if-eqz v9, :cond_9a

    .line 444
    :try_start_10a
    sget-object v10, Lcom/e39/ak/e39ibus/app/b;->a:Lcom/e39/ak/e39ibus/app/b;

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 445
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$u0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$u0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 446
    sget-object v10, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v12, 0x7f12022c

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    invoke-interface {v10, v12, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_99

    .line 447
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e486638230125L    # 3.7165285854433638E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v12, 0x7f120377

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_14

    .line 448
    :cond_99
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e486038230125L    # 3.7165173494201125E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v12, 0x7f120376

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V
    :try_end_10a
    .catch Ljava/lang/Exception; {:try_start_10a .. :try_end_10a} :catch_1

    :cond_9a
    :goto_14
    const v10, 0x7f12022c

    .line 449
    :try_start_10b
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v10

    check-cast v10, Landroidx/preference/CheckBoxPreference;
    :try_end_10b
    .catch Ljava/lang/Exception; {:try_start_10b .. :try_end_10b} :catch_6

    if-eqz v10, :cond_9b

    .line 450
    :try_start_10c
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$v0;

    invoke-direct {v12, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$v0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v10, v12}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_10c
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_10c} :catch_1

    :cond_9b
    const v9, 0x7f1201b9

    .line 451
    :try_start_10d
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/EditTextPreference;
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_10d .. :try_end_10d} :catch_6

    if-eqz v9, :cond_9c

    .line 452
    :try_start_10e
    sget-object v10, Lcom/e39/ak/e39ibus/app/i;->a:Lcom/e39/ak/e39ibus/app/i;

    invoke-virtual {v9, v10}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 453
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const v12, 0x7f1200a6

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e486238230125L    # 3.7165210947611962E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e485f38230125L    # 3.7165154767495706E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 454
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$w0;

    invoke-direct {v10, v15, v9}, Lcom/e39/ak/e39ibus/app/PrefsFragment$w0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v9, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_10e
    .catch Ljava/lang/Exception; {:try_start_10e .. :try_end_10e} :catch_1

    :cond_9c
    const v9, 0x7f1202a4

    .line 455
    :try_start_10f
    invoke-virtual {v15, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v9

    check-cast v9, Landroidx/preference/MultiSelectListPreference;
    :try_end_10f
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_10f} :catch_6

    const/16 v10, 0xa

    if-eqz v9, :cond_9d

    const/16 v12, 0xc

    :try_start_110
    new-array v12, v12, [Ljava/lang/String;

    const v13, 0x7f120389

    .line 456
    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    aput-object v13, v12, v14

    const v13, 0x7f12034b

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x1

    aput-object v13, v12, v14

    const v13, 0x7f120097

    .line 457
    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x2

    aput-object v13, v12, v14

    const v13, 0x7f12009a

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x3

    aput-object v13, v12, v14

    const/high16 v13, 0x7f120000

    .line 458
    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x4

    aput-object v13, v12, v14

    const v13, 0x7f1200a7

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x5

    aput-object v13, v12, v14

    const v13, 0x7f12033f

    .line 459
    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x6

    aput-object v13, v12, v14

    const v13, 0x7f1203da

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x7

    aput-object v13, v12, v14

    const v13, 0x7f12037f

    .line 460
    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x8

    aput-object v13, v12, v14

    const v13, 0x7f1204b4

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x9

    aput-object v13, v12, v14

    const v13, 0x7f120454

    .line 461
    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v10

    const/16 v13, 0xb

    const v14, 0x7f1202f0

    invoke-virtual {v15, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 462
    invoke-virtual {v9, v12}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 463
    invoke-virtual {v9, v12}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V
    :try_end_110
    .catch Ljava/lang/Exception; {:try_start_110 .. :try_end_110} :catch_1

    .line 464
    :cond_9d
    :try_start_111
    invoke-virtual/range {p0 .. p0}, Landroidx/preference/g;->X1()Landroidx/preference/PreferenceScreen;

    move-result-object v9

    const v12, 0x7f1202aa

    .line 465
    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v12

    check-cast v12, Landroidx/preference/PreferenceScreen;
    :try_end_111
    .catch Ljava/lang/Exception; {:try_start_111 .. :try_end_111} :catch_6

    if-eqz v9, :cond_9e

    if-eqz v12, :cond_9e

    .line 466
    :try_start_112
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->m0()Z

    move-result v13

    if-nez v13, :cond_9e

    .line 467
    invoke-virtual {v9, v12}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z
    :try_end_112
    .catch Ljava/lang/Exception; {:try_start_112 .. :try_end_112} :catch_1

    :cond_9e
    const v12, 0x7f120176

    .line 468
    :try_start_113
    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v12
    :try_end_113
    .catch Ljava/lang/Exception; {:try_start_113 .. :try_end_113} :catch_6

    if-eqz v12, :cond_9f

    .line 469
    :try_start_114
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const v14, 0x7f120021

    invoke-virtual {v15, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v32, 0x2d5e485b38230125L    # 3.716507986067403E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v14, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v10, 0x7f120176

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const-wide v32, 0x2d5e485538230125L    # 3.716496750044152E-90

    move-object/from16 v26, v11

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v14, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 470
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$x0;

    invoke-direct {v10, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$x0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v12, v10}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_114
    .catch Ljava/lang/Exception; {:try_start_114 .. :try_end_114} :catch_1

    goto :goto_15

    :cond_9f
    move-object/from16 v26, v11

    :goto_15
    const v10, 0x7f120177

    .line 471
    :try_start_115
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v10
    :try_end_115
    .catch Ljava/lang/Exception; {:try_start_115 .. :try_end_115} :catch_6

    if-eqz v10, :cond_a0

    .line 472
    :try_start_116
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const v12, 0x7f120020

    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v12, 0x2d5e485438230125L    # 3.71649487737361E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v13, 0x7f120177

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    const-wide v32, 0x2d5e485638230125L    # 3.7164986227146937E-90

    invoke-static/range {v32 .. v33}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v12, v13, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 473
    new-instance v11, Lcom/e39/ak/e39ibus/app/PrefsFragment$y0;

    invoke-direct {v11, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$y0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v10, v11}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_116
    .catch Ljava/lang/Exception; {:try_start_116 .. :try_end_116} :catch_1

    :cond_a0
    const v10, 0x7f1201cb

    .line 474
    :try_start_117
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v10
    :try_end_117
    .catch Ljava/lang/Exception; {:try_start_117 .. :try_end_117} :catch_6

    if-eqz v10, :cond_a1

    .line 475
    :try_start_118
    new-instance v11, Lcom/e39/ak/e39ibus/app/PrefsFragment$z0;

    invoke-direct {v11, v15, v10}, Lcom/e39/ak/e39ibus/app/PrefsFragment$z0;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v10, v11}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_118
    .catch Ljava/lang/Exception; {:try_start_118 .. :try_end_118} :catch_1

    :cond_a1
    const v10, 0x7f1201cc

    .line 476
    :try_start_119
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v10
    :try_end_119
    .catch Ljava/lang/Exception; {:try_start_119 .. :try_end_119} :catch_6

    if-eqz v10, :cond_a2

    .line 477
    :try_start_11a
    new-instance v11, Lcom/e39/ak/e39ibus/app/PrefsFragment$a1;

    invoke-direct {v11, v15, v10}, Lcom/e39/ak/e39ibus/app/PrefsFragment$a1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/Preference;)V

    invoke-virtual {v10, v11}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_11a
    .catch Ljava/lang/Exception; {:try_start_11a .. :try_end_11a} :catch_1

    :cond_a2
    const v10, 0x7f120207

    .line 478
    :try_start_11b
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v10

    check-cast v10, Landroidx/preference/ListPreference;
    :try_end_11b
    .catch Ljava/lang/Exception; {:try_start_11b .. :try_end_11b} :catch_6

    if-eqz v10, :cond_a4

    const/16 v11, 0x100

    :try_start_11c
    new-array v12, v11, [I

    new-array v13, v11, [Ljava/lang/String;

    new-array v11, v11, [Ljava/lang/String;

    move-object/from16 v32, v3

    const/4 v14, 0x0

    :goto_16
    const/16 v3, 0x100

    if-ge v14, v3, :cond_a3

    .line 479
    aput v14, v12, v14

    .line 480
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget v33, v12, v14

    move-object/from16 v34, v5

    invoke-static/range {v33 .. v33}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v35, 0x2d5e485138230125L    # 3.7164892593619843E-90

    invoke-static/range {v35 .. v36}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->s0:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v13, v14

    .line 481
    aget v3, v12, v14

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v11, v14

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, v34

    goto :goto_16

    :cond_a3
    move-object/from16 v34, v5

    .line 482
    invoke-virtual {v10, v13}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 483
    invoke-virtual {v10, v11}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 484
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$b1;

    invoke-direct {v3, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$b1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v10, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_11c
    .catch Ljava/lang/Exception; {:try_start_11c .. :try_end_11c} :catch_1

    goto :goto_17

    :cond_a4
    move-object/from16 v32, v3

    move-object/from16 v34, v5

    :goto_17
    const v3, 0x7f120206

    .line 485
    :try_start_11d
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/CheckBoxPreference;
    :try_end_11d
    .catch Ljava/lang/Exception; {:try_start_11d .. :try_end_11d} :catch_6

    if-eqz v3, :cond_a5

    .line 486
    :try_start_11e
    new-instance v5, Lcom/e39/ak/e39ibus/app/PrefsFragment$d1;

    invoke-direct {v5, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$d1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_11e
    .catch Ljava/lang/Exception; {:try_start_11e .. :try_end_11e} :catch_1

    :cond_a5
    const v3, 0x7f120221

    .line 487
    :try_start_11f
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/CheckBoxPreference;

    const v5, 0x7f120229

    .line 488
    invoke-virtual {v15, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    check-cast v5, Landroidx/preference/CheckBoxPreference;
    :try_end_11f
    .catch Ljava/lang/Exception; {:try_start_11f .. :try_end_11f} :catch_6

    if-eqz v3, :cond_a6

    if-eqz v5, :cond_a6

    .line 489
    :try_start_120
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$e1;

    invoke-direct {v10, v15, v3}, Lcom/e39/ak/e39ibus/app/PrefsFragment$e1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/CheckBoxPreference;)V

    invoke-virtual {v5, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 490
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$f1;

    invoke-direct {v10, v15, v5}, Lcom/e39/ak/e39ibus/app/PrefsFragment$f1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/CheckBoxPreference;)V

    invoke-virtual {v3, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_120 .. :try_end_120} :catch_1

    :cond_a6
    const v3, 0x7f120204

    .line 491
    :try_start_121
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/EditTextPreference;
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_121 .. :try_end_121} :catch_6

    if-eqz v3, :cond_a8

    .line 492
    :try_start_122
    sget-object v5, Lcom/e39/ak/e39ibus/app/e;->a:Lcom/e39/ak/e39ibus/app/e;

    invoke-virtual {v3, v5}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 493
    new-instance v5, Lcom/e39/ak/e39ibus/app/PrefsFragment$g1;

    invoke-direct {v5, v15, v3}, Lcom/e39/ak/e39ibus/app/PrefsFragment$g1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    const v5, 0x7f120290

    .line 494
    invoke-virtual {v15, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    check-cast v5, Landroidx/preference/CheckBoxPreference;

    if-eqz v5, :cond_a8

    .line 495
    invoke-virtual {v5}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v10

    if-eqz v10, :cond_a7

    .line 496
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v11, 0x2d5e485338230125L    # 3.716493004703068E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v11, 0x7f120427

    invoke-virtual {v15, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_18

    .line 497
    :cond_a7
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v11, 0x2d5e484d38230125L    # 3.716481768679817E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v11, 0x7f120428

    invoke-virtual {v15, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 498
    :goto_18
    new-instance v10, Lcom/e39/ak/e39ibus/app/PrefsFragment$h1;

    invoke-direct {v10, v15, v3}, Lcom/e39/ak/e39ibus/app/PrefsFragment$h1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v5, v10}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_122
    .catch Ljava/lang/Exception; {:try_start_122 .. :try_end_122} :catch_1

    :cond_a8
    const v3, 0x7f1201cd

    .line 499
    :try_start_123
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3
    :try_end_123
    .catch Ljava/lang/Exception; {:try_start_123 .. :try_end_123} :catch_6

    if-eqz v3, :cond_a9

    .line 500
    :try_start_124
    new-instance v5, Lcom/e39/ak/e39ibus/app/PrefsFragment$i1;

    invoke-direct {v5, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$i1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_124
    .catch Ljava/lang/Exception; {:try_start_124 .. :try_end_124} :catch_1

    :cond_a9
    const v3, 0x7f120231

    .line 501
    :try_start_125
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/ListPreference;
    :try_end_125
    .catch Ljava/lang/Exception; {:try_start_125 .. :try_end_125} :catch_6

    if-eqz v3, :cond_aa

    .line 502
    :try_start_126
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    const v10, 0x7f03001d

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 503
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f03000f

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x3

    new-array v12, v11, [Ljava/lang/String;

    const/4 v13, 0x0

    .line 504
    aget-object v10, v10, v13

    aput-object v10, v12, v13

    const/4 v10, 0x1

    aget-object v13, v5, v10

    aput-object v13, v12, v10

    aget-object v5, v5, v11

    const/4 v10, 0x2

    aput-object v5, v12, v10

    new-array v5, v11, [Ljava/lang/String;

    const-wide v10, 0x2d5e484f38230125L    # 3.7164855140209006E-90

    .line 505
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    aput-object v10, v5, v11

    const-wide v10, 0x2d5e484938230125L    # 3.7164742779976493E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    aput-object v10, v5, v11

    const-wide v10, 0x2d5e484b38230125L    # 3.716478023338733E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v5, v11

    .line 506
    invoke-virtual {v3, v12}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 507
    invoke-virtual {v3, v5}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V
    :try_end_126
    .catch Ljava/lang/Exception; {:try_start_126 .. :try_end_126} :catch_1

    :cond_aa
    const v3, 0x7f120213

    .line 508
    :try_start_127
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/CheckBoxPreference;
    :try_end_127
    .catch Ljava/lang/Exception; {:try_start_127 .. :try_end_127} :catch_6

    if-eqz v3, :cond_ab

    .line 509
    :try_start_128
    new-instance v5, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;

    invoke-direct {v5, v15, v3}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/CheckBoxPreference;)V

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_128 .. :try_end_128} :catch_1

    :cond_ab
    const v3, 0x7f1201fb

    .line 510
    :try_start_129
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/ListPreference;

    const v5, 0x7f1201d0

    .line 511
    invoke-virtual {v15, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    check-cast v5, Landroidx/preference/ListPreference;
    :try_end_129
    .catch Ljava/lang/Exception; {:try_start_129 .. :try_end_129} :catch_6

    if-eqz v3, :cond_ad

    if-eqz v5, :cond_ad

    const/16 v10, 0xa

    :try_start_12a
    new-array v11, v10, [Ljava/lang/String;

    const v10, 0x7f1203e0

    .line 512
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    aput-object v10, v11, v12

    const v10, 0x7f1202db

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x1

    aput-object v10, v11, v12

    const v10, 0x7f12057d

    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x2

    aput-object v10, v11, v12

    const v10, 0x7f1200ed

    .line 513
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x3

    aput-object v10, v11, v12

    const v10, 0x7f1202dc

    .line 514
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x4

    aput-object v12, v11, v13

    .line 515
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x5

    aput-object v12, v11, v13

    .line 516
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x6

    aput-object v12, v11, v13

    .line 517
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x7

    aput-object v12, v11, v13

    .line 518
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x8

    aput-object v12, v11, v13

    .line 519
    invoke-virtual {v15, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    const/16 v12, 0x9

    aput-object v10, v11, v12

    const/16 v10, 0xa

    new-array v10, v10, [Ljava/lang/String;

    const-wide v12, 0x2d5e484538230125L    # 3.716466787315482E-90

    .line 520
    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e484338230125L    # 3.716463041974398E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e483e38230125L    # 3.7164536786216887E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x2

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e483638230125L    # 3.7164386972573537E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x3

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e483238230125L    # 3.716431206575186E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x4

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e482b38230125L    # 3.716418097881393E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x5

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e482338230125L    # 3.716403116517058E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x6

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e481b38230125L    # 3.716388135152723E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x7

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e481338230125L    # 3.716373153788388E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x8

    aput-object v12, v10, v13

    const-wide v12, 0x2d5e480b38230125L    # 3.716358172424053E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x9

    aput-object v12, v10, v13

    const/4 v12, 0x1

    :goto_19
    const/4 v13, 0x6

    if-ge v12, v13, :cond_ac

    add-int/lit8 v14, v12, 0x4

    .line 521
    aget-object v13, v11, v14

    const-wide v16, 0x2d5e480338230125L    # 3.716343191059718E-90

    move-object/from16 p1, v2

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v12, v12, 0x1

    move-object/from16 p2, v8

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v2, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v11, v14

    move-object/from16 v2, p1

    move-object/from16 v8, p2

    goto :goto_19

    :cond_ac
    move-object/from16 p1, v2

    move-object/from16 p2, v8

    .line 522
    invoke-virtual {v3, v11}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 523
    invoke-virtual {v3, v10}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 524
    invoke-virtual {v5, v11}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 525
    invoke-virtual {v5, v10}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V
    :try_end_12a
    .catch Ljava/lang/Exception; {:try_start_12a .. :try_end_12a} :catch_1

    goto :goto_1a

    :cond_ad
    move-object/from16 p1, v2

    move-object/from16 p2, v8

    .line 526
    :goto_1a
    :try_start_12b
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z
    :try_end_12b
    .catch Ljava/lang/Exception; {:try_start_12b .. :try_end_12b} :catch_6

    const v3, 0x7f12029d

    if-eqz v2, :cond_b1

    const v2, 0x7f12018e

    .line 527
    :try_start_12c
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    const v5, 0x7f1201ab

    .line 528
    invoke-virtual {v15, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    check-cast v5, Landroidx/preference/PreferenceCategory;

    if-eqz v9, :cond_ae

    if-eqz v5, :cond_ae

    .line 529
    invoke-virtual {v5, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 530
    invoke-virtual {v5, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 531
    invoke-virtual {v5, v6}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 532
    invoke-virtual {v5, v7}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    move-object/from16 v8, p2

    .line 533
    invoke-virtual {v5, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    move-object/from16 v1, p1

    .line 534
    invoke-virtual {v5, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    move-object/from16 v1, v34

    .line 535
    invoke-virtual {v5, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    move-object/from16 v1, v32

    .line 536
    invoke-virtual {v5, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 537
    new-instance v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$k1;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$k1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v2, v1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    goto :goto_1b

    :cond_ae
    if-eqz v2, :cond_af

    .line 538
    invoke-virtual {v9, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 539
    :cond_af
    :goto_1b
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_b2

    .line 540
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-eqz v2, :cond_b0

    const v2, 0x7f120315

    .line 541
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 542
    :cond_b0
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$l1;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$l1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    goto :goto_1c

    :cond_b1
    if-eqz v9, :cond_b2

    .line 543
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_b2

    .line 544
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z
    :try_end_12c
    .catch Ljava/lang/Exception; {:try_start_12c .. :try_end_12c} :catch_1

    :cond_b2
    :goto_1c
    const v1, 0x7f1201fe

    .line 545
    :try_start_12d
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_12d .. :try_end_12d} :catch_6

    if-eqz v1, :cond_b3

    .line 546
    :try_start_12e
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$m1;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/PrefsFragment$m1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_12e
    .catch Ljava/lang/Exception; {:try_start_12e .. :try_end_12e} :catch_1

    :cond_b3
    const v1, 0x7f120197

    .line 547
    :try_start_12f
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f12019b

    .line 548
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f120198

    .line 549
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object/from16 v28, v1

    check-cast v28, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f120199

    .line 550
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object/from16 v29, v1

    check-cast v29, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f12019a

    .line 551
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f120210

    .line 552
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Landroidx/preference/SwitchPreference;

    const v1, 0x7f120171

    .line 553
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroidx/preference/SwitchPreference;

    const v1, 0x7f1204c9

    .line 554
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object/from16 v30, v1

    check-cast v30, Landroidx/preference/PreferenceScreen;
    :try_end_12f
    .catch Ljava/lang/Exception; {:try_start_12f .. :try_end_12f} :catch_6

    if-eqz v17, :cond_b7

    if-eqz v20, :cond_b7

    if-eqz v28, :cond_b7

    if-eqz v29, :cond_b7

    if-eqz v14, :cond_b7

    if-eqz v12, :cond_b7

    if-eqz v13, :cond_b7

    if-eqz v30, :cond_b7

    .line 555
    :try_start_130
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z
    :try_end_130
    .catch Ljava/lang/Exception; {:try_start_130 .. :try_end_130} :catch_4

    if-nez v1, :cond_b4

    const/4 v11, 0x0

    .line 556
    :try_start_131
    invoke-virtual {v13, v11}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    const/4 v10, 0x1

    .line 557
    invoke-virtual {v12, v10}, Landroidx/preference/TwoStatePreference;->N0(Z)V
    :try_end_131
    .catch Ljava/lang/Exception; {:try_start_131 .. :try_end_131} :catch_1

    goto :goto_1d

    :cond_b4
    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 558
    :goto_1d
    :try_start_132
    new-instance v9, Lcom/e39/ak/e39ibus/app/PrefsFragment$o1;

    move-object v1, v9

    move-object/from16 v2, p0

    move-object v3, v13

    move-object/from16 v4, v26

    move-object/from16 v5, v22

    move-object/from16 v6, v21

    move-object/from16 v7, v27

    move-object/from16 v8, v30

    move-object/from16 v37, v9

    move-object/from16 v9, v17

    const/16 v16, 0x1

    move-object/from16 v10, v20

    move-object/from16 v18, v26

    const/16 v19, 0x0

    move-object/from16 v11, v28

    move-object/from16 p1, v12

    move-object/from16 v26, v27

    move-object/from16 v12, v29

    move-object/from16 v38, v13

    move-object/from16 v13, v25

    move-object/from16 v39, v14

    move-object/from16 v19, v22

    move-object/from16 v22, v24

    move-object/from16 v14, v22

    move-object/from16 v15, v23

    move-object/from16 v16, p1

    invoke-direct/range {v1 .. v16}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/SwitchPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/ListPreference;Landroidx/preference/ListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/PreferenceScreen;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/ListPreference;Landroidx/preference/SwitchPreference;)V

    move-object/from16 v3, p1

    move-object/from16 v1, v37

    invoke-virtual {v3, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 559
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v1, :cond_b6

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-nez v1, :cond_b5

    goto :goto_1e

    :cond_b5
    const/4 v15, 0x0

    move-object/from16 v13, p0

    move-object/from16 v14, v38

    goto :goto_1f

    :cond_b6
    :goto_1e
    const/4 v15, 0x0

    .line 560
    invoke-virtual {v3, v15}, Landroidx/preference/Preference;->q0(Z)V

    move-object/from16 v14, v38

    .line 561
    invoke-virtual {v14, v15}, Landroidx/preference/Preference;->q0(Z)V

    const v1, 0x7f12032e

    move-object/from16 v13, p0

    .line 562
    invoke-virtual {v13, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 563
    :goto_1f
    new-instance v12, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;

    move-object v1, v12

    move-object/from16 v2, p0

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v21

    move-object/from16 v7, v26

    move-object/from16 v8, v30

    move-object/from16 v9, v17

    move-object/from16 v10, v20

    move-object/from16 v11, v28

    move-object/from16 v40, v12

    move-object/from16 v12, v29

    move-object/from16 v13, v25

    move-object/from16 v38, v14

    move-object/from16 v14, v22

    move-object/from16 v15, v23

    move-object/from16 v16, v38

    invoke-direct/range {v1 .. v16}, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/SwitchPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/ListPreference;Landroidx/preference/ListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/PreferenceScreen;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/ListPreference;Landroidx/preference/SwitchPreference;)V

    move-object/from16 v1, v38

    move-object/from16 v2, v40

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_132
    .catch Ljava/lang/Exception; {:try_start_132 .. :try_end_132} :catch_4

    goto :goto_20

    :catch_4
    move-exception v0

    move-object/from16 v2, p0

    goto/16 :goto_22

    :cond_b7
    move-object/from16 v39, v14

    :goto_20
    const v1, 0x7f1201d1

    move-object/from16 v2, p0

    .line 564
    :try_start_133
    invoke-virtual {v2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/CheckBoxPreference;

    if-eqz v1, :cond_b9

    .line 565
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$q1;

    invoke-direct {v3, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$q1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 566
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const v4, 0x7f120182

    .line 567
    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e48fd38230125L    # 3.716811358695187E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e48f938230125L    # 3.7168038680130197E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b8

    const/4 v3, 0x0

    .line 568
    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->B0(Z)V

    .line 569
    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->q0(Z)V

    move-object/from16 v3, v39

    .line 570
    invoke-virtual {v3, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_21

    :cond_b8
    const/4 v3, 0x1

    .line 571
    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->B0(Z)V

    .line 572
    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->q0(Z)V

    :cond_b9
    :goto_21
    const v1, 0x7f1201f4

    .line 573
    invoke-virtual {v2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/EditTextPreference;

    if-eqz v1, :cond_ba

    .line 574
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$r1;

    invoke-direct {v3, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$r1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v3}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 575
    invoke-virtual {v1}, Landroidx/preference/Preference;->C()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/preference/DialogPreference;->S0(Ljava/lang/CharSequence;)V

    .line 576
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f120163

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e48f538230125L    # 3.716796377330852E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 577
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$s1;

    invoke-direct {v3, v2, v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment$s1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_ba
    const v1, 0x7f120184

    .line 578
    invoke-virtual {v2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_bb

    .line 579
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$t1;

    invoke-direct {v3, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$t1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    :cond_bb
    const v1, 0x7f120185

    .line 580
    invoke-virtual {v2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_bc

    .line 581
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$u1;

    invoke-direct {v3, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$u1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    :cond_bc
    const v1, 0x7f120183

    .line 582
    invoke-virtual {v2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_bd

    .line 583
    new-instance v3, Lcom/e39/ak/e39ibus/app/PrefsFragment$v1;

    invoke-direct {v3, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$v1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V
    :try_end_133
    .catch Ljava/lang/Exception; {:try_start_133 .. :try_end_133} :catch_5

    goto :goto_24

    :catch_5
    move-exception v0

    goto :goto_22

    :catch_6
    move-exception v0

    move-object v2, v15

    :goto_22
    move-object v1, v0

    .line 584
    :goto_23
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_bd
    :goto_24
    return-void
.end method

.method public f(Landroidx/preference/PreferenceScreen;)V
    .locals 6

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/PrefsFragment;-><init>()V

    .line 2
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-wide v2, 0x2d5e4aee38230125L    # 3.7177420759545E-90

    .line 3
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e4adb38230125L    # 3.7177064952142043E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide v2, 0x2d5e4acd38230125L    # 3.717680277826618E-90

    .line 4
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->D1(Landroid/os/Bundle;)V

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->D()Landroidx/fragment/app/n;

    move-result-object p1

    .line 7
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    const v1, 0x1020002

    .line 8
    invoke-virtual {p1, v1, v0}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    const/4 v0, 0x0

    .line 9
    invoke-virtual {p1, v0}, Landroidx/fragment/app/x;->g(Ljava/lang/String;)Landroidx/fragment/app/x;

    move-result-object p1

    .line 10
    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    return-void
.end method

.method public g(Landroidx/preference/Preference;)Z
    .locals 11

    .line 1
    instance-of v0, p1, Landroidx/preference/PreferenceScreen;

    if-eqz v0, :cond_2

    .line 2
    move-object v0, p1

    check-cast v0, Landroidx/preference/PreferenceScreen;

    .line 3
    invoke-virtual {v0}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 4
    invoke-virtual {v0}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1204c9

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, 0x7f120197

    .line 5
    :try_start_0
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/PreferenceCategory;

    const v2, 0x7f12019b

    .line 6
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/PreferenceCategory;

    const v3, 0x7f120198

    .line 7
    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/PreferenceCategory;

    const v4, 0x7f120199

    .line 8
    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    check-cast v4, Landroidx/preference/PreferenceCategory;

    const v5, 0x7f120171

    .line 9
    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    check-cast v5, Landroidx/preference/SwitchPreference;

    const v6, 0x7f120210

    .line 10
    invoke-virtual {p0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    check-cast v7, Landroidx/preference/SwitchPreference;

    .line 11
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v8, :cond_1

    .line 12
    sget-object v8, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 13
    invoke-virtual {v5, v10}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 14
    invoke-virtual {v7, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 15
    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 16
    invoke-virtual {v0, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 17
    invoke-virtual {v0, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 18
    invoke-virtual {v0, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_0

    .line 19
    :cond_0
    invoke-virtual {v5, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 20
    invoke-virtual {v7, v10}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 21
    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 22
    invoke-virtual {v0, v2}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 23
    invoke-virtual {v0, v3}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 24
    invoke-virtual {v0, v4}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    goto :goto_0

    .line 25
    :cond_1
    invoke-virtual {v7, v10}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 26
    invoke-virtual {v5, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 27
    invoke-virtual {v0, v5}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 28
    invoke-virtual {v0, v7}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 30
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroidx/preference/g;->g(Landroidx/preference/Preference;)Z

    move-result p1

    return p1
.end method

.method public n2(Ljava/lang/String;)V
    .locals 4

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 2
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->D:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->g2:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->f2:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e48ed38230125L    # 3.716781395966517E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6
    new-instance p1, Lcom/e39/ak/e39ibus/app/t2/a;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {p1, v1}, Lcom/e39/ak/e39ibus/app/t2/a;-><init>(Landroid/content/Context;)V

    .line 7
    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/t2/a;->c(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120113

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_0

    .line 9
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120111

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public p0(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->p0(Landroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0}, Landroidx/preference/g;->W1()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    .line 3
    new-instance v0, Landroidx/recyclerview/widget/g;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroidx/recyclerview/widget/g;-><init>(Landroid/content/Context;I)V

    .line 4
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->h(Landroidx/recyclerview/widget/RecyclerView$n;)V

    return-void
.end method

.method public q0(IILandroid/content/Intent;)V
    .locals 2

    .line 1
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->q0(IILandroid/content/Intent;)V

    const/4 p2, 0x7

    if-ne p1, p2, :cond_1

    if-eqz p3, :cond_1

    .line 2
    invoke-virtual {p3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e4fe238230125L    # 3.7201166222016E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, -0x1

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e4fce38230125L    # 3.7200791687907623E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 7
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method public q2()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->x2()[Ljava/lang/String;

    move-result-object v0

    .line 2
    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    const v3, 0x1090011

    invoke-direct {v1, v2, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 3
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 4
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v0, v3

    .line 5
    invoke-virtual {v1, v4}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 7
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$a2;

    invoke-direct {v2, p0, v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment$a2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 8
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public r2()V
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

    const-wide v2, 0x2d5e48d538230125L    # 3.716736451873512E-90

    .line 4
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-wide v2, 0x2d5e48d238230125L    # 3.7167308338618865E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 6
    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$z1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method s2()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f120353

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12000f

    .line 3
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12058f

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$h2;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$h2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f12058e

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$i2;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$i2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public t2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .locals 7

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0c00d8

    const/4 v2, 0x0

    .line 4
    invoke-virtual {p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 5
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0903d6

    .line 6
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    const v2, 0x7f0903dd

    .line 7
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 8
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v3, p2, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p4

    const v3, 0x7f12028f

    .line 9
    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 10
    div-int/lit8 p4, p4, 0xa

    :cond_0
    const v3, 0x7f1201cb

    .line 11
    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 12
    new-instance v3, Landroid/widget/CheckBox;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const v4, 0x7f12001a

    .line 13
    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 14
    sget-object v4, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v5, 0x7f120173

    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 15
    new-instance v4, Lcom/e39/ak/e39ibus/app/PrefsFragment$b2;

    invoke-direct {v4, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$b2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 16
    check-cast p1, Landroid/widget/LinearLayout;

    .line 17
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    if-eqz v2, :cond_2

    if-eqz v1, :cond_2

    .line 18
    invoke-virtual {v1, p3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 19
    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 20
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide p3, 0x2d5e4ff838230125L    # 3.720157820953521E-90

    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 21
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    new-instance p1, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;

    invoke-direct {p1, p0, p2, p5, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v1, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :cond_2
    const p1, 0x7f120521

    .line 23
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/e39/ak/e39ibus/app/PrefsFragment$d2;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$d2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 24
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public u2()V
    .locals 4

    .line 1
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1200da

    .line 2
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f1200db

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e4fe038230125L    # 3.720112876860516E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f12037c

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x1040013

    .line 4
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$k2;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$k2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 5
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/PrefsFragment$l2;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$l2;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public v2([Ljava/lang/String;[I)V
    .locals 12

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 2
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120349

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030025

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v7

    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030045

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v10

    .line 6
    array-length v2, p1

    new-array v2, v2, [Ljava/lang/String;

    sput-object v2, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o0:[Ljava/lang/String;

    .line 7
    array-length v2, p1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 8
    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_2

    const/4 v4, 0x0

    .line 9
    :goto_1
    array-length v5, v10

    if-ge v4, v5, :cond_0

    .line 10
    aget-object v5, p1, v3

    aget-object v6, v10, v4

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 11
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5e48f738230125L    # 3.716800122671936E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, p2, v3

    aget-object v6, v7, v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    .line 12
    array-length v4, p1

    if-ge v3, v4, :cond_1

    .line 13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5e48f038230125L    # 3.7167870139781428E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    .line 14
    :cond_1
    sget-object v4, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o0:[Ljava/lang/String;

    aget v6, p2, v3

    aget-object v6, v7, v6

    aput-object v6, v4, v3

    .line 15
    aget v4, p2, v3

    aget-object v4, v10, v4

    aput-object v4, v2, v3

    move v3, v5

    goto :goto_0

    .line 16
    :cond_2
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    sget-object v4, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 17
    sget-object v3, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o0:[Ljava/lang/String;

    new-instance v11, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;

    move-object v4, v11

    move-object v5, p0

    move-object v6, p1

    move-object v8, p2

    move-object v9, v2

    invoke-direct/range {v4 .. v10}, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;[Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v0, v3, v1, v11}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f120521

    .line 18
    new-instance p2, Lcom/e39/ak/e39ibus/app/PrefsFragment$x1;

    invoke-direct {p2, p0, v2}, Lcom/e39/ak/e39ibus/app/PrefsFragment$x1;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;[Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 19
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public w2(I)V
    .locals 4

    .line 1
    :try_start_0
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

    const v2, 0x7f0c0026

    const/4 v3, 0x0

    .line 4
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 5
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->F2()V

    .line 6
    invoke-direct {p0, v1, p1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->G2(Landroid/view/View;I)V

    .line 7
    invoke-direct {p0, v0, p1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p2(Landroid/app/AlertDialog;I)V

    .line 8
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 9
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public x2()[Ljava/lang/String;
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

    const-wide v7, 0x2d5e48cb38230125L    # 3.7167177251680933E-90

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
    const-wide v7, 0x2d5e48c238230125L    # 3.7167008711332164E-90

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

    :catch_0
    move-exception v5

    .line 10
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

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

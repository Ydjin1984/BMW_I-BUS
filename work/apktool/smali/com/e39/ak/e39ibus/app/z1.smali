.class public Lcom/e39/ak/e39ibus/app/z1;
.super Landroidx/preference/g;
.source "MFLPreference.java"


# instance fields
.field private l0:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/e39/ak/e39ibus/app/s1/c;",
            ">;"
        }
    .end annotation
.end field

.field m0:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/preference/g;-><init>()V

    return-void
.end method

.method static synthetic n2(Lcom/e39/ak/e39ibus/app/z1;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/z1;->l0:Ljava/util/List;

    return-object p0
.end method

.method private o2(Landroid/app/AlertDialog;Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z1;->m0:Landroid/widget/ListView;

    new-instance v1, Lcom/e39/ak/e39ibus/app/z1$c;

    invoke-direct {v1, p0, p2, p1}, Lcom/e39/ak/e39ibus/app/z1$c;-><init>(Lcom/e39/ak/e39ibus/app/z1;Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private q2()V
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

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/z1;->l0:Ljava/util/List;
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

.method private r2(Landroid/view/View;Ljava/lang/String;)V
    .locals 7

    const v0, 0x7f0900e3

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z1;->m0:Landroid/widget/ListView;

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 3
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1$a;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/z1;->l0:Ljava/util/List;

    const v4, 0x7f0c0074

    move-object v1, p1

    move-object v2, p0

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/e39/ak/e39ibus/app/z1$a;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)V

    .line 4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/z1;->l0:Ljava/util/List;

    new-instance v1, Lcom/e39/ak/e39ibus/app/z1$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/z1$b;-><init>(Lcom/e39/ak/e39ibus/app/z1;)V

    invoke-static {p2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 5
    new-instance p2, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-direct {p2}, Lcom/e39/ak/e39ibus/app/s1/c;-><init>()V

    const-string v1, "android.intent.action.VOICE_ASSIST"

    .line 6
    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    const-string v1, "Google Assistant"

    .line 7
    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    .line 8
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const v2, 0x10800a4

    invoke-static {v1, v2}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p2, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z1;->l0:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 10
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f030009

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 11
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f03000d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 12
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030053

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 13
    array-length v3, v1

    sub-int/2addr v3, v0

    :goto_0
    if-ltz v3, :cond_0

    .line 14
    new-instance v0, Lcom/e39/ak/e39ibus/app/s1/c;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/s1/c;-><init>()V

    .line 15
    aget-object v4, v2, v3

    iput-object v4, v0, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    .line 16
    aget-object v4, v1, v3

    iput-object v4, v0, Lcom/e39/ak/e39ibus/app/s1/c;->b:Ljava/lang/String;

    .line 17
    invoke-virtual {p2, v3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v0, Lcom/e39/ak/e39ibus/app/s1/c;->c:Landroid/graphics/drawable/Drawable;

    .line 18
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/z1;->l0:Ljava/util/List;

    const/4 v5, 0x0

    invoke-interface {v4, v5, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 19
    :cond_0
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 20
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/z1;->m0:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method


# virtual methods
.method public Q0()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    return-void
.end method

.method public b2(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 8

    .line 1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "rootKey: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PrefsFragment"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->t()Landroid/os/Bundle;

    move-result-object p1

    const v0, 0x7f150004

    if-eqz p1, :cond_0

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->t()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "rootKey"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-virtual {p0, v0, p1}, Landroidx/preference/g;->l2(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5
    :catch_0
    invoke-virtual {p0, v0, p2}, Landroidx/preference/g;->l2(ILjava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p0, v0, p2}, Landroidx/preference/g;->l2(ILjava/lang/String;)V

    :goto_0
    const p1, 0x7f120239

    .line 7
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/CheckBoxPreference;

    .line 8
    new-instance p2, Lcom/e39/ak/e39ibus/app/z1$d;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/z1$d;-><init>(Lcom/e39/ak/e39ibus/app/z1;)V

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    const p1, 0x7f1202a0

    .line 9
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    const p2, 0x7f1202a2

    .line 10
    invoke-virtual {p0, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p2

    const v0, 0x7f120216

    .line 11
    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    const v1, 0x7f12022d

    .line 12
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    const v2, 0x7f120217

    .line 13
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    const v3, 0x7f12022e

    .line 14
    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    const v4, 0x7f120233

    .line 15
    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    const v5, 0x7f120254

    .line 16
    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    .line 17
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-static {v6}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 18
    new-instance v7, Lcom/e39/ak/e39ibus/app/z1$e;

    invoke-direct {v7, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$e;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {p2, v7}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 19
    new-instance p2, Lcom/e39/ak/e39ibus/app/z1$f;

    invoke-direct {p2, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$f;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 20
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1$g;

    invoke-direct {p1, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$g;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, p1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 21
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1$h;

    invoke-direct {p1, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$h;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {v1, p1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 22
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1$i;

    invoke-direct {p1, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$i;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {v2, p1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 23
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1$j;

    invoke-direct {p1, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$j;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {v3, p1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 24
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1$k;

    invoke-direct {p1, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$k;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {v4, p1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 25
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1$l;

    invoke-direct {p1, p0, v6}, Lcom/e39/ak/e39ibus/app/z1$l;-><init>(Lcom/e39/ak/e39ibus/app/z1;Landroid/content/SharedPreferences;)V

    invoke-virtual {v5, p1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    return-void
.end method

.method public f(Landroidx/preference/PreferenceScreen;)V
    .locals 4

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/PrefsFragment;-><init>()V

    .line 2
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "rootKey: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onNavigateToScreen"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    const-string v2, "rootKey"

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

.method public p2(Ljava/lang/String;Ljava/lang/String;)V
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
    invoke-direct {p0}, Lcom/e39/ak/e39ibus/app/z1;->q2()V

    .line 6
    invoke-direct {p0, v1, p1}, Lcom/e39/ak/e39ibus/app/z1;->r2(Landroid/view/View;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0, v0, p2}, Lcom/e39/ak/e39ibus/app/z1;->o2(Landroid/app/AlertDialog;Ljava/lang/String;)V

    .line 8
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 9
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

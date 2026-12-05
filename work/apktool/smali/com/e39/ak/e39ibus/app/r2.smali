.class public Lcom/e39/ak/e39ibus/app/r2;
.super Landroidx/preference/g;
.source "PreferencesSportMode.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/preference/g;-><init>()V

    return-void
.end method


# virtual methods
.method public b2(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 0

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

.method public v0(Landroid/os/Bundle;)V
    .locals 18

    move-object/from16 v0, p0

    .line 1
    invoke-super/range {p0 .. p1}, Landroidx/preference/g;->v0(Landroid/os/Bundle;)V

    const v1, 0x7f150005

    .line 2
    invoke-virtual {v0, v1}, Landroidx/preference/g;->T1(I)V

    .line 3
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const v2, 0x7f1201e7

    .line 4
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/ListPreference;

    const-string v3, "0"

    const-string v4, "1"

    const-string v5, "2"

    const-string v6, "3"

    const-string v7, "4"

    const-string v8, "5"

    const-string v9, "6"

    const-string v10, "7"

    const-string v11, "8"

    const-string v12, "9"

    const-string v13, "10"

    .line 5
    filled-new-array/range {v3 .. v13}, [Ljava/lang/String;

    move-result-object v3

    .line 6
    invoke-virtual {v2, v3}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 7
    invoke-virtual {v2, v3}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 8
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$i;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/r2$i;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f120141

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    const v2, 0x7f120202

    .line 10
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/EditTextPreference;

    .line 11
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$j;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/r2$j;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v2, v3}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 12
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$k;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/r2$k;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 13
    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v3

    const-string v5, "250"

    if-nez v3, :cond_1

    .line 14
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-string v6, "mph"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "150"

    .line 15
    invoke-virtual {v2, v3}, Landroidx/preference/EditTextPreference;->W0(Ljava/lang/String;)V

    goto :goto_0

    .line 16
    :cond_0
    invoke-virtual {v2, v5}, Landroidx/preference/EditTextPreference;->W0(Ljava/lang/String;)V

    .line 17
    :cond_1
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    const v3, 0x7f1202b3

    .line 18
    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/ListPreference;

    .line 19
    new-instance v6, Lcom/e39/ak/e39ibus/app/r2$l;

    invoke-direct {v6, v0, v3, v1, v2}, Lcom/e39/ak/e39ibus/app/r2$l;-><init>(Lcom/e39/ak/e39ibus/app/r2;Landroidx/preference/ListPreference;Landroid/content/SharedPreferences;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v3, v6}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 20
    invoke-virtual {v3}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    const v2, 0x7f120203

    .line 21
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/EditTextPreference;

    .line 22
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$m;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/r2$m;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v2, v3}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 23
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$n;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/r2$n;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 24
    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3

    .line 25
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-string v6, "\u00b0F"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 26
    invoke-virtual {v2, v5}, Landroidx/preference/EditTextPreference;->W0(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v3, "120"

    .line 27
    invoke-virtual {v2, v3}, Landroidx/preference/EditTextPreference;->W0(Ljava/lang/String;)V

    .line 28
    :cond_3
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    const v3, 0x7f1202b4

    .line 29
    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/ListPreference;

    .line 30
    new-instance v5, Lcom/e39/ak/e39ibus/app/r2$o;

    invoke-direct {v5, v0, v3, v1, v2}, Lcom/e39/ak/e39ibus/app/r2$o;-><init>(Lcom/e39/ak/e39ibus/app/r2;Landroidx/preference/ListPreference;Landroid/content/SharedPreferences;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 31
    invoke-virtual {v3}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    const v2, 0x7f120201

    .line 32
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/EditTextPreference;

    .line 33
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$p;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/r2$p;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v2, v3}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 34
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$q;

    invoke-direct {v3, v0, v1, v2}, Lcom/e39/ak/e39ibus/app/r2$q;-><init>(Lcom/e39/ak/e39ibus/app/r2;Landroid/content/SharedPreferences;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    const v3, 0x7f12022c

    .line 35
    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 36
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v6, 0x7f120377

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 37
    :cond_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v6, 0x7f120376

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 38
    :goto_2
    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/CheckBoxPreference;

    .line 39
    new-instance v5, Lcom/e39/ak/e39ibus/app/r2$a;

    invoke-direct {v5, v0, v2}, Lcom/e39/ak/e39ibus/app/r2$a;-><init>(Lcom/e39/ak/e39ibus/app/r2;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v3, v5}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    const v2, 0x7f120204

    .line 40
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/EditTextPreference;

    .line 41
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$b;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/r2$b;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v2, v3}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 42
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$c;

    invoke-direct {v3, v0, v1, v2}, Lcom/e39/ak/e39ibus/app/r2$c;-><init>(Lcom/e39/ak/e39ibus/app/r2;Landroid/content/SharedPreferences;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    const v1, 0x7f120290

    .line 43
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/CheckBoxPreference;

    .line 44
    invoke-virtual {v1}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 45
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v5, 0x7f120427

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 46
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v5, 0x7f120428

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 47
    :goto_3
    new-instance v3, Lcom/e39/ak/e39ibus/app/r2$d;

    invoke-direct {v3, v0, v2}, Lcom/e39/ak/e39ibus/app/r2$d;-><init>(Lcom/e39/ak/e39ibus/app/r2;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    const v1, 0x7f1201d4

    .line 48
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/EditTextPreference;

    .line 49
    new-instance v2, Lcom/e39/ak/e39ibus/app/r2$e;

    invoke-direct {v2, v0}, Lcom/e39/ak/e39ibus/app/r2$e;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v1, v2}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 50
    new-instance v2, Lcom/e39/ak/e39ibus/app/r2$f;

    invoke-direct {v2, v0, v1}, Lcom/e39/ak/e39ibus/app/r2$f;-><init>(Lcom/e39/ak/e39ibus/app/r2;Landroidx/preference/EditTextPreference;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f120382

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    const v1, 0x7f120215

    .line 52
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/ListPreference;

    const-string v2, "10"

    const-string v3, "11"

    const-string v4, "12"

    const-string v5, "13"

    const-string v6, "14"

    const-string v7, "15"

    const-string v8, "16"

    const-string v9, "17"

    const-string v10, "18"

    const-string v11, "19"

    const-string v12, "20"

    const-string v13, "21"

    const-string v14, "22"

    const-string v15, "23"

    const-string v16, "24"

    const-string v17, "25"

    .line 53
    filled-new-array/range {v2 .. v17}, [Ljava/lang/String;

    move-result-object v2

    .line 54
    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 55
    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 56
    invoke-virtual {v1}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v2

    const v3, 0x7f120323

    if-nez v2, :cond_6

    .line 57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " 18"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 58
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    :goto_4
    const v1, 0x7f1201e4

    .line 59
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/ListPreference;

    const-string v2, "NoIndicator"

    const-string v3, "NormalIndicator"

    const-string v4, "NormalSmallIndicator"

    const-string v5, "TriangleIndicator"

    const-string v6, "SpindleIndicator"

    const-string v7, "LineIndicator"

    const-string v8, "HalfLineIndicator"

    const-string v9, "QuarterLineIndicator"

    const-string v10, "KiteIndicator"

    const-string v11, "NeedleIndicator"

    const-string v12, "ImageIndicator"

    .line 60
    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v2

    .line 61
    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 62
    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    const v1, 0x7f1201e3

    .line 63
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/EditTextPreference;

    .line 64
    new-instance v2, Lcom/e39/ak/e39ibus/app/r2$g;

    invoke-direct {v2, v0}, Lcom/e39/ak/e39ibus/app/r2$g;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v1, v2}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 65
    new-instance v2, Lcom/e39/ak/e39ibus/app/r2$h;

    invoke-direct {v2, v0}, Lcom/e39/ak/e39ibus/app/r2$h;-><init>(Lcom/e39/ak/e39ibus/app/r2;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    return-void
.end method

.class public Lcom/e39/ak/e39ibus/app/t1/a/a;
.super Landroidx/preference/g;
.source "PreferencesV7.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field A0:Landroidx/preference/SwitchPreference;

.field B0:Landroidx/preference/SwitchPreference;

.field C0:Landroid/content/BroadcastReceiver;

.field l0:Landroid/content/SharedPreferences;

.field m0:Z

.field n0:Lcom/e39/ak/e39ibus/app/e1;

.field o0:Z

.field p0:[Ljava/lang/String;

.field q0:[Ljava/lang/String;

.field r0:[Ljava/lang/String;

.field s0:[Ljava/lang/String;

.field t0:Landroidx/preference/ListPreference;

.field u0:Landroidx/preference/EditTextPreference;

.field v0:Landroidx/preference/EditTextPreference;

.field w0:Landroidx/preference/SwitchPreference;

.field x0:Landroidx/preference/Preference;

.field y0:Landroidx/preference/Preference;

.field z0:Landroidx/preference/SwitchPreference;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroidx/preference/g;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->o0:Z

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/t1/a/a$k0;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/t1/a/a$k0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->C0:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic n2(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/PreferenceScreen;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/t1/a/a;->r2(Landroidx/preference/PreferenceScreen;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic o2(Lcom/e39/ak/e39ibus/app/t1/a/a;Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/t1/a/a;->t2(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic p2(Lcom/e39/ak/e39ibus/app/t1/a/a;ILjava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/t1/a/a;->u2(ILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private r2(Landroidx/preference/PreferenceScreen;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v1, :cond_11

    .line 1
    invoke-virtual/range {p1 .. p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Submenu"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const v3, 0x7f1201ca

    .line 2
    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const v5, 0x7f1203f4

    const v6, 0x7f120016

    const v7, 0x7f12031d

    const v8, 0x7f120075

    const-string v10, "4"

    const-string v11, "3"

    const-string v12, "2"

    const v14, 0x7f120329

    const/4 v15, 0x1

    const/4 v9, 0x0

    if-eqz v4, :cond_4

    .line 3
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 4
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 5
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 6
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 7
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v4}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v16

    packed-switch v16, :pswitch_data_0

    :goto_0
    const/4 v4, -0x1

    goto :goto_1

    :pswitch_0
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    goto :goto_1

    :pswitch_1
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    goto :goto_1

    :pswitch_2
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_1
    packed-switch v4, :pswitch_data_1

    .line 8
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 9
    :pswitch_3
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 10
    :pswitch_4
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 11
    :pswitch_5
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 12
    :goto_2
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 13
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 14
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v4, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 15
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v4, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 16
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->B0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v4, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    goto :goto_3

    .line 17
    :cond_3
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v4, v15}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 18
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 19
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 20
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 21
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 22
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 23
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_3

    .line 24
    :cond_4
    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    :goto_3
    const v4, 0x7f12018a

    .line 25
    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 26
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 27
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v8}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 28
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 29
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 30
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 31
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 32
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 33
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v8, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 34
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->B0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v8, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 35
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->w0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v8, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    goto :goto_4

    .line 36
    :cond_5
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v8, v15}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 37
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 38
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 39
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 40
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 41
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 42
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v8}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_4

    .line 43
    :cond_6
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v8, v4, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    :goto_4
    const v8, 0x7f120189

    .line 44
    invoke-virtual {v0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    .line 45
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 46
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v13, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 47
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->B0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v13, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 48
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->w0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v13, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 49
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 50
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 51
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v7}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 53
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v7}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 54
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v7}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_5

    .line 55
    :cond_7
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v7, v15}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    goto :goto_5

    .line 56
    :cond_8
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    :goto_5
    const v7, 0x7f12018d

    .line 57
    invoke-virtual {v0, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_a

    .line 58
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 59
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 60
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 61
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 62
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 63
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 64
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 65
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v13, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 66
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v13, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 67
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->w0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v13, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    goto :goto_6

    .line 68
    :cond_9
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v13, v15}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 69
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 70
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 71
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 73
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 74
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v13}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_6

    .line 75
    :cond_a
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v13, v7, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    :goto_6
    if-nez v2, :cond_11

    if-eqz v3, :cond_e

    .line 76
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v2}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    packed-switch v3, :pswitch_data_2

    :goto_7
    const/4 v9, -0x1

    goto :goto_8

    :pswitch_6
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_7

    :cond_b
    const/4 v9, 0x2

    goto :goto_8

    :pswitch_7
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_7

    :cond_c
    const/4 v9, 0x1

    goto :goto_8

    :pswitch_8
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    goto :goto_7

    :cond_d
    :goto_8
    packed-switch v9, :pswitch_data_3

    .line 77
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 78
    :pswitch_9
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 79
    :pswitch_a
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v3, 0x7f12031d

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 80
    :pswitch_b
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v3, 0x7f120075

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 81
    :goto_9
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 82
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_a

    :cond_e
    if-eqz v4, :cond_f

    .line 83
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 84
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 85
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 86
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 87
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_a

    :cond_f
    if-eqz v8, :cond_10

    .line 88
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 89
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 90
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 91
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 92
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_a

    :cond_10
    if-eqz v7, :cond_11

    .line 93
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 94
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 95
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    :cond_11
    :goto_a
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x32
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x32
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch
.end method

.method private t2(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const v2, 0x7f120257

    .line 1
    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "[^\\d]"

    const-string v5, ""

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "1"

    invoke-virtual {v3, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x0

    if-eqz v3, :cond_0

    .line 2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    goto :goto_0

    .line 3
    :cond_0
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    :goto_0
    const v3, 0x7f120258

    .line 4
    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 5
    move-object/from16 v8, p2

    check-cast v8, Ljava/util/Set;

    goto :goto_1

    .line 6
    :cond_1
    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v7, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v8

    :goto_1
    const v9, 0x7f12025b

    .line 7
    invoke-virtual {v0, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v7, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "06:00"

    const-string v12, ":"

    if-eqz v10, :cond_2

    .line 8
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    .line 9
    :cond_2
    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v7, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v10, v13, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    :goto_2
    const v13, 0x7f120259

    .line 10
    invoke-virtual {v0, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v7, v15}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 11
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    goto :goto_3

    .line 12
    :cond_3
    iget-object v14, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v15, v7, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    const-string v15, "30"

    invoke-interface {v14, v13, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    .line 13
    :goto_3
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v13, "timerChanged"

    invoke-static {v13, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v9, 0x1

    if-nez v2, :cond_4

    return v9

    .line 14
    :cond_4
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 15
    aget-object v13, v10, v6

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    const/16 v6, 0xb

    invoke-virtual {v2, v6, v13}, Ljava/util/Calendar;->set(II)V

    .line 16
    aget-object v10, v10, v9

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const/16 v13, 0xc

    invoke-virtual {v2, v13, v10}, Ljava/util/Calendar;->set(II)V

    const/4 v10, 0x1

    :goto_4
    const/16 v13, 0x8

    if-gt v10, v13, :cond_17

    .line 17
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v9, "timerNo"

    invoke-static {v9, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    if-ne v10, v9, :cond_6

    :cond_5
    :goto_5
    move-object/from16 v18, v4

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object v8, v11

    move-object/from16 v27, v12

    const/4 v0, 0x0

    goto/16 :goto_d

    .line 19
    :cond_6
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v7, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v9, v3, v13}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 20
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v13, 0x7f12025b

    invoke-virtual {v0, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v7, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v9, v6, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 21
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v13, 0x7f120259

    invoke-virtual {v0, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v7, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v13, "0"

    invoke-interface {v9, v1, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_7

    goto :goto_5

    .line 22
    :cond_7
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    const/4 v13, 0x0

    .line 23
    aget-object v17, v6, v13

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    const/16 v0, 0xb

    invoke-virtual {v9, v0, v13}, Ljava/util/Calendar;->set(II)V

    const/4 v13, 0x1

    .line 24
    aget-object v16, v6, v13

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    const/16 v0, 0xc

    invoke-virtual {v9, v0, v13}, Ljava/util/Calendar;->set(II)V

    .line 25
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_6
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/String;

    .line 26
    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v17

    move-object/from16 v18, v4

    const-string v4, " <-> "

    const-wide/16 v19, 0x3e8

    const-wide/16 v21, 0x3c

    move-object/from16 v23, v7

    if-eqz v17, :cond_a

    .line 27
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v24, v8

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "timerHasDay"

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x7

    invoke-virtual {v2, v8, v7}, Ljava/util/Calendar;->set(II)V

    .line 29
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v9, v8, v7}, Ljava/util/Calendar;->set(II)V

    .line 30
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v25

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v27

    sub-long v25, v25, v27

    div-long v25, v25, v21

    move-object v8, v11

    move-object/from16 v27, v12

    div-long v11, v25, v19

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v11, "timerDiff"

    invoke-static {v11, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v25

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v28

    cmp-long v7, v25, v28

    if-lez v7, :cond_8

    .line 32
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v25

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v28

    sub-long v25, v25, v28

    div-long v25, v25, v21

    move-object/from16 v28, v13

    div-long v12, v25, v19

    invoke-virtual {v7, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v25

    sub-long v11, v11, v25

    div-long v11, v11, v21

    div-long v11, v11, v19

    move-object v13, v8

    int-to-long v7, v1

    cmp-long v25, v11, v7

    if-gez v25, :cond_b

    const/4 v7, 0x0

    return v7

    :cond_8
    move-object/from16 v28, v13

    move-object v13, v8

    .line 34
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v25

    cmp-long v12, v7, v25

    if-gez v12, :cond_9

    .line 35
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v25

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v29

    sub-long v25, v25, v29

    div-long v25, v25, v21

    move-object v8, v13

    div-long v12, v25, v19

    invoke-virtual {v7, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v25

    sub-long v11, v11, v25

    div-long v11, v11, v21

    div-long v11, v11, v19

    move-object v13, v8

    int-to-long v7, v14

    cmp-long v25, v11, v7

    if-gez v25, :cond_b

    const/4 v7, 0x0

    return v7

    :cond_9
    const/4 v7, 0x0

    return v7

    :cond_a
    move-object/from16 v24, v8

    move-object/from16 v27, v12

    move-object/from16 v28, v13

    move-object v13, v11

    .line 37
    :cond_b
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    const-string v11, "current:"

    const-string v12, "timerDays"

    const-wide/32 v25, 0x5265c00

    if-nez v7, :cond_d

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-ne v7, v8, :cond_c

    const/4 v7, 0x7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    goto :goto_7

    :cond_c
    move-object/from16 v31, v6

    move-object/from16 v29, v12

    move-object v8, v13

    goto/16 :goto_9

    .line 38
    :cond_d
    :goto_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "timerDayBefore"

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x7

    invoke-virtual {v2, v8, v7}, Ljava/util/Calendar;->set(II)V

    .line 40
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_e

    .line 41
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x7

    invoke-virtual {v9, v8, v7}, Ljava/util/Calendar;->set(II)V

    .line 42
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v29

    move-object/from16 v31, v6

    sub-long v6, v29, v25

    invoke-virtual {v9, v6, v7}, Ljava/util/Calendar;->setTimeInMillis(J)V

    goto :goto_8

    :cond_e
    move-object/from16 v31, v6

    const/4 v8, 0x7

    .line 43
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    invoke-virtual {v9, v8, v6}, Ljava/util/Calendar;->set(II)V

    .line 44
    :goto_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " before: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v29

    cmp-long v8, v6, v29

    if-lez v8, :cond_f

    .line 46
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v29

    sub-long v7, v7, v29

    div-long v7, v7, v21

    div-long v7, v7, v19

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "timerDiffBefore"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v29

    sub-long v6, v6, v29

    div-long v6, v6, v21

    div-long v6, v6, v19

    move-object/from16 v29, v12

    move-object v8, v13

    int-to-long v12, v1

    cmp-long v30, v6, v12

    if-gez v30, :cond_10

    const/4 v6, 0x0

    return v6

    :cond_f
    move-object/from16 v29, v12

    move-object v8, v13

    .line 48
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    cmp-long v30, v6, v12

    if-gez v30, :cond_16

    .line 49
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v32

    sub-long v12, v12, v32

    div-long v12, v12, v21

    div-long v12, v12, v19

    invoke-virtual {v6, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "timerDiffBefore"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    sub-long/2addr v6, v12

    div-long v6, v6, v21

    div-long v6, v6, v19

    int-to-long v12, v14

    cmp-long v30, v6, v12

    if-gez v30, :cond_10

    const/4 v6, 0x0

    return v6

    .line 51
    :cond_10
    :goto_9
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    add-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v12, 0x7

    if-ne v6, v12, :cond_11

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11

    goto :goto_a

    :cond_11
    const/4 v0, 0x0

    goto/16 :goto_c

    .line 52
    :cond_12
    :goto_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v31 .. v31}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "timerDayAfter"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x7

    invoke-virtual {v2, v7, v6}, Ljava/util/Calendar;->set(II)V

    .line 54
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v7, :cond_13

    .line 55
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v9, v7, v0}, Ljava/util/Calendar;->set(II)V

    .line 56
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v12

    add-long v12, v12, v25

    invoke-virtual {v9, v12, v13}, Ljava/util/Calendar;->setTimeInMillis(J)V

    goto :goto_b

    .line 57
    :cond_13
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v6, 0x1

    add-int/2addr v0, v6

    invoke-virtual {v9, v7, v0}, Ljava/util/Calendar;->set(II)V

    .line 58
    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " after: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v6, v29

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    cmp-long v0, v6, v11

    if-lez v0, :cond_14

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    sub-long/2addr v6, v11

    div-long v6, v6, v21

    div-long v6, v6, v19

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "timerDiffAfter"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    sub-long/2addr v6, v11

    div-long v6, v6, v21

    div-long v6, v6, v19

    int-to-long v11, v1

    cmp-long v0, v6, v11

    if-gez v0, :cond_11

    const/4 v0, 0x0

    return v0

    .line 62
    :cond_14
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    cmp-long v0, v6, v11

    if-gez v0, :cond_15

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    sub-long/2addr v6, v11

    div-long v6, v6, v21

    div-long v6, v6, v19

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "timerDiffAfter"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    invoke-virtual {v9}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v11

    sub-long/2addr v6, v11

    div-long v6, v6, v21

    div-long v6, v6, v19

    int-to-long v11, v14

    cmp-long v0, v6, v11

    if-gez v0, :cond_11

    const/4 v0, 0x0

    return v0

    :goto_c
    move-object v11, v8

    move-object/from16 v4, v18

    move-object/from16 v7, v23

    move-object/from16 v8, v24

    move-object/from16 v12, v27

    move-object/from16 v13, v28

    move-object/from16 v6, v31

    const/16 v0, 0xc

    goto/16 :goto_6

    :cond_15
    const/4 v0, 0x0

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0

    :goto_d
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v11, v8

    move-object/from16 v4, v18

    move-object/from16 v7, v23

    move-object/from16 v8, v24

    move-object/from16 v12, v27

    const v3, 0x7f120258

    const/16 v6, 0xb

    const/4 v9, 0x1

    goto/16 :goto_4

    :cond_17
    const/4 v1, 0x1

    return v1
.end method

.method private u2(ILjava/lang/String;Ljava/lang/Object;)V
    .locals 12

    const v0, 0x7f120257

    .line 1
    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 2
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    goto :goto_0

    .line 3
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :goto_0
    const v4, 0x7f12025b

    .line 4
    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 5
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 6
    :cond_1
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "06:00"

    invoke-interface {v5, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_1
    const v5, 0x7f120259

    .line 7
    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 8
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_2

    .line 9
    :cond_2
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "30"

    invoke-interface {v6, v5, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    :goto_2
    const v6, 0x7f12025a

    .line 10
    invoke-virtual {p0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v3, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 11
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v6

    goto :goto_3

    .line 12
    :cond_3
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v3, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    :goto_3
    const v7, 0x7f120258

    .line 13
    invoke-virtual {p0, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 14
    move-object v7, p3

    check-cast v7, Ljava/util/Set;

    goto :goto_4

    .line 15
    :cond_4
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v3, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v8, v7, v9}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v7

    :goto_4
    const v8, 0x7f12025c

    .line 16
    invoke-virtual {p0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v3, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 17
    check-cast p3, Ljava/util/Set;

    goto :goto_5

    .line 18
    :cond_5
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {p3, v8, v9}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    :goto_5
    const v8, 0x7f120256

    .line 19
    invoke-virtual {p0, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v8

    check-cast v8, Landroidx/preference/PreferenceScreen;

    .line 20
    :try_start_0
    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreference;

    if-nez p2, :cond_6

    .line 21
    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->N0(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    .line 22
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 23
    :cond_6
    :goto_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\n"

    .line 24
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v7, ", "

    if-eqz v3, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v9, 0x0

    .line 26
    :goto_7
    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->q0:[Ljava/lang/String;

    array-length v11, v10

    if-ge v9, v11, :cond_7

    .line 27
    aget-object v10, v10, v9

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 28
    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->p0:[Ljava/lang/String;

    aget-object v10, v10, v9

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    .line 29
    :cond_9
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " min"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_a

    const v0, 0x7f120413

    .line 33
    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    :cond_a
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v3, " "

    if-eqz v0, :cond_d

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v4, 0x0

    .line 36
    :goto_8
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->r0:[Ljava/lang/String;

    array-length v6, v5

    if-ge v4, v6, :cond_b

    .line 37
    aget-object v5, v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 38
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->s0:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_d
    if-nez v1, :cond_e

    .line 39
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const v0, 0x7f12040c

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    const p1, 0x106000d

    .line 40
    invoke-virtual {v8, p1}, Landroidx/preference/Preference;->s0(I)V

    goto :goto_9

    .line 41
    :cond_e
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "timerScreenText"

    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const p3, 0x7f12040f

    invoke-virtual {p0, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    const p1, 0x7f080227

    .line 43
    invoke-virtual {v8, p1}, Landroidx/preference/Preference;->s0(I)V

    :goto_9
    return-void
.end method


# virtual methods
.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-string v0, "PrefsV7"

    const-string v1, "paused"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->C0:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lb/o/a/a;->e(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Q0()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "PrefsV7"

    const-string v1, "resumed"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->C0:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.e39.ak.e39ibus.app.V7_INFO"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lb/o/a/a;->c(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 4
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v0, :cond_0

    .line 5
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$l0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/a/a$l0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public S0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/preference/g;->S0()V

    const-string v0, "Pref"

    const-string v1, "start"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public b2(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 34

    move-object/from16 v15, p0

    move-object/from16 v0, p2

    .line 1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreatePreferences, rootKey: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PreferencesV7"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->t()Landroid/os/Bundle;

    move-result-object v1

    const v2, 0x7f150003

    if-eqz v1, :cond_0

    .line 3
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->t()Landroid/os/Bundle;

    move-result-object v1

    const-string v3, "rootKey"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4
    invoke-virtual {v15, v2, v1}, Landroidx/preference/g;->l2(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5
    :catch_0
    invoke-virtual {v15, v2, v0}, Landroidx/preference/g;->l2(ILjava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {v15, v2, v0}, Landroidx/preference/g;->l2(ILjava/lang/String;)V

    .line 7
    :goto_0
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->n0:Lcom/e39/ak/e39ibus/app/e1;

    .line 8
    new-instance v0, Ljava/text/DateFormatSymbols;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/text/DateFormatSymbols;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v0}, Ljava/text/DateFormatSymbols;->getWeekdays()[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/text/DateFormatSymbols;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/text/DateFormatSymbols;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v1}, Ljava/text/DateFormatSymbols;->getWeekdays()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    const/4 v14, 0x1

    invoke-static {v0, v14, v1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 9
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v1

    .line 10
    invoke-virtual {v1}, Ljava/util/Calendar;->getFirstDayOfWeek()I

    move-result v1

    const/4 v2, 0x7

    new-array v3, v2, [Ljava/lang/String;

    .line 11
    iput-object v3, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->q0:[Ljava/lang/String;

    new-array v3, v2, [Ljava/lang/String;

    .line 12
    iput-object v3, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->p0:[Ljava/lang/String;

    const/4 v13, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    add-int v4, v3, v1

    if-le v4, v2, :cond_1

    add-int/lit8 v4, v4, -0x7

    .line 13
    :cond_1
    iget-object v5, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->p0:[Ljava/lang/String;

    add-int/lit8 v6, v4, -0x1

    aget-object v6, v0, v6

    aput-object v6, v5, v3

    .line 14
    iget-object v5, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->q0:[Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    new-array v0, v2, [Ljava/lang/String;

    const v1, 0x7f1201e9

    .line 15
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v13

    const-string v3, "Lights"

    aput-object v3, v0, v14

    const/16 v17, 0x2

    const-string v3, "Option 1"

    aput-object v3, v0, v17

    const/4 v12, 0x3

    const-string v4, "Option 2"

    aput-object v4, v0, v12

    const/4 v5, 0x4

    const-string v6, "Option 3"

    aput-object v6, v0, v5

    const/4 v7, 0x5

    const-string v8, "Option 4"

    aput-object v8, v0, v7

    const/4 v9, 0x6

    const-string v10, "Option 5"

    aput-object v10, v0, v9

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->r0:[Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/String;

    const v2, 0x7f120149

    .line 16
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v13

    const v2, 0x7f1202c9

    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v14

    aput-object v3, v0, v17

    aput-object v4, v0, v12

    aput-object v6, v0, v5

    aput-object v8, v0, v7

    aput-object v10, v0, v9

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->s0:[Ljava/lang/String;

    .line 17
    invoke-virtual/range {p0 .. p0}, Landroidx/preference/g;->X1()Landroidx/preference/PreferenceScreen;

    .line 18
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    .line 19
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    if-nez v0, :cond_3

    .line 20
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->i:Landroid/content/Context;

    .line 21
    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    if-nez v0, :cond_3

    .line 22
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    sput-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    .line 23
    :cond_3
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v0, v15}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    new-array v0, v12, [Ljava/lang/String;

    const v11, 0x7f120066

    .line 24
    invoke-virtual {v15, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v13

    const v2, 0x7f1202fd

    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v14

    const v2, 0x7f1202fe

    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v17

    const v2, 0x7f12020b

    .line 25
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/ListPreference;

    const-string v3, "2"

    const-string v10, "0"

    const-string v9, "1"

    if-eqz v2, :cond_4

    .line 26
    invoke-virtual {v2, v0}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 27
    filled-new-array {v10, v9, v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 28
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const v6, 0x7f1202ff

    invoke-virtual {v15, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 29
    new-instance v4, Lcom/e39/ak/e39ibus/app/t1/a/a$k;

    invoke-direct {v4, v15, v2, v0}, Lcom/e39/ak/e39ibus/app/t1/a/a$k;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/ListPreference;[Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_4
    const v0, 0x7f12020e

    .line 30
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/CheckBoxPreference;

    if-eqz v0, :cond_5

    .line 31
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$v;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$v;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_5
    const v0, 0x7f12020d

    .line 32
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/CheckBoxPreference;

    if-eqz v0, :cond_6

    .line 33
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$g0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$g0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_6
    const v0, 0x7f12023b

    .line 34
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 35
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$o0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$o0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    :cond_7
    const v0, 0x7f1201ca

    .line 36
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SwitchPreference;

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->w0:Landroidx/preference/SwitchPreference;

    const v0, 0x7f1201a9

    .line 37
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    const v0, 0x7f12018a

    .line 38
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SwitchPreference;

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    const v0, 0x7f120189

    .line 39
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SwitchPreference;

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    const v0, 0x7f1201aa

    .line 40
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    const v0, 0x7f1201c9

    .line 41
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v0, 0x7f120190

    .line 42
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/EditTextPreference;

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    const v0, 0x7f12018b

    .line 43
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/EditTextPreference;

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    const v0, 0x7f12018d

    .line 44
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SwitchPreference;

    iput-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->B0:Landroidx/preference/SwitchPreference;

    .line 45
    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->w0:Landroidx/preference/SwitchPreference;

    const-string v4, "3"

    if-eqz v2, :cond_8

    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->x0:Landroidx/preference/Preference;

    if-eqz v2, :cond_8

    iget-object v6, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    if-eqz v6, :cond_8

    iget-object v6, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    if-eqz v6, :cond_8

    iget-object v6, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    if-eqz v6, :cond_8

    iget-object v6, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    if-eqz v6, :cond_8

    iget-object v6, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    if-eqz v6, :cond_8

    iget-object v6, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    if-eqz v6, :cond_8

    if-eqz v0, :cond_8

    .line 46
    new-instance v0, Lcom/e39/ak/e39ibus/app/t1/a/a$p0;

    invoke-direct {v0, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$p0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v2, v0}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 47
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->y0:Landroidx/preference/Preference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$q0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$q0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 48
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->B0:Landroidx/preference/SwitchPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$r0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$r0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 49
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$s0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$s0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 50
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 51
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->w0:Landroidx/preference/SwitchPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$a;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$a;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    new-array v0, v5, [Ljava/lang/String;

    const v2, 0x7f1203f3

    .line 52
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v13

    const v2, 0x7f120074

    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v14

    const v2, 0x7f12031c

    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v17

    const v2, 0x7f120015

    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v12

    const-string v2, "4"

    .line 53
    filled-new-array {v9, v3, v4, v2}, [Ljava/lang/String;

    move-result-object v2

    .line 54
    iget-object v6, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v6, v0}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 55
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 56
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$b;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$b;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 57
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v0}, Landroidx/preference/Preference;->C()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/DialogPreference;->S0(Ljava/lang/CharSequence;)V

    .line 58
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$c;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$c;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 59
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$d;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$d;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 60
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v0}, Landroidx/preference/Preference;->C()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/DialogPreference;->S0(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$e;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$e;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 62
    iget-object v0, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$f;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$f;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_8
    const v0, 0x7f12018c

    .line 63
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/CheckBoxPreference;

    const v2, 0x7f120193

    .line 64
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/CheckBoxPreference;

    const v6, 0x7f1201f5

    .line 65
    invoke-virtual {v15, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    check-cast v6, Landroidx/preference/CheckBoxPreference;

    if-eqz v0, :cond_9

    if-eqz v2, :cond_9

    if-eqz v6, :cond_9

    .line 66
    new-instance v7, Lcom/e39/ak/e39ibus/app/t1/a/a$g;

    invoke-direct {v7, v15, v2, v6}, Lcom/e39/ak/e39ibus/app/t1/a/a$g;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;)V

    invoke-virtual {v0, v7}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 67
    new-instance v7, Lcom/e39/ak/e39ibus/app/t1/a/a$h;

    invoke-direct {v7, v15, v0}, Lcom/e39/ak/e39ibus/app/t1/a/a$h;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/CheckBoxPreference;)V

    invoke-virtual {v2, v7}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 68
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$i;

    invoke-direct {v2, v15, v0}, Lcom/e39/ak/e39ibus/app/t1/a/a$i;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/CheckBoxPreference;)V

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_9
    const v0, 0x7f12017d

    .line 69
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    if-eqz v0, :cond_a

    new-array v2, v5, [Ljava/lang/String;

    .line 70
    invoke-virtual {v15, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v13

    const-string v5, "Typ 1"

    aput-object v5, v2, v14

    const-string v5, "Typ 2"

    aput-object v5, v2, v17

    const-string v5, "Relais"

    aput-object v5, v2, v12

    .line 71
    filled-new-array {v10, v9, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 72
    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 73
    invoke-virtual {v0, v3}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 74
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$j;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$j;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 75
    :cond_a
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SwitchPreference;

    if-eqz v0, :cond_c

    .line 76
    invoke-virtual {v0}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v1

    if-eqz v1, :cond_b

    const v1, 0x7f12014a

    .line 77
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_b
    const v1, 0x7f12014c

    .line 78
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 79
    :goto_2
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$l;

    invoke-direct {v1, v15, v0}, Lcom/e39/ak/e39ibus/app/t1/a/a$l;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/SwitchPreference;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_c
    const v0, 0x7f12021d

    .line 80
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SwitchPreference;

    if-eqz v0, :cond_d

    .line 81
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$m;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$m;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_d
    const/4 v8, 0x1

    :goto_3
    const/16 v0, 0x9

    if-ge v8, v0, :cond_10

    const v0, 0x7f120256

    .line 82
    :try_start_1
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v9, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f120257

    .line 83
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v9, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f12025b

    .line 84
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v9, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f120259

    .line 85
    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v9, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f120258

    .line 86
    invoke-virtual {v15, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v9, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f12025a

    .line 87
    invoke-virtual {v15, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v9, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f12025c

    .line 88
    invoke-virtual {v15, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v9, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 89
    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/PreferenceScreen;

    if-eqz v0, :cond_f

    .line 90
    invoke-virtual {v15, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    .line 91
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$n;

    invoke-direct {v2, v15, v8}, Lcom/e39/ak/e39ibus/app/t1/a/a$n;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;I)V

    invoke-virtual {v7, v2}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    .line 92
    invoke-virtual {v15, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroidx/preference/EditTextPreference;

    .line 93
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$o;

    invoke-direct {v2, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$o;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v3, v2}, Landroidx/preference/EditTextPreference;->V0(Landroidx/preference/EditTextPreference$a;)V

    .line 94
    invoke-virtual {v15, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroidx/preference/MultiSelectListPreference;

    .line 95
    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->p0:[Ljava/lang/String;

    invoke-virtual {v4, v2}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V

    .line 96
    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->q0:[Ljava/lang/String;

    invoke-virtual {v4, v2}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {v15, v6}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroidx/preference/MultiSelectListPreference;

    .line 98
    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->s0:[Ljava/lang/String;

    invoke-virtual {v6, v2}, Landroidx/preference/MultiSelectListPreference;->X0([Ljava/lang/CharSequence;)V

    .line 99
    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->r0:[Ljava/lang/String;

    invoke-virtual {v6, v2}, Landroidx/preference/MultiSelectListPreference;->Y0([Ljava/lang/CharSequence;)V

    .line 100
    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroidx/preference/SwitchPreference;

    const/4 v1, 0x0

    .line 101
    invoke-direct {v15, v8, v1, v1}, Lcom/e39/ak/e39ibus/app/t1/a/a;->u2(ILjava/lang/String;Ljava/lang/Object;)V

    .line 102
    invoke-virtual {v15, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroidx/preference/CheckBoxPreference;

    .line 103
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$p;

    invoke-direct {v1, v15, v8}, Lcom/e39/ak/e39ibus/app/t1/a/a$p;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;I)V

    invoke-virtual {v4, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 104
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$q;

    invoke-direct {v1, v15, v8}, Lcom/e39/ak/e39ibus/app/t1/a/a$q;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;I)V

    invoke-virtual {v5, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 105
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$r;

    invoke-direct {v1, v15, v8}, Lcom/e39/ak/e39ibus/app/t1/a/a$r;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;I)V

    invoke-virtual {v6, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 106
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$s;

    invoke-direct {v1, v15, v8}, Lcom/e39/ak/e39ibus/app/t1/a/a$s;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;I)V

    invoke-virtual {v3, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 107
    invoke-virtual {v0, v13}, Landroidx/preference/PreferenceGroup;->R0(I)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/PreferenceCategory;

    .line 108
    invoke-virtual {v2}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v1

    if-nez v1, :cond_e

    .line 109
    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->V0()V

    .line 110
    invoke-virtual {v0, v2}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 111
    :cond_e
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$t;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object/from16 p1, v1

    move-object/from16 v1, p1

    move-object/from16 p2, v2

    move-object/from16 v2, p0

    move-object/from16 v16, v3

    move-object v3, v0

    move-object v0, v4

    move-object v4, v7

    move-object v7, v5

    move-object/from16 v5, v16

    move-object/from16 v16, v6

    move-object v6, v0

    move/from16 v18, v8

    move-object/from16 v8, v16

    move-object/from16 v16, v9

    move/from16 v9, v18

    move-object v11, v10

    move-object/from16 v10, p2

    :try_start_2
    invoke-direct/range {v1 .. v10}, Lcom/e39/ak/e39ibus/app/t1/a/a$t;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/PreferenceCategory;Landroidx/preference/Preference;Landroidx/preference/EditTextPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/MultiSelectListPreference;ILandroidx/preference/SwitchPreference;)V

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    :catch_1
    move-exception v0

    goto :goto_4

    :cond_f
    move/from16 v18, v8

    move-object/from16 v16, v9

    move-object v11, v10

    goto :goto_5

    :catch_2
    move-exception v0

    move/from16 v18, v8

    move-object/from16 v16, v9

    move-object v11, v10

    .line 112
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_5
    add-int/lit8 v8, v18, 0x1

    move-object v10, v11

    move-object/from16 v9, v16

    const v11, 0x7f120066

    goto/16 :goto_3

    :cond_10
    move-object v11, v10

    const v0, 0x7f1201a4

    .line 113
    invoke-virtual {v15, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    if-eqz v0, :cond_11

    .line 114
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$u;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$u;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_11
    const v1, 0x7f120298

    .line 115
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v10

    if-eqz v10, :cond_14

    .line 116
    :try_start_3
    iget-object v1, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v10}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_6

    .line 117
    :catch_3
    iget-object v1, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v10}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    :goto_6
    if-nez v1, :cond_12

    const v2, 0x7f120066

    .line 118
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_12
    const/16 v2, 0x96

    if-ne v1, v2, :cond_13

    const v1, 0x7f1200fc

    .line 119
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_13
    const v2, 0x7f120433

    .line 120
    invoke-virtual {v15, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "xx"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 121
    :goto_7
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$w;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$w;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v10, v1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    :cond_14
    const v1, 0x7f1204be

    .line 122
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroidx/preference/ListPreference;

    if-eqz v9, :cond_15

    .line 123
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$x;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$x;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v9, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_15
    const v1, 0x7f1201c0

    .line 124
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroidx/preference/MultiSelectListPreference;

    if-eqz v8, :cond_16

    .line 125
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$y;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$y;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v8, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_16
    const v1, 0x7f120296

    .line 126
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    if-eqz v7, :cond_17

    .line 127
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$z;

    invoke-direct {v1, v15, v7}, Lcom/e39/ak/e39ibus/app/t1/a/a$z;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/Preference;)V

    invoke-virtual {v7, v1}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    :cond_17
    const v1, 0x7f1201ec

    .line 128
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroidx/preference/CheckBoxPreference;

    if-eqz v6, :cond_19

    .line 129
    invoke-virtual {v6}, Landroidx/preference/Preference;->C()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 130
    iget-object v2, v15, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v3, 0x7f1201ed

    invoke-virtual {v15, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x6e

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "110"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 131
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-string v3, "mph"

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 132
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    const-string v3, "km/h"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 133
    :cond_18
    invoke-virtual {v6, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 134
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$a0;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$a0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v6, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_19
    const v1, 0x7f1201bb

    .line 135
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroidx/preference/CheckBoxPreference;

    if-eqz v5, :cond_1a

    .line 136
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$b0;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$b0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v5, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_1a
    const v1, 0x7f1201bd

    .line 137
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroidx/preference/CheckBoxPreference;

    if-eqz v4, :cond_1b

    .line 138
    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$c0;

    invoke-direct {v1, v15}, Lcom/e39/ak/e39ibus/app/t1/a/a$c0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v4, v1}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_1b
    const v1, 0x7f120197

    .line 139
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f12019b

    .line 140
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f120198

    .line 141
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f120199

    .line 142
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    move-object/from16 v19, v1

    check-cast v19, Landroidx/preference/PreferenceCategory;

    const v1, 0x7f120210

    .line 143
    invoke-virtual {v15, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/SwitchPreference;

    const v12, 0x7f120171

    .line 144
    invoke-virtual {v15, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v12

    check-cast v12, Landroidx/preference/SwitchPreference;

    const v13, 0x7f1204c9

    .line 145
    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v15, v13}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v13

    check-cast v13, Landroidx/preference/PreferenceScreen;

    if-eqz v3, :cond_1d

    if-eqz v2, :cond_1d

    if-eqz v18, :cond_1d

    if-eqz v19, :cond_1d

    if-eqz v12, :cond_1d

    if-eqz v1, :cond_1d

    if-eqz v13, :cond_1d

    .line 146
    new-instance v15, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;

    move-object/from16 v20, v1

    move-object v1, v15

    move-object/from16 v21, v2

    move-object/from16 v2, p0

    move-object/from16 v22, v3

    move-object/from16 v3, v20

    move-object/from16 v23, v4

    move-object v4, v8

    move-object/from16 v24, v5

    move-object v5, v0

    move-object/from16 v25, v6

    move-object v6, v10

    move-object/from16 v26, v7

    move-object v7, v9

    move-object/from16 v27, v8

    move-object/from16 v8, v25

    move-object/from16 v28, v9

    move-object/from16 v9, v23

    move-object/from16 v29, v10

    move-object/from16 v10, v24

    move-object/from16 v30, v11

    move-object/from16 v11, v26

    move-object/from16 v31, v0

    move-object v0, v12

    move-object v12, v13

    move-object/from16 p1, v13

    const/16 v32, 0x0

    move-object/from16 v13, v22

    const/16 v33, 0x1

    move-object/from16 v14, v21

    move-object/from16 p2, v0

    move-object v0, v15

    move-object/from16 v15, v18

    move-object/from16 v16, v19

    invoke-direct/range {v1 .. v16}, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/SwitchPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/ListPreference;Landroidx/preference/Preference;Landroidx/preference/ListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/Preference;Landroidx/preference/PreferenceScreen;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;)V

    move-object/from16 v12, p2

    invoke-virtual {v12, v0}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 147
    new-instance v0, Lcom/e39/ak/e39ibus/app/t1/a/a$e0;

    move-object v1, v0

    move-object v3, v12

    move-object/from16 v4, v27

    move-object/from16 v5, v31

    move-object/from16 v6, v29

    move-object/from16 v7, v28

    move-object/from16 v12, p1

    invoke-direct/range {v1 .. v16}, Lcom/e39/ak/e39ibus/app/t1/a/a$e0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/SwitchPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/ListPreference;Landroidx/preference/Preference;Landroidx/preference/ListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/Preference;Landroidx/preference/PreferenceScreen;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;)V

    move-object/from16 v1, v20

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 148
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v1, "E46"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v1, "Mini"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_1c
    move-object/from16 v13, p1

    move-object/from16 v1, v21

    .line 149
    invoke-virtual {v13, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    move-object/from16 v0, v22

    move-object/from16 v1, v24

    .line 150
    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_8

    :cond_1d
    move-object/from16 v30, v11

    const/16 v32, 0x0

    const/16 v33, 0x1

    :cond_1e
    :goto_8
    const v0, 0x7f120212

    move-object/from16 v1, p0

    .line 151
    invoke-virtual {v1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 152
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$f0;

    invoke-direct {v2, v1}, Lcom/e39/ak/e39ibus/app/t1/a/a$f0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->z0(Landroidx/preference/Preference$e;)V

    :cond_1f
    const v0, 0x7f120182

    .line 153
    invoke-virtual {v1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    if-eqz v0, :cond_20

    const-string v2, "E38"

    const-string v3, "E39"

    const-string v4, "E46"

    const-string v5, "E53"

    const-string v6, "E83"

    const-string v7, "E85"

    const-string v8, "Range Rover"

    const-string v9, "Mini"

    .line 154
    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    .line 155
    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    .line 156
    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 157
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$h0;

    invoke-direct {v2, v1, v0}, Lcom/e39/ak/e39ibus/app/t1/a/a$h0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/ListPreference;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    .line 158
    invoke-virtual {v0}, Landroidx/preference/ListPreference;->V0()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    :cond_20
    const v0, 0x7f120211

    .line 159
    invoke-virtual {v1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/ListPreference;

    if-eqz v0, :cond_21

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const v3, 0x7f120313

    .line 160
    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v32

    const v3, 0x7f120311

    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v33

    const v3, 0x7f120312

    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v17

    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->a1([Ljava/lang/CharSequence;)V

    const-string v2, "01"

    const-string v3, "80"

    move-object/from16 v4, v30

    .line 161
    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/ListPreference;->c1([Ljava/lang/CharSequence;)V

    .line 162
    invoke-virtual {v0, v4}, Landroidx/preference/Preference;->p0(Ljava/lang/Object;)V

    .line 163
    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$i0;

    invoke-direct {v2, v1}, Lcom/e39/ak/e39ibus/app/t1/a/a$i0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->y0(Landroidx/preference/Preference$d;)V

    :cond_21
    return-void
.end method

.method public f(Landroidx/preference/PreferenceScreen;)V
    .locals 4

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/t1/a/a;-><init>()V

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

.method public g(Landroidx/preference/Preference;)Z
    .locals 10

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Screen "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroidx/preference/Preference;->A()Landroidx/preference/j;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/preference/j;->k()Landroidx/preference/PreferenceScreen;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " Pref "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PreferenceTreeClick"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    instance-of v0, p1, Landroidx/preference/PreferenceScreen;

    if-eqz v0, :cond_5

    .line 3
    move-object v0, p1

    check-cast v0, Landroidx/preference/PreferenceScreen;

    .line 4
    invoke-virtual {v0}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f12028e

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/t1/a/a$j0;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/t1/a/a$j0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto/16 :goto_0

    .line 7
    :cond_0
    invoke-virtual {v0}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1201ab

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 8
    invoke-direct {p0, v0, v1, v1}, Lcom/e39/ak/e39ibus/app/t1/a/a;->r2(Landroidx/preference/PreferenceScreen;Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 9
    :cond_1
    invoke-virtual {v0}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1204c9

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const v1, 0x7f120197

    .line 10
    :try_start_0
    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/PreferenceCategory;

    const v2, 0x7f12019b

    .line 11
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/PreferenceCategory;

    const v3, 0x7f120198

    .line 12
    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    check-cast v3, Landroidx/preference/PreferenceCategory;

    const v4, 0x7f120199

    .line 13
    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    check-cast v4, Landroidx/preference/PreferenceCategory;

    const v5, 0x7f120210

    .line 14
    invoke-virtual {p0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v5

    check-cast v5, Landroidx/preference/SwitchPreference;

    const v6, 0x7f120171

    .line 15
    invoke-virtual {p0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    check-cast v6, Landroidx/preference/SwitchPreference;

    .line 16
    invoke-virtual {v5}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v7, :cond_3

    .line 17
    invoke-virtual {v6, v8}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 18
    invoke-virtual {v5, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 19
    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    if-eqz v2, :cond_2

    .line 20
    invoke-virtual {v0, v2}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 21
    :cond_2
    invoke-virtual {v0, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 22
    invoke-virtual {v0, v4}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    goto :goto_0

    .line 23
    :cond_3
    invoke-virtual {v6, v9}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 24
    invoke-virtual {v5, v8}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 25
    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    if-eqz v2, :cond_4

    .line 26
    invoke-virtual {v0, v2}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 27
    :cond_4
    invoke-virtual {v0, v3}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 28
    invoke-virtual {v0, v4}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 30
    :cond_5
    :goto_0
    invoke-super {p0, p1}, Landroidx/preference/g;->g(Landroidx/preference/Preference;)Z

    move-result p1

    return p1
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 4

    .line 1
    invoke-virtual {p0, p2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_4

    const-string v1, "sharedPreferenceChanged"

    .line 2
    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    instance-of v1, v0, Landroidx/preference/ListPreference;

    const-string v2, ""

    if-eqz v1, :cond_0

    .line 4
    check-cast v0, Landroidx/preference/ListPreference;

    .line 5
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 6
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 7
    :cond_0
    instance-of v1, v0, Landroidx/preference/CheckBoxPreference;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 8
    check-cast v0, Landroidx/preference/CheckBoxPreference;

    .line 9
    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v2

    if-eq v1, v2, :cond_4

    .line 10
    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    goto :goto_0

    .line 11
    :cond_1
    instance-of v1, v0, Landroidx/preference/SwitchPreference;

    if-eqz v1, :cond_2

    .line 12
    check-cast v0, Landroidx/preference/SwitchPreference;

    .line 13
    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v2

    if-eq v1, v2, :cond_4

    .line 14
    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v0, p1}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    goto :goto_0

    .line 15
    :cond_2
    instance-of v1, v0, Landroidx/preference/MultiSelectListPreference;

    if-eqz v1, :cond_3

    .line 16
    check-cast v0, Landroidx/preference/MultiSelectListPreference;

    .line 17
    invoke-virtual {v0}, Landroidx/preference/MultiSelectListPreference;->W0()Ljava/util/Set;

    move-result-object v1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 18
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/MultiSelectListPreference;->Z0(Ljava/util/Set;)V

    goto :goto_0

    .line 19
    :cond_3
    instance-of v1, v0, Landroidx/preference/EditTextPreference;

    if-eqz v1, :cond_4

    .line 20
    check-cast v0, Landroidx/preference/EditTextPreference;

    .line 21
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 22
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/EditTextPreference;->W0(Ljava/lang/String;)V

    :cond_4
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

.method public q2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V
    .locals 8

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

    move-result-object p1

    move-object v7, p1

    check-cast v7, Landroid/widget/TextView;

    .line 8
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 9
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    :goto_0
    const-string p4, "mph"

    .line 11
    invoke-virtual {p5, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    int-to-double v2, p1

    const-wide v4, 0x3fe3e28240b78034L    # 0.6214

    .line 12
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-int p4, v2

    int-to-double v2, p3

    .line 13
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-int p3, v2

    goto :goto_1

    :cond_0
    move p4, p1

    :goto_1
    if-eqz v7, :cond_4

    if-eqz v1, :cond_4

    .line 14
    div-int/2addr p3, p6

    invoke-virtual {v1, p3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 15
    div-int p3, p4, p6

    invoke-virtual {v1, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 16
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const v2, 0x7f120298

    .line 17
    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-nez p1, :cond_1

    const p1, 0x7f120066

    .line 18
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_1
    const/16 p3, 0x96

    if-ne p1, p3, :cond_2

    const p1, 0x7f1200fc

    .line 19
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_2
    const p1, 0x7f120433

    .line 20
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string p4, "xx"

    invoke-virtual {p1, p4, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 21
    :cond_3
    invoke-virtual {v7, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    :goto_2
    new-instance p1, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;

    move-object v2, p1

    move-object v3, p0

    move-object v4, p5

    move-object v5, p2

    move v6, p6

    invoke-direct/range {v2 .. v7}, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Ljava/lang/String;Ljava/lang/String;ILandroid/widget/TextView;)V

    invoke-virtual {v1, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :cond_4
    const p1, 0x7f120521

    .line 23
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;

    invoke-direct {p3, p0, p2}, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Ljava/lang/String;)V

    invoke-virtual {v0, p1, p3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 p1, 0x0

    .line 24
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 25
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method s2()V
    .locals 2

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1203c2

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V

    return-void
.end method

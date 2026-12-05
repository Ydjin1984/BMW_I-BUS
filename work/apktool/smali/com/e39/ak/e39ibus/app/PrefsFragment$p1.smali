.class Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/preference/SwitchPreference;

.field final synthetic b:Landroidx/preference/MultiSelectListPreference;

.field final synthetic c:Landroidx/preference/ListPreference;

.field final synthetic d:Landroidx/preference/ListPreference;

.field final synthetic e:Landroidx/preference/CheckBoxPreference;

.field final synthetic f:Landroidx/preference/PreferenceScreen;

.field final synthetic g:Landroidx/preference/PreferenceCategory;

.field final synthetic h:Landroidx/preference/PreferenceCategory;

.field final synthetic i:Landroidx/preference/PreferenceCategory;

.field final synthetic j:Landroidx/preference/PreferenceCategory;

.field final synthetic k:Landroidx/preference/CheckBoxPreference;

.field final synthetic l:Landroidx/preference/CheckBoxPreference;

.field final synthetic m:Landroidx/preference/ListPreference;

.field final synthetic n:Landroidx/preference/SwitchPreference;

.field final synthetic o:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/SwitchPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/ListPreference;Landroidx/preference/ListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/PreferenceScreen;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/ListPreference;Landroidx/preference/SwitchPreference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->a:Landroidx/preference/SwitchPreference;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->b:Landroidx/preference/MultiSelectListPreference;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->c:Landroidx/preference/ListPreference;

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->d:Landroidx/preference/ListPreference;

    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->e:Landroidx/preference/CheckBoxPreference;

    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    iput-object p8, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->g:Landroidx/preference/PreferenceCategory;

    iput-object p9, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->h:Landroidx/preference/PreferenceCategory;

    iput-object p10, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->i:Landroidx/preference/PreferenceCategory;

    iput-object p11, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->j:Landroidx/preference/PreferenceCategory;

    iput-object p12, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->k:Landroidx/preference/CheckBoxPreference;

    iput-object p13, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->l:Landroidx/preference/CheckBoxPreference;

    iput-object p14, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->m:Landroidx/preference/ListPreference;

    iput-object p15, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->n:Landroidx/preference/SwitchPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 18

    move-object/from16 v0, p0

    .line 1
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_b

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz v1, :cond_b

    .line 2
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->a:Landroidx/preference/SwitchPreference;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    xor-int/2addr v4, v2

    invoke-virtual {v1, v4}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 3
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    const v4, 0x7f120295

    const v5, 0x7f1201bb

    const v6, 0x7f1201bd

    const v7, 0x7f1204be

    const/16 v8, 0x50

    const v9, 0x7f120296

    const v10, 0x7f1201ec

    const v11, 0x7f120298

    const v12, 0x7f1201a4

    const v13, 0x7f1201c0

    const/4 v14, 0x0

    if-eqz v1, :cond_3

    .line 4
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v15, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v13

    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->b:Landroidx/preference/MultiSelectListPreference;

    invoke-virtual {v15}, Landroidx/preference/MultiSelectListPreference;->W0()Ljava/util/Set;

    move-result-object v15

    invoke-interface {v1, v13, v15}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v13, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->c:Landroidx/preference/ListPreference;

    invoke-virtual {v13}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v1, v12, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->d:Landroidx/preference/ListPreference;

    invoke-virtual {v1}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-le v1, v8, :cond_0

    const/16 v1, 0x96

    .line 7
    :cond_0
    sget-object v8, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    iget-object v12, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v12, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v8, v11, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v8, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v11, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v12, 0x7f1204bd

    invoke-virtual {v11, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x2d5e42e338230125L    # 3.7138862473087755E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v8, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v7, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v11, 0x7f1201eb

    invoke-virtual {v10, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v10, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-interface {v1, v7, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v7, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v10, 0x7f1201bc

    invoke-virtual {v8, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 11
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v6, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v8, 0x7f1201ba

    invoke-virtual {v7, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 12
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v5, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v7, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v6, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 13
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->b:Landroidx/preference/MultiSelectListPreference;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroidx/preference/MultiSelectListPreference;->Z0(Ljava/util/Set;)V

    .line 14
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->c:Landroidx/preference/ListPreference;

    const-wide v4, 0x2d5e42dd38230125L    # 3.713875011285524E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 15
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->d:Landroidx/preference/ListPreference;

    const-wide v4, 0x2d5e42df38230125L    # 3.713878756626608E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 16
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->e:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 17
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    if-eqz v1, :cond_1

    .line 18
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->g:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 19
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->h:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 20
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->i:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 21
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->j:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 22
    :cond_1
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v1, :cond_c

    .line 23
    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    if-nez v1, :cond_2

    .line 24
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    .line 25
    :cond_2
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v14, v14, v1}, Lcom/e39/ak/e39ibus/app/t1/c;->M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    goto/16 :goto_1

    .line 26
    :cond_3
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    if-eqz v1, :cond_4

    .line 27
    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->g:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v15}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 28
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->h:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v15}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 29
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->i:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v15}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 30
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->f:Landroidx/preference/PreferenceScreen;

    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->j:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v15}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 31
    :cond_4
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->b:Landroidx/preference/MultiSelectListPreference;

    sget-object v15, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v8, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v15, v8, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/MultiSelectListPreference;->Z0(Ljava/util/Set;)V

    .line 32
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->c:Landroidx/preference/ListPreference;

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v8, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    const-wide v16, 0x2d5e42d938230125L    # 3.7138675206033567E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v2, v8, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 33
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v2, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x32

    if-lez v1, :cond_5

    if-gt v1, v2, :cond_5

    const/16 v8, 0x28

    goto :goto_0

    :cond_5
    const/16 v8, 0x46

    if-le v1, v2, :cond_6

    if-gt v1, v8, :cond_6

    const/16 v8, 0x3c

    goto :goto_0

    :cond_6
    const/16 v2, 0x64

    if-le v1, v8, :cond_7

    if-gt v1, v2, :cond_7

    const/16 v8, 0x50

    goto :goto_0

    :cond_7
    if-le v1, v2, :cond_8

    const/16 v8, 0x190

    goto :goto_0

    :cond_8
    move v8, v1

    .line 34
    :goto_0
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->d:Landroidx/preference/ListPreference;

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 35
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->e:Landroidx/preference/CheckBoxPreference;

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v8, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v8, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 36
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->k:Landroidx/preference/CheckBoxPreference;

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v8, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 37
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->l:Landroidx/preference/CheckBoxPreference;

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v6, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 38
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->m:Landroidx/preference/ListPreference;

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v5, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e42db38230125L    # 3.7138712659444405E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 39
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v5, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 40
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v2, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 41
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v2, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5e42d538230125L    # 3.713860029921189E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 42
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v2, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 43
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v2, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v2, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 45
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v1, :cond_a

    sget-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_a

    if-nez v1, :cond_9

    .line 46
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/t1/c;->j:Landroid/content/SharedPreferences;

    .line 47
    :cond_9
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v14, v14, v1}, Lcom/e39/ak/e39ibus/app/t1/c;->M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    :cond_a
    const/4 v2, 0x1

    goto :goto_1

    .line 48
    :cond_b
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->o:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    const v4, 0x7f12032e

    invoke-virtual {v1, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 49
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->n:Landroidx/preference/SwitchPreference;

    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 50
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$p1;->a:Landroidx/preference/SwitchPreference;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    :cond_c
    :goto_1
    return v2
.end method

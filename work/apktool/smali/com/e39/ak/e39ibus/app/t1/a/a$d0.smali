.class Lcom/e39/ak/e39ibus/app/t1/a/a$d0;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Landroidx/preference/Preference$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/a/a;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/preference/SwitchPreference;

.field final synthetic b:Landroidx/preference/MultiSelectListPreference;

.field final synthetic c:Landroidx/preference/ListPreference;

.field final synthetic d:Landroidx/preference/Preference;

.field final synthetic e:Landroidx/preference/ListPreference;

.field final synthetic f:Landroidx/preference/CheckBoxPreference;

.field final synthetic g:Landroidx/preference/CheckBoxPreference;

.field final synthetic h:Landroidx/preference/CheckBoxPreference;

.field final synthetic i:Landroidx/preference/Preference;

.field final synthetic j:Landroidx/preference/PreferenceScreen;

.field final synthetic k:Landroidx/preference/PreferenceCategory;

.field final synthetic l:Landroidx/preference/PreferenceCategory;

.field final synthetic m:Landroidx/preference/PreferenceCategory;

.field final synthetic n:Landroidx/preference/PreferenceCategory;

.field final synthetic o:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/SwitchPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/ListPreference;Landroidx/preference/Preference;Landroidx/preference/ListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/Preference;Landroidx/preference/PreferenceScreen;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;Landroidx/preference/PreferenceCategory;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->a:Landroidx/preference/SwitchPreference;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->b:Landroidx/preference/MultiSelectListPreference;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->c:Landroidx/preference/ListPreference;

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->d:Landroidx/preference/Preference;

    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->e:Landroidx/preference/ListPreference;

    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->f:Landroidx/preference/CheckBoxPreference;

    iput-object p8, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->g:Landroidx/preference/CheckBoxPreference;

    iput-object p9, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->h:Landroidx/preference/CheckBoxPreference;

    iput-object p10, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->i:Landroidx/preference/Preference;

    iput-object p11, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    iput-object p12, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->k:Landroidx/preference/PreferenceCategory;

    iput-object p13, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->l:Landroidx/preference/PreferenceCategory;

    iput-object p14, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->m:Landroidx/preference/PreferenceCategory;

    iput-object p15, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->n:Landroidx/preference/PreferenceCategory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 16

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->a:Landroidx/preference/SwitchPreference;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    const v2, 0x7f120295

    const v4, 0x7f1201ba

    const v5, 0x7f1201bc

    const-string v6, "1"

    const v7, 0x7f1204bd

    const/16 v8, 0x50

    const v9, 0x7f1201eb

    const v10, 0x7f120297

    const v11, 0x7f1201a3

    const v12, 0x7f1201bf

    const-string v14, "0"

    const/4 v15, 0x0

    if-nez v1, :cond_3

    .line 3
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->b:Landroidx/preference/MultiSelectListPreference;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v13, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v3, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v13, v3, v12}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/preference/MultiSelectListPreference;->Z0(Ljava/util/Set;)V

    .line 4
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->c:Landroidx/preference/ListPreference;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v12, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v3, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v12, v3, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 5
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v1, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-le v1, v8, :cond_0

    const/16 v1, 0x96

    .line 6
    :cond_0
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->d:Landroidx/preference/Preference;

    invoke-virtual {v8}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->e:Landroidx/preference/ListPreference;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v8, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v8, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 8
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->f:Landroidx/preference/CheckBoxPreference;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v6, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v3, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3, v15}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 9
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->g:Landroidx/preference/CheckBoxPreference;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v6, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3, v15}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 10
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->h:Landroidx/preference/CheckBoxPreference;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v5, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v3, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3, v15}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 11
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->i:Landroidx/preference/Preference;

    invoke-virtual {v3}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-virtual {v4, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 12
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v3, 0x7f1201bf

    invoke-virtual {v2, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 13
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 14
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 15
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v15}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 16
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    if-eqz v1, :cond_2

    .line 17
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->k:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 18
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v2, "E46"

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v2, "Mini"

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 19
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->l:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 20
    :cond_1
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->m:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 21
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->n:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 22
    :cond_2
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, v2, v1}, Lcom/e39/ak/e39ibus/app/t1/c;->M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    :goto_0
    const/4 v1, 0x1

    goto/16 :goto_2

    .line 23
    :cond_3
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    if-eqz v1, :cond_5

    .line 24
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->k:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 25
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->l:Landroidx/preference/PreferenceCategory;

    if-eqz v1, :cond_4

    .line 26
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    invoke-virtual {v3, v1}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 27
    :cond_4
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->m:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 28
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->j:Landroidx/preference/PreferenceScreen;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->n:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v1, v3}, Landroidx/preference/PreferenceGroup;->W0(Landroidx/preference/Preference;)Z

    .line 29
    :cond_5
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v12, 0x7f1201bf

    invoke-virtual {v3, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    iget-object v12, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->b:Landroidx/preference/MultiSelectListPreference;

    invoke-virtual {v12}, Landroidx/preference/MultiSelectListPreference;->W0()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v1, v3, v12}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 30
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    iget-object v11, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->c:Landroidx/preference/ListPreference;

    invoke-virtual {v11}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v1, v3, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 31
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->d:Landroidx/preference/Preference;

    invoke-virtual {v3}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v3, 0x32

    if-lez v1, :cond_6

    if-gt v1, v3, :cond_6

    const/16 v8, 0x28

    goto :goto_1

    :cond_6
    const/16 v11, 0x46

    if-le v1, v3, :cond_7

    if-gt v1, v11, :cond_7

    const/16 v8, 0x3c

    goto :goto_1

    :cond_7
    const/16 v3, 0x64

    if-le v1, v11, :cond_8

    if-gt v1, v3, :cond_8

    goto :goto_1

    :cond_8
    if-le v1, v3, :cond_9

    const/16 v8, 0x190

    goto :goto_1

    :cond_9
    move v8, v1

    .line 32
    :goto_1
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v10}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v3, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 33
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    iget-object v8, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->f:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v8}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v8

    invoke-interface {v1, v3, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 34
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->g:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v5}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v5

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->h:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v4}, Landroidx/preference/TwoStatePreference;->M0()Z

    move-result v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 36
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->e:Landroidx/preference/ListPreference;

    invoke-virtual {v4}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 37
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v5, 0x7f120296

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 38
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->c:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v14}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 39
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->b:Landroidx/preference/MultiSelectListPreference;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/preference/MultiSelectListPreference;->Z0(Ljava/util/Set;)V

    .line 40
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->g:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v1, v15}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 41
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->h:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v1, v15}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 42
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v3, 0x7f120298

    invoke-virtual {v2, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 43
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->f:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v1, v15}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 45
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->e:Landroidx/preference/ListPreference;

    invoke-virtual {v1, v6}, Landroidx/preference/ListPreference;->d1(Ljava/lang/String;)V

    .line 46
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a$d0;->o:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, v2, v1}, Lcom/e39/ak/e39ibus/app/t1/c;->M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    goto/16 :goto_0

    :goto_2
    return v1
.end method

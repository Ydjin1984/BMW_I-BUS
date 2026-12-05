.class Lcom/e39/ak/e39ibus/app/t1/a/a$t;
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
.field final synthetic a:Landroidx/preference/PreferenceCategory;

.field final synthetic b:Landroidx/preference/Preference;

.field final synthetic c:Landroidx/preference/EditTextPreference;

.field final synthetic d:Landroidx/preference/MultiSelectListPreference;

.field final synthetic e:Landroidx/preference/CheckBoxPreference;

.field final synthetic f:Landroidx/preference/MultiSelectListPreference;

.field final synthetic g:I

.field final synthetic h:Landroidx/preference/SwitchPreference;

.field final synthetic i:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/PreferenceCategory;Landroidx/preference/Preference;Landroidx/preference/EditTextPreference;Landroidx/preference/MultiSelectListPreference;Landroidx/preference/CheckBoxPreference;Landroidx/preference/MultiSelectListPreference;ILandroidx/preference/SwitchPreference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->i:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->b:Landroidx/preference/Preference;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->c:Landroidx/preference/EditTextPreference;

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->d:Landroidx/preference/MultiSelectListPreference;

    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->e:Landroidx/preference/CheckBoxPreference;

    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->f:Landroidx/preference/MultiSelectListPreference;

    iput p8, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->g:I

    iput-object p9, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->h:Landroidx/preference/SwitchPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->b:Landroidx/preference/Preference;

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->c:Landroidx/preference/EditTextPreference;

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->d:Landroidx/preference/MultiSelectListPreference;

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->e:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->f:Landroidx/preference/MultiSelectListPreference;

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 7
    iget v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->g:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->i:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1, p2}, Lcom/e39/ak/e39ibus/app/t1/c;->L(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->V0()V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->a:Landroidx/preference/PreferenceCategory;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->h:Landroidx/preference/SwitchPreference;

    invoke-virtual {v0, v1}, Landroidx/preference/PreferenceGroup;->N0(Landroidx/preference/Preference;)Z

    .line 10
    iget v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->g:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t;->i:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1, p2}, Lcom/e39/ak/e39ibus/app/t1/c;->L(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

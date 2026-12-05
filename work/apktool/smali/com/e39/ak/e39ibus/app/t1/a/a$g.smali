.class Lcom/e39/ak/e39ibus/app/t1/a/a$g;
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
.field final synthetic a:Landroidx/preference/CheckBoxPreference;

.field final synthetic b:Landroidx/preference/CheckBoxPreference;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/CheckBoxPreference;Landroidx/preference/CheckBoxPreference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->a:Landroidx/preference/CheckBoxPreference;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->b:Landroidx/preference/CheckBoxPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->a:Landroidx/preference/CheckBoxPreference;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->b:Landroidx/preference/CheckBoxPreference;

    invoke-virtual {v0, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-boolean v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    if-nez v0, :cond_1

    .line 7
    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$g;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/t1/c;->D(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    :cond_1
    return v1
.end method

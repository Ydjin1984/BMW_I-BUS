.class Lcom/e39/ak/e39ibus/app/t1/a/a$t0;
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
.field final synthetic a:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 8

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 3
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/e39/ak/e39ibus/app/t1/a/a$t0$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/t1/a/a$t0$a;-><init>(Lcom/e39/ak/e39ibus/app/t1/a/a$t0;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    goto/16 :goto_1

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-boolean v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    if-nez v2, :cond_2

    .line 7
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const-string v2, "GPSLatitude"

    const-string v3, "0"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v4, 0x7f1201aa

    const v5, 0x7f1201a9

    const-string v6, "GPSLongitude"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "18:00"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "06:00"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 10
    :cond_1
    new-instance v0, Lc/c/a/d/a;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v7, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v7, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lc/c/a/d/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    new-instance v2, Lc/c/a/a;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lc/c/a/a;-><init>(Lc/c/a/d/a;Ljava/util/TimeZone;)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    invoke-virtual {v2, v5}, Lc/c/a/a;->b(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v2, v4}, Lc/c/a/a;->a(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    const/4 v0, 0x0

    .line 14
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, ""

    invoke-static {v3, v0, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->D(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    .line 15
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$t0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v2, 0x7f12008d

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/PreferenceScreen;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v2, p1, p2}, Lcom/e39/ak/e39ibus/app/t1/a/a;->n2(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/PreferenceScreen;Ljava/lang/String;Ljava/lang/Object;)V

    return v1
.end method

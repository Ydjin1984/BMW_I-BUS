.class Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;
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
.field final synthetic a:Landroidx/preference/ListPreference;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/ListPreference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->a:Landroidx/preference/ListPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 5

    const/4 p1, 0x1

    .line 1
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    .line 2
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->a:Landroidx/preference/ListPreference;

    invoke-virtual {v0}, Landroidx/preference/ListPreference;->U0()[Ljava/lang/CharSequence;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->a:Landroidx/preference/ListPreference;

    invoke-virtual {v1}, Landroidx/preference/ListPreference;->W0()[Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v2, 0x0

    .line 5
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 6
    aget-object v3, v1, v2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 7
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->a:Landroidx/preference/ListPreference;

    aget-object v0, v0, v2

    invoke-virtual {p2, v0}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8
    :cond_1
    :goto_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->finish()V

    .line 9
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const-class v1, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$k5;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v0, p2}, Landroidx/fragment/app/Fragment;->O1(Landroid/content/Intent;)V

    return p1
.end method

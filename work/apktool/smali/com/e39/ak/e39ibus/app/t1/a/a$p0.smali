.class Lcom/e39/ak/e39ibus/app/t1/a/a$p0;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Landroidx/preference/Preference$e;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$p0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$p0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 2
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$p0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {v0, v2}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$p0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-boolean v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 5
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->l0:Z

    .line 6
    new-instance v0, Lcom/e39/ak/e39ibus/app/b3;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/b3;-><init>()V

    .line 7
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$p0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v3

    const-string v4, "TimePicker"

    invoke-virtual {v0, v3, v4}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 8
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 9
    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 10
    invoke-virtual {v0, v3}, Landroid/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    return v2
.end method

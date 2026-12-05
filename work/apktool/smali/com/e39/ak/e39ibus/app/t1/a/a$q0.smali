.class Lcom/e39/ak/e39ibus/app/t1/a/a$q0;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$q0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$q0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 2
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->z0:Landroidx/preference/SwitchPreference;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$q0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->A0:Landroidx/preference/SwitchPreference;

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$q0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->m0:Z

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->m0:Z

    .line 6
    new-instance p1, Lcom/e39/ak/e39ibus/app/b3;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/b3;-><init>()V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$q0;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    const-string v2, "TimePicker"

    invoke-virtual {p1, v0, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    return v1
.end method

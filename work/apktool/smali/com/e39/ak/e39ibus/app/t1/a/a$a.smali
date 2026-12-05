.class Lcom/e39/ak/e39ibus/app/t1/a/a$a;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 5

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const/4 v3, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    packed-switch v4, :pswitch_data_0

    :goto_0
    const/4 v2, -0x1

    goto :goto_1

    :pswitch_0
    const-string v2, "4"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_1

    :pswitch_1
    const-string v2, "3"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_1

    :pswitch_2
    const-string v4, "2"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    packed-switch v2, :pswitch_data_1

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v3, 0x7f1203f4

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 4
    :pswitch_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v3, 0x7f120016

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 5
    :pswitch_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v3, 0x7f12031d

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 6
    :pswitch_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v3, 0x7f120075

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 7
    :goto_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    invoke-virtual {v0}, Landroidx/preference/ListPreference;->X0()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/a/a;->u0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/t1/a/a;->v0:Landroidx/preference/EditTextPreference;

    invoke-virtual {v3}, Landroidx/preference/EditTextPreference;->U0()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/t1/c;->H(III)V

    goto :goto_3

    .line 8
    :cond_3
    invoke-static {v2, v2, v2}, Lcom/e39/ak/e39ibus/app/t1/c;->H(III)V

    .line 9
    :goto_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$a;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v2, 0x7f1201ab

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    check-cast v2, Landroidx/preference/PreferenceScreen;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v2, p1, p2}, Lcom/e39/ak/e39ibus/app/t1/a/a;->n2(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/PreferenceScreen;Ljava/lang/String;Ljava/lang/Object;)V

    return v1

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
.end method

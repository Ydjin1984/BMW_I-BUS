.class Lcom/e39/ak/e39ibus/app/t1/a/a$b;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$b;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 5

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_0

    :pswitch_1
    const-string v0, "3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :pswitch_2
    const-string v0, "2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_1

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$b;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v2, 0x7f1203f4

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 3
    :pswitch_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$b;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v2, 0x7f120016

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 4
    :pswitch_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$b;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v2, 0x7f12031d

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 5
    :pswitch_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$b;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->t0:Landroidx/preference/ListPreference;

    const v2, 0x7f120075

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    .line 6
    :goto_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$b;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v2, 0x7f120190

    invoke-virtual {p2, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    const-string v2, "0"

    invoke-interface {v0, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$b;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v4, 0x7f12018b

    invoke-virtual {v0, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/t1/c;->H(III)V

    return v1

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
.end method

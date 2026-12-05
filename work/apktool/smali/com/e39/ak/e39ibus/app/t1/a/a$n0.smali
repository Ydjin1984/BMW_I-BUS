.class Lcom/e39/ak/e39ibus/app/t1/a/a$n0;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/a/a;->q2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {v0, v0, p2}, Lcom/e39/ak/e39ibus/app/t1/c;->M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v1, 0x7f120298

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->b:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p2

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->b:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v2, 0x7f120066

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x96

    if-ne v0, v1, :cond_1

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v2, 0x7f1200fc

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 7
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v2, 0x7f120433

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "xx"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    :goto_0
    if-lez v0, :cond_2

    .line 8
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v1, 0x7f120297

    invoke-virtual {p2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    const-string v2, "0"

    invoke-interface {v0, p2, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 9
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$n0;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/t1/a/a;->s2()V

    .line 11
    :cond_2
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

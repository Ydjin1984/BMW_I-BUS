.class Lcom/e39/ak/e39ibus/app/t1/a/a$y;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$y;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$y;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/t1/c;->M(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$y;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v1, 0x7f1201bf

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    check-cast p2, Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$y;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$y;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {p2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$y;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/t1/a/a;->s2()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

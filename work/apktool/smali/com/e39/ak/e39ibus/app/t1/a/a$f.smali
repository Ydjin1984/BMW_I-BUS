.class Lcom/e39/ak/e39ibus/app/t1/a/a$f;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$f;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/16 v0, 0x78

    const/16 v1, -0x78

    if-nez p1, :cond_1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-gt p1, v0, :cond_1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-ge p1, v1, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$f;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v1, 0x7f1201c9

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "0"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$f;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    const v3, 0x7f120190

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, v0, p2}, Lcom/e39/ak/e39ibus/app/t1/c;->H(III)V

    const/4 p1, 0x1

    return p1

    .line 3
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$f;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const p2, 0x7f120337

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v1, "xx"

    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "yy"

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$f;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/t1/a/a;->n0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.class Lcom/e39/ak/e39ibus/app/t1/a/a$k;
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
.field final synthetic a:Landroidx/preference/ListPreference;

.field final synthetic b:[Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Landroidx/preference/ListPreference;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->a:Landroidx/preference/ListPreference;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->b:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/t1/c;->D(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->a:Landroidx/preference/ListPreference;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/preference/ListPreference;->T0(Ljava/lang/String;)I

    move-result p1

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->a:Landroidx/preference/ListPreference;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->c:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v2, 0x7f1202ff

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$k;->b:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/preference/ListPreference;->C0(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    return p1
.end method

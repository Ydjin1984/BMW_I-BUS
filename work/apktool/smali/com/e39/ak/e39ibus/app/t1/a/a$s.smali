.class Lcom/e39/ak/e39ibus/app/t1/a/a$s;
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
.field final synthetic a:I

.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const p2, 0x7f120337

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "xx"

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x1e

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "yy"

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/t1/a/a;->n0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V

    return v1

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, p2}, Lcom/e39/ak/e39ibus/app/t1/a/a;->o2(Lcom/e39/ak/e39ibus/app/t1/a/a;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    iget v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->a:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1, p2}, Lcom/e39/ak/e39ibus/app/t1/c;->L(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    return v2

    .line 6
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$s;->b:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->n0:Lcom/e39/ak/e39ibus/app/e1;

    const v0, 0x7f120412

    invoke-virtual {p1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V

    return v1
.end method

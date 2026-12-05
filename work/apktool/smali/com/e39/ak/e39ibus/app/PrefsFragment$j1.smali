.class Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;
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
.field final synthetic a:Landroidx/preference/CheckBoxPreference;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/CheckBoxPreference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->a:Landroidx/preference/CheckBoxPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f12036c

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f12036b

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x104000a

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1$a;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const/high16 v0, 0x1040000

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1$b;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

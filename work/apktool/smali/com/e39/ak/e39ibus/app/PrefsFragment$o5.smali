.class Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;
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
.field final synthetic a:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .line 1
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    .line 2
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    sput p2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    const/4 v0, 0x1

    if-eq p1, p2, :cond_0

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->B0:Z

    .line 4
    :cond_0
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e44a438230125L    # 3.714727076382078E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 5
    sget p2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    const/4 v1, 0x5

    if-ne p2, v1, :cond_1

    if-ne p1, v1, :cond_2

    :cond_1
    if-eq p2, v1, :cond_4

    if-ne p1, v1, :cond_4

    .line 6
    :cond_2
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 7
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v2, 0x7f120555

    invoke-virtual {p2, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 8
    sget p2, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-ne p2, v1, :cond_3

    const-wide v1, 0x2d5e449938230125L    # 3.7147064770061175E-90

    .line 9
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    :cond_3
    const-wide v1, 0x2d5e4b3c38230125L    # 3.7178881442567664E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 11
    :goto_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v1, 0x1040013

    invoke-virtual {p2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$a;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;)V

    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 12
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const/high16 v1, 0x1040000

    invoke-virtual {p2, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/PrefsFragment$o5$b;-><init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$o5;)V

    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 13
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_4
    return v0
.end method

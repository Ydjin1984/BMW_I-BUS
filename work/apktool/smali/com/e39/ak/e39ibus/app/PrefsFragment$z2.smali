.class Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;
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
.field final synthetic a:Landroidx/preference/SwitchPreference;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Landroidx/preference/SwitchPreference;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->a:Landroidx/preference/SwitchPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .line 1
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5e41e638230125L    # 3.7134124616616806E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e41dc38230125L    # 3.713393734956262E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-boolean v1, v1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->v0:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->v0:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 4
    new-instance p1, Landroid/content/Intent;

    const-wide v2, 0x2d5e41d938230125L    # 3.7133881169446362E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 6
    :cond_0
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz p1, :cond_2

    .line 7
    new-instance p1, Landroid/content/Intent;

    const-wide v2, 0x2d5e41af38230125L    # 3.7133094647818774E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 8
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->a:Landroidx/preference/SwitchPreference;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v2, 0x7f12043a

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 9
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$z2;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 10
    :cond_1
    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->v0:Z

    :cond_2
    :goto_0
    return v1
.end method

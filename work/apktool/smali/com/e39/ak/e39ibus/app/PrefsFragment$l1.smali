.class Lcom/e39/ak/e39ibus/app/PrefsFragment$l1;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$e;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$l1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 3

    .line 1
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$l1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    const-class v1, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-wide v0, 0x2d5e421538230125L    # 3.713500477177149E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e420938230125L    # 3.7134780051306463E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$l1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const/4 v1, 0x7

    invoke-virtual {v0, p1, v1}, Landroidx/fragment/app/Fragment;->Q1(Landroid/content/Intent;I)V

    .line 4
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-eqz p1, :cond_0

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$l1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    const v1, 0x7f120315

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.class Lcom/e39/ak/e39ibus/app/PrefsFragment$u5;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;)Z
    .locals 1

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/p2/a;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/p2/a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p2/a;->c()Z

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$u5;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->r2()V

    const/4 p1, 0x1

    return p1
.end method

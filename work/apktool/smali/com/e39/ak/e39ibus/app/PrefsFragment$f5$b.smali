.class Lcom/e39/ak/e39ibus/app/PrefsFragment$f5$b;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;->a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$f5$b;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$f5$b;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/PrefsFragment$f5;->a:Landroidx/preference/CheckBoxPreference;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroidx/preference/TwoStatePreference;->N0(Z)V

    .line 2
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

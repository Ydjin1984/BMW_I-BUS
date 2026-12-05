.class Lcom/e39/ak/e39ibus/app/t1/a/a$e;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Landroidx/preference/EditTextPreference$a;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$e;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/widget/EditText;)V
    .locals 5

    const/16 v0, 0x1000

    .line 1
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/text/InputFilter;

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/c2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$e;->a:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    const/16 v3, -0x78

    const/16 v4, 0x78

    invoke-direct {v1, v3, v4, v2}, Lcom/e39/ak/e39ibus/app/c2;-><init>(IILandroid/content/Context;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    return-void
.end method

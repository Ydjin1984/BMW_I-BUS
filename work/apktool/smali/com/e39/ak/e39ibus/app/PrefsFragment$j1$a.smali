.class Lcom/e39/ak/e39ibus/app/PrefsFragment$j1$a;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1$a;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment$j1;->b:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    new-instance p2, Landroid/content/Intent;

    const-wide v0, 0x2d5e426338230125L    # 3.7136465454794152E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->O1(Landroid/content/Intent;)V

    return-void
.end method

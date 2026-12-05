.class Lcom/e39/ak/e39ibus/app/j2/e$b;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e;->a2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$b;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/e$b;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/e;->J0:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$b;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    const v1, 0x7f1201ce

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$b;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/e;->s0:Landroid/widget/Button;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$b;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/e;->r0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

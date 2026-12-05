.class Lcom/e39/ak/e39ibus/app/j2/b$l;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$l;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-nez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$l;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$l;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/j2/b;->V1()V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$l;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 5
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    const v0, 0x7f090178

    .line 6
    new-instance v1, Lcom/e39/ak/e39ibus/app/a2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/a2;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    :cond_1
    :goto_0
    return-void
.end method

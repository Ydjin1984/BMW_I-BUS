.class Lcom/e39/ak/e39ibus/app/j2/e$h;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$h;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$h;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$h;->b:Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/j2/e;->a2()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

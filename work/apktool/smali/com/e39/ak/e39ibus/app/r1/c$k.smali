.class Lcom/e39/ak/e39ibus/app/r1/c$k;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/c;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->w0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setVisibility(I)V

    .line 5
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/b/l;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-direct {p1, v1, v2}, Lcom/e39/ak/e39ibus/app/r1/b/l;-><init>(Landroid/content/Context;Lcom/e39/ak/e39ibus/app/r1/b/h;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    aput-object v2, v1, v0

    invoke-virtual {p1, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    const-string v0, ""

    iput-object v0, p1, Lcom/e39/ak/e39ibus/app/r1/c;->q0:Ljava/lang/String;

    goto :goto_0

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$k;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    const-string v1, "Ein Fehler ist aufgetreten, bitte versuche es erneut."

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/r1/c$p;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->w0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setVisibility(I)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p3, p1, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    const p4, 0x7f12009f

    invoke-virtual {p1, p4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->s0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->t0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->u0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 8
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p3, p1, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    const p4, 0x7f12000a

    invoke-virtual {p1, p4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->x0:Landroid/content/SharedPreferences;

    const-string p3, "AvailableECUs"

    const-string p4, ""

    invoke-interface {p1, p3, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 10
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/r1/c;->T1(Lcom/e39/ak/e39ibus/app/r1/c;)V

    .line 12
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->u0:Landroid/widget/Button;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->s0:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->t0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 15
    :cond_2
    new-instance p1, Lcom/e39/ak/e39ibus/app/i1;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p4, p3, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {p3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p3

    invoke-direct {p1, p4, p3}, Lcom/e39/ak/e39ibus/app/i1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->s0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->t0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$p;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->u0:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

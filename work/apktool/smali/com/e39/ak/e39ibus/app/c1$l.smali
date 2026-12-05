.class Lcom/e39/ak/e39ibus/app/c1$l;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$l;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$l;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/c1;->U1(Lcom/e39/ak/e39ibus/app/c1;)Landroid/widget/Spinner;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/c1$l;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/c1;->U1(Lcom/e39/ak/e39ibus/app/c1;)Landroid/widget/Spinner;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 3
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/e39/ak/e39ibus/app/c1$l$a;

    invoke-direct {v0, p0, p1}, Lcom/e39/ak/e39ibus/app/c1$l$a;-><init>(Lcom/e39/ak/e39ibus/app/c1$l;I)V

    const-wide/16 v1, 0x64

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

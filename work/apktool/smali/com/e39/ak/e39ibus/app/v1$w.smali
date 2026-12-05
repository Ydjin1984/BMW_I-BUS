.class Lcom/e39/ak/e39ibus/app/v1$w;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$w;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$w;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v0, p1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    const/16 v1, 0x63

    if-ge v0, v1, :cond_0

    .line 2
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    iget v1, p1, Lcom/e39/ak/e39ibus/app/v1;->R0:I

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/v1;->V1(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$w;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v0, p1, Lcom/e39/ak/e39ibus/app/v1;->R0:I

    iget v1, p1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/v1;->W1(II)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$w;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v0, p1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    .line 5
    invoke-static {}, Lcom/e39/ak/e39ibus/app/v1;->f2()V

    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    const v1, 0x7f1202e7

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/v1$y;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$y;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$y;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->clear()V

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1$y;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    if-gt v0, v1, :cond_0

    .line 3
    invoke-static {}, Lcom/e39/ak/e39ibus/app/v1;->f2()V

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1$y;->b:Lcom/e39/ak/e39ibus/app/v1;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Lcom/e39/ak/e39ibus/app/v1;->W1(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 5
    :cond_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->I0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$y;->b:Lcom/e39/ak/e39ibus/app/v1;

    iput p1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    return p1
.end method

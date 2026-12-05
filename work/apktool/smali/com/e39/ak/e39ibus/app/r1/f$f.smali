.class Lcom/e39/ak/e39ibus/app/r1/f$f;
.super Ljava/lang/Object;
.source "ServiceInfoFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/f;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/TextView;

.field final synthetic c:I

.field final synthetic d:Lcom/e39/ak/e39ibus/app/r1/f;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/f;Landroid/widget/TextView;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$f;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/f$f;->b:Landroid/widget/TextView;

    iput p3, p0, Lcom/e39/ak/e39ibus/app/r1/f$f;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->i0()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$f;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/f$f;->b:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/e39/ak/e39ibus/app/r1/f;->p0:[Landroid/widget/TextView;

    iget v2, p0, Lcom/e39/ak/e39ibus/app/r1/f$f;->c:I

    aget-object v1, v1, v2

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/r1/f;->Y1(Landroid/widget/TextView;Landroid/widget/TextView;)V

    :cond_0
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/r1/f$e;
.super Ljava/lang/Object;
.source "ServiceInfoFragment.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/f;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Landroid/widget/TextView;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/r1/f;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/f;ILandroid/widget/TextView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$e;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/r1/f$e;->b:I

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/f$e;->c:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$e;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/r1/f;->p0:[Landroid/widget/TextView;

    iget v1, p0, Lcom/e39/ak/e39ibus/app/r1/f$e;->b:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/f$e;->c:Landroid/widget/TextView;

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/r1/f;->T1(Landroid/widget/TextView;Landroid/widget/TextView;)V

    const/4 p1, 0x1

    return p1
.end method

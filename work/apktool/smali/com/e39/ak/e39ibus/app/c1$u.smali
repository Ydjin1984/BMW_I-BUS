.class Lcom/e39/ak/e39ibus/app/c1$u;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->a2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$u;->b:Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$u;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->n1:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/b1/f;->l(Z)V

    .line 2
    sget p1, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$u;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    const v1, 0x7f1200f8

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 4
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$u;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b1/f;->m()V

    :goto_1
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/n1$a;
.super Ljava/lang/Object;
.source "HeightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/n1;->W1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/n1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/n1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$a;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$a;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$a;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$a;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4
    :goto_0
    invoke-static {v0, p1, p2}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$a;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p1, v0, v1, v1}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    return-void
.end method

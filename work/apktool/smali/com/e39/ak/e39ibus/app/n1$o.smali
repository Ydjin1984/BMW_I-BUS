.class Lcom/e39/ak/e39ibus/app/n1$o;
.super Ljava/lang/Object;
.source "HeightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/n1;->X1(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Landroid/widget/EditText;

.field final synthetic d:Landroid/widget/EditText;

.field final synthetic e:Landroid/app/AlertDialog$Builder;

.field final synthetic f:Landroid/widget/LinearLayout;

.field final synthetic g:Landroid/widget/TextView;

.field final synthetic h:Landroid/widget/TextView;

.field final synthetic i:Lcom/e39/ak/e39ibus/app/n1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/n1;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/app/AlertDialog$Builder;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->b:I

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/n1$o;->e:Landroid/app/AlertDialog$Builder;

    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/n1$o;->f:Landroid/widget/LinearLayout;

    iput-object p7, p0, Lcom/e39/ak/e39ibus/app/n1$o;->g:Landroid/widget/TextView;

    iput-object p8, p0, Lcom/e39/ak/e39ibus/app/n1$o;->h:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1
    iget p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->b:I

    const/16 p2, 0x8

    const/4 v0, 0x0

    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_2

    .line 2
    :sswitch_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->e:Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->f:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->h:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->f:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    if-nez v0, :cond_3

    .line 7
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    .line 9
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->r0:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_2

    .line 10
    :sswitch_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->e:Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/n1;->l0:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->f:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->g:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->f:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-boolean p2, p1, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    if-nez p2, :cond_3

    .line 15
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 16
    :sswitch_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->m0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->n0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    if-nez v0, :cond_3

    .line 19
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/n1;->z0:Z

    .line 22
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->r0:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_2

    .line 23
    :sswitch_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-gt p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 25
    :goto_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {p1, p2, v2}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 26
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p2, p1, v0, v1}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto/16 :goto_2

    .line 27
    :sswitch_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-gt p1, p2, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 29
    :goto_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {p1, p2, v2}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 30
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p2, p1, v1, v0}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    goto :goto_2

    .line 31
    :sswitch_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->d:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-gt p1, p2, :cond_2

    const/4 v0, 0x1

    .line 34
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/2addr p2, v2

    invoke-static {v0, p1, p2}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 35
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$o;->i:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p1, v0, v1, v1}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    :cond_3
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09018e -> :sswitch_5
        0x7f09018f -> :sswitch_4
        0x7f090190 -> :sswitch_3
        0x7f090425 -> :sswitch_2
        0x7f090426 -> :sswitch_1
        0x7f090429 -> :sswitch_0
    .end sparse-switch
.end method

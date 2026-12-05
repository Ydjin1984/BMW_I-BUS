.class Lcom/e39/ak/e39ibus/app/n1$k;
.super Ljava/lang/Object;
.source "HeightControl.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/n1;->e2(Landroid/view/View;)V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget p1, p1, Lcom/e39/ak/e39ibus/app/n1;->B0:F

    const/high16 v0, -0x40800000    # -1.0f

    const/4 v1, 0x0

    const/4 v2, 0x1

    cmpl-float v3, p1, v0

    if-eqz v3, :cond_1

    .line 2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    add-float/2addr v3, v4

    cmpl-float p1, p1, v3

    if-lez p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-boolean v3, p1, Lcom/e39/ak/e39ibus/app/n1;->C0:Z

    if-nez v3, :cond_1

    .line 4
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/2addr p1, v3

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v2, p1, v3}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p1, v2, v2, v2}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iput-boolean v2, p1, Lcom/e39/ak/e39ibus/app/n1;->C0:Z

    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget v5, v3, Lcom/e39/ak/e39ibus/app/n1;->B0:F

    add-float/2addr v5, v4

    cmpl-float p1, p1, v5

    if-lez p1, :cond_1

    .line 8
    iget-boolean p1, v3, Lcom/e39/ak/e39ibus/app/n1;->C0:Z

    if-nez p1, :cond_1

    .line 9
    iget-object p1, v3, Lcom/e39/ak/e39ibus/app/n1;->p0:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr p1, v3

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/n1;->q0:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/n1;->u0:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v1, p1, v3}, Lcom/e39/ak/e39ibus/app/o1;->F(ZII)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p1, v1, v2, v2}, Lcom/e39/ak/e39ibus/app/n1;->Z1(ZZZ)V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iput-boolean v2, p1, Lcom/e39/ak/e39ibus/app/n1;->C0:Z

    .line 12
    :cond_1
    :goto_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_2

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/n1;->C0:Z

    .line 14
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p1, Lcom/e39/ak/e39ibus/app/n1;->B0:F

    goto :goto_1

    .line 16
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n1$k;->b:Lcom/e39/ak/e39ibus/app/n1;

    iput v0, p1, Lcom/e39/ak/e39ibus/app/n1;->B0:F

    :goto_1
    return v2
.end method

.class Lcom/e39/ak/e39ibus/app/v1$c0;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->W0:Ljava/lang/String;

    const-wide p4, 0x2d5edca438230125L    # 3.7875964325075913E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget p4, p2, Lcom/e39/ak/e39ibus/app/v1;->V0:I

    if-ne p4, p3, :cond_1

    array-length p4, p1

    const/4 p5, 0x2

    if-ne p4, p5, :cond_1

    .line 3
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/v1;->q2(I)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->P0:Landroid/widget/EditText;

    sget-object p2, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    aget p2, p2, p3

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    const p4, 0x7f1200aa

    invoke-virtual {p1, p4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {p1, p3}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {p1, p3}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f060036

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 8
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    const-wide p4, 0x2d5edca638230125L    # 3.787600177848675E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/e39/ak/e39ibus/app/v1;->W0:Ljava/lang/String;

    goto :goto_0

    .line 9
    :cond_1
    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 10
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p4

    const p5, 0x7f060033

    invoke-virtual {p4, p5}, Landroid/content/res/Resources;->getColor(I)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 11
    :cond_2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p5, p5, Lcom/e39/ak/e39ibus/app/v1;->W0:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5edca138230125L    # 3.7875908144959657E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    iput-object p4, p2, Lcom/e39/ak/e39ibus/app/v1;->W0:Ljava/lang/String;

    .line 12
    array-length p1, p1

    const/4 p2, 0x1

    if-le p1, p2, :cond_3

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/v1;->g2()V

    .line 14
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$c0;->b:Lcom/e39/ak/e39ibus/app/v1;

    iput p3, p1, Lcom/e39/ak/e39ibus/app/v1;->V0:I

    return-void
.end method

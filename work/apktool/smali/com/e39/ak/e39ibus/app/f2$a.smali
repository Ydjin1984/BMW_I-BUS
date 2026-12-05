.class Lcom/e39/ak/e39ibus/app/f2$a;
.super Ljava/lang/Object;
.source "MyAdapterSpinnerLight.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f2;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/f2$c;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/f2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f2;Lcom/e39/ak/e39ibus/app/f2$c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$a;->c:Lcom/e39/ak/e39ibus/app/f2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/f2$a;->b:Lcom/e39/ak/e39ibus/app/f2$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$a;->b:Lcom/e39/ak/e39ibus/app/f2$c;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/f2$c;->a(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$a;->b:Lcom/e39/ak/e39ibus/app/f2$c;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f2$a;->b:Lcom/e39/ak/e39ibus/app/f2$c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_0
    return-void
.end method

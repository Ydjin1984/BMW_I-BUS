.class Lcom/e39/ak/e39ibus/app/r1/g$c;
.super Ljava/lang/Object;
.source "VehicleInfoFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/g;->U1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/Spinner;

.field final synthetic c:[I

.field final synthetic d:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;Landroid/widget/Spinner;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->d:Lcom/e39/ak/e39ibus/app/r1/g;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->b:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->c:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->b:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    const/4 p2, 0x6

    if-nez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->c:[I

    const/16 p4, 0x10

    aput p4, p1, p2

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->c:[I

    const/4 p4, 0x0

    aput p4, p1, p2

    :goto_0
    if-nez p3, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x1

    if-ne p3, p1, :cond_2

    .line 4
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->c:[I

    aget p4, p3, p2

    add-int/2addr p4, p1

    aput p4, p3, p2

    goto :goto_1

    .line 5
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$c;->c:[I

    aget p3, p1, p2

    add-int/lit8 p3, p3, 0xf

    aput p3, p1, p2

    :goto_1
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

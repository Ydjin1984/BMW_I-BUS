.class Lcom/e39/ak/e39ibus/app/r1/g$m;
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
.field final synthetic b:[I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$m;->c:Lcom/e39/ak/e39ibus/app/r1/g;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g$m;->b:[I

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

    const/4 p1, 0x6

    const/4 p2, 0x5

    if-eqz p3, :cond_0

    .line 1
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/g$m;->b:[I

    aget p4, p3, p2

    and-int/lit8 p4, p4, -0x41

    aput p4, p3, p2

    .line 2
    aget p2, p3, p1

    and-int/lit8 p2, p2, -0x11

    aput p2, p3, p1

    goto :goto_0

    .line 3
    :cond_0
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/g$m;->b:[I

    aget p4, p3, p2

    or-int/lit8 p4, p4, 0x40

    aput p4, p3, p2

    .line 4
    aget p2, p3, p1

    or-int/lit8 p2, p2, 0x10

    aput p2, p3, p1

    :goto_0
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

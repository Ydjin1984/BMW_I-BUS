.class Lcom/e39/ak/e39ibus/app/r1/g$l;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$l;->c:Lcom/e39/ak/e39ibus/app/r1/g;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g$l;->b:[I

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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$l;->b:[I

    sget p2, Lcom/e39/ak/e39ibus/app/o1;->D0:I

    const/4 p4, 0x4

    aput p2, p1, p4

    packed-switch p3, :pswitch_data_0

    goto :goto_0

    .line 2
    :pswitch_0
    aget p2, p1, p4

    add-int/lit8 p2, p2, 0xa

    aput p2, p1, p4

    goto :goto_0

    .line 3
    :pswitch_1
    aget p2, p1, p4

    add-int/lit8 p2, p2, 0x9

    aput p2, p1, p4

    goto :goto_0

    .line 4
    :pswitch_2
    aget p2, p1, p4

    add-int/lit8 p2, p2, 0x6

    aput p2, p1, p4

    goto :goto_0

    .line 5
    :pswitch_3
    aget p2, p1, p4

    add-int/2addr p2, p4

    aput p2, p1, p4

    goto :goto_0

    .line 6
    :pswitch_4
    aget p2, p1, p4

    add-int/lit8 p2, p2, 0x3

    aput p2, p1, p4

    goto :goto_0

    .line 7
    :pswitch_5
    aget p2, p1, p4

    add-int/lit8 p2, p2, 0x2

    aput p2, p1, p4

    goto :goto_0

    .line 8
    :pswitch_6
    aget p2, p1, p4

    add-int/lit8 p2, p2, 0x1

    aput p2, p1, p4

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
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

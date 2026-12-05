.class Lcom/e39/ak/e39ibus/app/f2$b;
.super Ljava/lang/Object;
.source "MyAdapterSpinnerLight.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f2;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/e39/ak/e39ibus/app/f2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f2;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$b;->b:Lcom/e39/ak/e39ibus/app/f2;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/f2$b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f2$b;->b:Lcom/e39/ak/e39ibus/app/f2;

    iget-boolean p1, p1, Lcom/e39/ak/e39ibus/app/f2;->b:Z

    if-eqz p1, :cond_0

    .line 3
    iget p1, p0, Lcom/e39/ak/e39ibus/app/f2$b;->a:I

    const-string v0, "E46"

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 4
    :pswitch_0
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->E0:Z

    goto/16 :goto_0

    .line 5
    :pswitch_1
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->D0:Z

    goto :goto_0

    .line 6
    :pswitch_2
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->C0:Z

    goto :goto_0

    .line 7
    :pswitch_3
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->B0:Z

    goto :goto_0

    .line 8
    :pswitch_4
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->A0:Z

    goto :goto_0

    .line 9
    :pswitch_5
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->z0:Z

    goto :goto_0

    .line 10
    :pswitch_6
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->y0:Z

    goto :goto_0

    .line 11
    :pswitch_7
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->x0:Z

    goto :goto_0

    .line 12
    :pswitch_8
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->w0:Z

    goto :goto_0

    .line 13
    :pswitch_9
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    .line 14
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 15
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    goto :goto_0

    .line 16
    :pswitch_a
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    .line 17
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 18
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    goto :goto_0

    .line 19
    :pswitch_b
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->t0:Z

    goto :goto_0

    .line 20
    :pswitch_c
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->s0:Z

    goto :goto_0

    .line 21
    :pswitch_d
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->r0:Z

    goto :goto_0

    .line 22
    :pswitch_e
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->q0:Z

    goto :goto_0

    .line 23
    :pswitch_f
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->p0:Z

    goto :goto_0

    .line 24
    :pswitch_10
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->o0:Z

    goto :goto_0

    .line 25
    :pswitch_11
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->n0:Z

    goto :goto_0

    .line 26
    :pswitch_12
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->m0:Z

    goto :goto_0

    .line 27
    :pswitch_13
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->l0:Z

    goto :goto_0

    .line 28
    :pswitch_14
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->k0:Z

    goto :goto_0

    .line 29
    :pswitch_15
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->j0:Z

    goto :goto_0

    .line 30
    :pswitch_16
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/v1;->i0:Z

    :cond_0
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

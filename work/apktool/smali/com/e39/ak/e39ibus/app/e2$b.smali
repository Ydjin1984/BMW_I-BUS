.class Lcom/e39/ak/e39ibus/app/e2$b;
.super Ljava/lang/Object;
.source "MyAdapterSpinner.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/e2;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/e39/ak/e39ibus/app/e2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/e2;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/e2$b;->b:Lcom/e39/ak/e39ibus/app/e2;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/e2$b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/e2$b;->b:Lcom/e39/ak/e39ibus/app/e2;

    iget-boolean p1, p1, Lcom/e39/ak/e39ibus/app/e2;->b:Z

    if-eqz p1, :cond_a

    .line 3
    iget p1, p0, Lcom/e39/ak/e39ibus/app/e2$b;->a:I

    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    if-eqz p2, :cond_0

    .line 4
    sget p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    or-int/2addr p1, v1

    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    goto/16 :goto_0

    .line 5
    :cond_0
    sget p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    and-int/lit8 p1, p1, -0x3

    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    goto/16 :goto_0

    :pswitch_1
    if-eqz p2, :cond_1

    .line 6
    sget p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    or-int/2addr p1, v0

    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    goto :goto_0

    .line 7
    :cond_1
    sget p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    and-int/lit8 p1, p1, -0x2

    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    goto :goto_0

    :pswitch_2
    if-eqz p2, :cond_2

    const/16 p1, 0x10

    .line 8
    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    goto :goto_0

    .line 9
    :cond_2
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    goto :goto_0

    :pswitch_3
    if-eqz p2, :cond_3

    const/16 p1, 0x80

    .line 10
    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->g:I

    goto :goto_0

    .line 11
    :cond_3
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->g:I

    goto :goto_0

    :pswitch_4
    if-eqz p2, :cond_4

    .line 12
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->f:I

    goto :goto_0

    .line 13
    :cond_4
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->f:I

    goto :goto_0

    :pswitch_5
    if-eqz p2, :cond_5

    const/16 p1, 0x40

    .line 14
    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    goto :goto_0

    .line 15
    :cond_5
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    goto :goto_0

    :pswitch_6
    if-eqz p2, :cond_6

    const/16 p1, 0x20

    .line 16
    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->d:I

    goto :goto_0

    .line 17
    :cond_6
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->d:I

    goto :goto_0

    :pswitch_7
    if-eqz p2, :cond_7

    const/16 p1, 0x8

    .line 18
    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->c:I

    goto :goto_0

    .line 19
    :cond_7
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->c:I

    goto :goto_0

    :pswitch_8
    if-eqz p2, :cond_8

    .line 20
    sput v1, Lcom/e39/ak/e39ibus/app/b1/c$e;->b:I

    goto :goto_0

    .line 21
    :cond_8
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->b:I

    goto :goto_0

    :pswitch_9
    if-eqz p2, :cond_9

    const/4 p1, 0x4

    .line 22
    sput p1, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    goto :goto_0

    .line 23
    :cond_9
    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    :cond_a
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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

.class public Lcom/e39/ak/e39ibus/app/e2;
.super Landroid/widget/ArrayAdapter;
.source "MyAdapterSpinner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/e2$c;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/e39/ak/e39ibus/app/w2;",
        ">;"
    }
.end annotation


# instance fields
.field b:Z

.field private c:Landroid/content/Context;

.field private d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/e39/ak/e39ibus/app/w2;",
            ">;"
        }
    .end annotation
.end field

.field private e:Lcom/e39/ak/e39ibus/app/e2;

.field private f:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Lcom/e39/ak/e39ibus/app/w2;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const/4 p2, 0x0

    .line 2
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/e2;->b:Z

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/e2;->f:Z

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/e2;->c:Landroid/content/Context;

    .line 5
    check-cast p3, Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/e2;->d:Ljava/util/ArrayList;

    .line 6
    iput-object p0, p0, Lcom/e39/ak/e39ibus/app/e2;->e:Lcom/e39/ak/e39ibus/app/e2;

    return-void
.end method


# virtual methods
.method public a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/e2;->c:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00dd

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 3
    new-instance p3, Lcom/e39/ak/e39ibus/app/e2$c;

    invoke-direct {p3, p0, v0}, Lcom/e39/ak/e39ibus/app/e2$c;-><init>(Lcom/e39/ak/e39ibus/app/e2;Lcom/e39/ak/e39ibus/app/e2$a;)V

    const v0, 0x7f090466

    .line 4
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5
    invoke-static {p3, v0}, Lcom/e39/ak/e39ibus/app/e2$c;->b(Lcom/e39/ak/e39ibus/app/e2$c;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f090146

    .line 6
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 7
    invoke-static {p3, v0}, Lcom/e39/ak/e39ibus/app/e2$c;->d(Lcom/e39/ak/e39ibus/app/e2$c;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    .line 8
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/e2$c;

    .line 10
    :goto_0
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->a(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e2;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/e39/ak/e39ibus/app/w2;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/w2;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/e2;->f:Z

    const/4 v1, 0x0

    .line 12
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/e2;->f:Z

    .line 13
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v3, "E46"

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x9

    if-eq p1, v2, :cond_1

    const/16 v2, 0xa

    if-ne p1, v2, :cond_2

    .line 14
    :cond_1
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    :cond_2
    packed-switch p1, :pswitch_data_0

    goto/16 :goto_b

    .line 15
    :pswitch_0
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    const/4 v3, 0x2

    invoke-static {v2, v0, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v2

    if-eqz v2, :cond_3

    .line 16
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_1

    .line 17
    :cond_3
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 18
    :goto_1
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_b

    .line 19
    :pswitch_1
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->i:I

    const/4 v3, 0x3

    invoke-static {v2, v0, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v2

    if-eqz v2, :cond_4

    .line 20
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_2

    .line 21
    :cond_4
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 22
    :goto_2
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_b

    .line 23
    :pswitch_2
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    if-eqz v2, :cond_5

    .line 24
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_3

    .line 25
    :cond_5
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 26
    :goto_3
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_b

    .line 27
    :pswitch_3
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->g:I

    if-eqz v2, :cond_6

    .line 28
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_4

    .line 29
    :cond_6
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 30
    :goto_4
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_b

    .line 31
    :pswitch_4
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->f:I

    if-eqz v2, :cond_7

    .line 32
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_5

    .line 33
    :cond_7
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 34
    :goto_5
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_b

    .line 35
    :pswitch_5
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    if-eqz v2, :cond_8

    .line 36
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_6

    .line 37
    :cond_8
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 38
    :goto_6
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_b

    .line 39
    :pswitch_6
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->d:I

    if-eqz v2, :cond_9

    .line 40
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_7

    .line 41
    :cond_9
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 42
    :goto_7
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_b

    .line 43
    :pswitch_7
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->c:I

    if-eqz v2, :cond_a

    .line 44
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_8

    .line 45
    :cond_a
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 46
    :goto_8
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_b

    .line 47
    :pswitch_8
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->b:I

    if-eqz v2, :cond_b

    .line 48
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_9

    .line 49
    :cond_b
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 50
    :goto_9
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_b

    .line 51
    :pswitch_9
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    if-eqz v2, :cond_c

    .line 52
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_a

    .line 53
    :cond_c
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 54
    :goto_a
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_b

    .line 55
    :pswitch_a
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 56
    :goto_b
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->a(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 57
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    if-eqz p1, :cond_d

    .line 58
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->a(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/e2$a;

    invoke-direct {v1, p0, p3}, Lcom/e39/ak/e39ibus/app/e2$a;-><init>(Lcom/e39/ak/e39ibus/app/e2;Lcom/e39/ak/e39ibus/app/e2$c;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/e2$c;->c(Lcom/e39/ak/e39ibus/app/e2$c;)Landroid/widget/CheckBox;

    move-result-object p3

    new-instance v0, Lcom/e39/ak/e39ibus/app/e2$b;

    invoke-direct {v0, p0, p1}, Lcom/e39/ak/e39ibus/app/e2$b;-><init>(Lcom/e39/ak/e39ibus/app/e2;I)V

    invoke-virtual {p3, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_d
    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/e2;->b:Z

    .line 2
    invoke-virtual {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/e2;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/e2;->b:Z

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/e2;->b:Z

    .line 2
    invoke-virtual {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/e2;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/e2;->b:Z

    return-object p1
.end method

.class public Lcom/e39/ak/e39ibus/app/f2;
.super Landroid/widget/ArrayAdapter;
.source "MyAdapterSpinnerLight.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/f2$c;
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

.field private e:Lcom/e39/ak/e39ibus/app/f2;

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
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/f2;->b:Z

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/f2;->f:Z

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f2;->c:Landroid/content/Context;

    .line 5
    check-cast p3, Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/f2;->d:Ljava/util/ArrayList;

    .line 6
    iput-object p0, p0, Lcom/e39/ak/e39ibus/app/f2;->e:Lcom/e39/ak/e39ibus/app/f2;

    return-void
.end method


# virtual methods
.method public a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_1

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f2;->c:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c00de

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 3
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f120255

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Dark"

    invoke-interface {p3, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "Light"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 4
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p3

    const v1, 0x7f06006c

    invoke-static {p3, v1}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 5
    :cond_0
    new-instance p3, Lcom/e39/ak/e39ibus/app/f2$c;

    invoke-direct {p3, p0, v0}, Lcom/e39/ak/e39ibus/app/f2$c;-><init>(Lcom/e39/ak/e39ibus/app/f2;Lcom/e39/ak/e39ibus/app/f2$a;)V

    const v0, 0x7f090466

    .line 6
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 7
    invoke-static {p3, v0}, Lcom/e39/ak/e39ibus/app/f2$c;->b(Lcom/e39/ak/e39ibus/app/f2$c;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f090146

    .line 8
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 9
    invoke-static {p3, v0}, Lcom/e39/ak/e39ibus/app/f2$c;->d(Lcom/e39/ak/e39ibus/app/f2$c;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    .line 10
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 11
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/f2$c;

    .line 12
    :goto_0
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->a(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f2;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/e39/ak/e39ibus/app/w2;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/w2;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/f2;->f:Z

    const/4 v1, 0x0

    .line 14
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/f2;->f:Z

    .line 15
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-string v3, "E46"

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x10

    if-eq p1, v2, :cond_2

    const/16 v2, 0x14

    if-eq p1, v2, :cond_2

    const/16 v2, 0x15

    if-ne p1, v2, :cond_3

    .line 16
    :cond_2
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    :cond_3
    packed-switch p1, :pswitch_data_0

    goto/16 :goto_18

    .line 17
    :pswitch_0
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->E0:Z

    if-eqz v2, :cond_4

    .line 18
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_1

    .line 19
    :cond_4
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 20
    :goto_1
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 21
    :pswitch_1
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->D0:Z

    if-eqz v2, :cond_5

    .line 22
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_2

    .line 23
    :cond_5
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 24
    :goto_2
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 25
    :pswitch_2
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->C0:Z

    if-eqz v2, :cond_6

    .line 26
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_3

    .line 27
    :cond_6
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 28
    :goto_3
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 29
    :pswitch_3
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->B0:Z

    if-eqz v2, :cond_7

    .line 30
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_4

    .line 31
    :cond_7
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 32
    :goto_4
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 33
    :pswitch_4
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->A0:Z

    if-eqz v2, :cond_8

    .line 34
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_5

    .line 35
    :cond_8
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 36
    :goto_5
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 37
    :pswitch_5
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->z0:Z

    if-eqz v2, :cond_9

    .line 38
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_6

    .line 39
    :cond_9
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 40
    :goto_6
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 41
    :pswitch_6
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->y0:Z

    if-eqz v2, :cond_a

    .line 42
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_7

    .line 43
    :cond_a
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 44
    :goto_7
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 45
    :pswitch_7
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->x0:Z

    if-eqz v2, :cond_b

    .line 46
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_8

    .line 47
    :cond_b
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 48
    :goto_8
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 49
    :pswitch_8
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->w0:Z

    if-eqz v2, :cond_c

    .line 50
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_9

    .line 51
    :cond_c
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 52
    :goto_9
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 53
    :pswitch_9
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->v0:Z

    if-eqz v2, :cond_d

    .line 54
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_a

    .line 55
    :cond_d
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 56
    :goto_a
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 57
    :pswitch_a
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->u0:Z

    if-eqz v2, :cond_e

    .line 58
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_b

    .line 59
    :cond_e
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 60
    :goto_b
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 61
    :pswitch_b
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->t0:Z

    if-eqz v2, :cond_f

    .line 62
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_c

    .line 63
    :cond_f
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 64
    :goto_c
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 65
    :pswitch_c
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->s0:Z

    if-eqz v2, :cond_10

    .line 66
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_d

    .line 67
    :cond_10
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 68
    :goto_d
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 69
    :pswitch_d
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->r0:Z

    if-eqz v2, :cond_11

    .line 70
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_e

    .line 71
    :cond_11
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 72
    :goto_e
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 73
    :pswitch_e
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->q0:Z

    if-eqz v2, :cond_12

    .line 74
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_f

    .line 75
    :cond_12
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 76
    :goto_f
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 77
    :pswitch_f
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->p0:Z

    if-eqz v2, :cond_13

    .line 78
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_10

    .line 79
    :cond_13
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 80
    :goto_10
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 81
    :pswitch_10
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->o0:Z

    if-eqz v2, :cond_14

    .line 82
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_11

    .line 83
    :cond_14
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 84
    :goto_11
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 85
    :pswitch_11
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->n0:Z

    if-eqz v2, :cond_15

    .line 86
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_12

    .line 87
    :cond_15
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 88
    :goto_12
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 89
    :pswitch_12
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->m0:Z

    if-eqz v2, :cond_16

    .line 90
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_13

    .line 91
    :cond_16
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 92
    :goto_13
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto/16 :goto_18

    .line 93
    :pswitch_13
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->l0:Z

    if-eqz v2, :cond_17

    .line 94
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_14

    .line 95
    :cond_17
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 96
    :goto_14
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_18

    .line 97
    :pswitch_14
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->k0:Z

    if-eqz v2, :cond_18

    .line 98
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_15

    .line 99
    :cond_18
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 100
    :goto_15
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_18

    .line 101
    :pswitch_15
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->j0:Z

    if-eqz v2, :cond_19

    .line 102
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_16

    .line 103
    :cond_19
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 104
    :goto_16
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_18

    .line 105
    :pswitch_16
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->i0:Z

    if-eqz v2, :cond_1a

    .line 106
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_17

    .line 107
    :cond_1a
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 108
    :goto_17
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_18

    .line 109
    :pswitch_17
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 110
    :goto_18
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->a(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 111
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    if-eqz p1, :cond_1b

    .line 112
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->a(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/f2$a;

    invoke-direct {v1, p0, p3}, Lcom/e39/ak/e39ibus/app/f2$a;-><init>(Lcom/e39/ak/e39ibus/app/f2;Lcom/e39/ak/e39ibus/app/f2$c;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    invoke-static {p3}, Lcom/e39/ak/e39ibus/app/f2$c;->c(Lcom/e39/ak/e39ibus/app/f2$c;)Landroid/widget/CheckBox;

    move-result-object p3

    new-instance v0, Lcom/e39/ak/e39ibus/app/f2$b;

    invoke-direct {v0, p0, p1}, Lcom/e39/ak/e39ibus/app/f2$b;-><init>(Lcom/e39/ak/e39ibus/app/f2;I)V

    invoke-virtual {p3, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_1b
    return-object p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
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

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/f2;->b:Z

    .line 2
    invoke-virtual {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/f2;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/f2;->b:Z

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/f2;->b:Z

    .line 2
    invoke-virtual {p0, p1, p2, p3}, Lcom/e39/ak/e39ibus/app/f2;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    .line 3
    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/f2;->b:Z

    return-object p1
.end method

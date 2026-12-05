.class public Lcom/e39/ak/e39ibus/app/e1;
.super Landroid/widget/Toast;
.source "CustomToast.java"


# instance fields
.field a:Landroid/content/Context;

.field b:Lf/a/a/a/c;

.field c:Lcom/e39/ak/e39ibus/app/e1;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    return-void
.end method

.method static synthetic b(Ljava/lang/String;Landroid/widget/Toast;)V
    .locals 1

    .line 1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BadTokenException, Text "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CustomToast"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/e1;->c:Lcom/e39/ak/e39ibus/app/e1;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    :cond_0
    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v2, 0x7f1202b0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v1, 0x7f1200cb

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    sget v0, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/o1;->C(IZ)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v1, 0x7f1200ca

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    sget v0, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/o1;->C(IZ)V

    .line 6
    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_2

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1$a;

    invoke-direct {v0, p0, p1}, Lcom/e39/ak/e39ibus/app/e1$a;-><init>(Lcom/e39/ak/e39ibus/app/e1;Ljava/lang/String;)V

    .line 8
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_1

    .line 9
    :cond_2
    :try_start_0
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/e1;->c:Lcom/e39/ak/e39ibus/app/e1;

    .line 10
    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public d(Ljava/lang/String;)V
    .locals 10

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    if-eqz v0, :cond_9

    const v1, 0x7f0c002d

    const/4 v2, 0x0

    .line 2
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090466

    .line 3
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f0600e4

    invoke-static {v2, v3}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v4, 0x7f120255

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Dark"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 6
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x4

    const/4 v8, 0x1

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v3, "White"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    goto :goto_1

    :sswitch_1
    const-string v3, "Light"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :sswitch_2
    const-string v3, "Green"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto :goto_1

    :sswitch_3
    const-string v3, "Blue"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_1

    :sswitch_4
    const-string v3, "Red"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_1

    :sswitch_5
    const-string v3, "Yellow"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x6

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v2, -0x1

    :goto_1
    packed-switch v2, :pswitch_data_0

    goto :goto_2

    .line 7
    :pswitch_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f0801de

    invoke-static {v2, v3}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 8
    :pswitch_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f0801dd

    invoke-static {v2, v3}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 9
    :pswitch_2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f0801dc

    invoke-static {v2, v3}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 10
    :pswitch_3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f0801da

    invoke-static {v2, v3}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 11
    :pswitch_4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f0801d9

    invoke-static {v2, v3}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 12
    :pswitch_5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f0801db

    invoke-static {v2, v3}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 13
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const v3, 0x7f060022

    invoke-static {v2, v3}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 14
    :goto_2
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 15
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->o0:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v9, 0x0

    sparse-switch v3, :sswitch_data_1

    goto :goto_3

    :sswitch_6
    const-string v3, "small"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v4, 0x1

    goto :goto_3

    :sswitch_7
    const-string v3, "big"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v4, 0x3

    goto :goto_3

    :sswitch_8
    const-string v3, "medium"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v4, 0x2

    goto :goto_3

    :sswitch_9
    const-string v3, "very small"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v4, 0x0

    goto :goto_3

    :sswitch_a
    const-string v3, "very big"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v4, 0x4

    :cond_1
    :goto_3
    const/16 v2, 0x14

    const/16 v3, 0x10

    if-eqz v4, :cond_6

    if-eq v4, v8, :cond_5

    if-eq v4, v6, :cond_4

    if-eq v4, v5, :cond_3

    if-eq v4, v7, :cond_2

    goto :goto_4

    :cond_2
    const/16 v4, 0x1c

    goto :goto_5

    :cond_3
    const/16 v4, 0x18

    goto :goto_5

    :cond_4
    :goto_4
    const/16 v4, 0x14

    goto :goto_5

    :cond_5
    const/16 v4, 0x10

    goto :goto_5

    :cond_6
    const/16 v4, 0xc

    :goto_5
    int-to-float v5, v4

    .line 16
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, 0x7f090263

    .line 17
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    add-int/2addr v4, v2

    .line 18
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 19
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setMaxWidth(I)V

    .line 20
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x19

    const/16 v4, 0x96

    if-ne v1, v2, :cond_8

    .line 21
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->b:Lf/a/a/a/c;

    if-nez v1, :cond_7

    .line 22
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    const-string v2, ""

    invoke-static {v1, v2, v8}, Lf/a/a/a/c;->a(Landroid/content/Context;Ljava/lang/CharSequence;I)Lf/a/a/a/c;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->b:Lf/a/a/a/c;

    .line 23
    :cond_7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->b:Lf/a/a/a/c;

    invoke-virtual {v1, v0}, Lf/a/a/a/c;->setView(Landroid/view/View;)V

    .line 24
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->b:Lf/a/a/a/c;

    invoke-virtual {v1, v3, v9, v4}, Lf/a/a/a/c;->setGravity(III)V

    .line 25
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1;->b:Lf/a/a/a/c;

    new-instance v2, Lcom/e39/ak/e39ibus/app/a;

    invoke-direct {v2, p1}, Lcom/e39/ak/e39ibus/app/a;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lf/a/a/a/c;->b(Lf/a/a/a/a;)Lf/a/a/a/c;

    move-result-object p1

    .line 26
    invoke-virtual {p1, v0}, Lf/a/a/a/c;->setView(Landroid/view/View;)V

    .line 27
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/e1;->b:Lf/a/a/a/c;

    invoke-virtual {p1}, Lf/a/a/a/c;->show()V

    goto :goto_6

    .line 28
    :cond_8
    invoke-virtual {p0, v3, v9, v4}, Landroid/widget/Toast;->setGravity(III)V

    .line 29
    invoke-virtual {p0, v8}, Landroid/widget/Toast;->setDuration(I)V

    .line 30
    invoke-virtual {p0, v0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 31
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    .line 32
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_9
    :goto_6
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x625eaf6c -> :sswitch_5
        0x14071 -> :sswitch_4
        0x1fa47a -> :sswitch_3
        0x41ddee3 -> :sswitch_2
        0x46044f6 -> :sswitch_1
        0x4fadc09 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x761e54ea -> :sswitch_a
        -0x66eb6a63 -> :sswitch_9
        -0x4041708b -> :sswitch_8
        0x17d00 -> :sswitch_7
        0x6879507 -> :sswitch_6
    .end sparse-switch
.end method

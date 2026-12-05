.class public Lcom/e39/ak/e39ibus/app/a3;
.super Ljava/lang/Object;
.source "ThemeColors.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(Landroid/content/SharedPreferences;Landroid/content/Context;I)I
    .locals 5

    const v0, 0x7f120255

    .line 1
    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Dark"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p2, "White"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_1
    const-string p2, "Light"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_2
    const-string p2, "Green"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_4
    const-string p2, "Blue"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_5
    const-string p2, "Red"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x1

    goto :goto_0

    :sswitch_6
    const-string p2, "Yellow"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x0

    :goto_0
    const p1, 0x7f0801f0

    const p2, 0x7f0801d7

    const v0, 0x7f060035

    const v4, 0x7f0600e4

    packed-switch v3, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const p2, 0x7f0801dd

    const p1, 0x7f0801f6

    goto :goto_1

    :pswitch_1
    const p2, 0x7f0801db

    const p1, 0x7f0801f3

    const v0, 0x7f060022

    const v0, 0x7f0600e4

    const v4, 0x7f060022

    goto :goto_1

    :pswitch_2
    const p2, 0x7f0801da

    const p1, 0x7f0801f2

    goto :goto_1

    :pswitch_3
    const p2, 0x7f0801d9

    const p1, 0x7f0801f1

    goto :goto_1

    :pswitch_4
    const p2, 0x7f0801dc

    const p1, 0x7f0801f5

    goto :goto_1

    :pswitch_5
    const p2, 0x7f0801de

    const p1, 0x7f0801f7

    :goto_1
    :pswitch_6
    if-eqz p3, :cond_9

    if-eq p3, v2, :cond_8

    if-eq p3, v1, :cond_7

    return v4

    :cond_7
    return v0

    :cond_8
    return p1

    :cond_9
    return p2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x625eaf6c -> :sswitch_6
        0x14071 -> :sswitch_5
        0x1fa47a -> :sswitch_4
        0x206396 -> :sswitch_3
        0x41ddee3 -> :sswitch_2
        0x46044f6 -> :sswitch_1
        0x4fadc09 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_6
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

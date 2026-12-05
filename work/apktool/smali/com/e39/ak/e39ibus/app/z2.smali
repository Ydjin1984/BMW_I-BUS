.class public Lcom/e39/ak/e39ibus/app/z2;
.super Landroidx/fragment/app/Fragment;
.source "TabFragmentVehicleInfo.java"


# static fields
.field public static c0:Lcom/google/android/material/tabs/TabLayout;

.field public static d0:Landroidx/viewpager/widget/ViewPager;

.field static e0:Landroidx/fragment/app/n;


# instance fields
.field f0:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic T1(II)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/z2;->U1(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static U1(II)Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "android:switcher:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public v0(Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->v0(Landroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z2;->f0:Landroid/content/SharedPreferences;

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 19
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "Light"

    const v2, 0x7f0c0067

    const/4 v3, 0x0

    move-object/from16 v4, p1

    .line 1
    invoke-virtual {v4, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090450

    .line 2
    :try_start_0
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/tabs/TabLayout;

    sput-object v3, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    .line 3
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-static {v3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/16 v4, 0x17

    if-eqz v3, :cond_1

    .line 4
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v5, 0x7f060068

    if-lt v3, v4, :cond_0

    .line 5
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/app/Activity;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 6
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v5

    const v6, 0x7f060036

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getColor(I)I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    const v7, 0x7f060022

    invoke-virtual {v6, v7}, Landroid/app/Activity;->getColor(I)I

    move-result v6

    invoke-virtual {v3, v5, v6}, Lcom/google/android/material/tabs/TabLayout;->J(II)V

    goto :goto_0

    .line 7
    :cond_0
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 8
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f060036

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f060022

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v6

    invoke-virtual {v3, v5, v6}, Lcom/google/android/material/tabs/TabLayout;->J(II)V

    .line 9
    :cond_1
    :goto_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const v9, 0x7f0600e5

    const v10, 0x1060015

    const v11, 0x7f060023

    const v12, 0x7f0600d0

    const-string v14, "White"

    const-string v15, "Green"

    const-string v5, "Dark"

    const-string v6, "Blue"

    const-string v7, "Red"

    const-string v8, "Yellow"

    const/16 v16, -0x1

    const/16 v17, 0x2

    const/16 v18, 0x3

    const v13, 0x7f060033

    if-lt v3, v4, :cond_3

    .line 10
    :try_start_1
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v5, 0x2

    goto :goto_2

    :sswitch_1
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :sswitch_2
    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v5, 0x5

    goto :goto_2

    :sswitch_3
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v5, 0x0

    goto :goto_2

    :sswitch_4
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v5, 0x4

    goto :goto_2

    :sswitch_5
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v5, 0x3

    goto :goto_2

    :sswitch_6
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v5, 0x6

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v5, -0x1

    :goto_2
    packed-switch v5, :pswitch_data_0

    goto/16 :goto_5

    .line 11
    :pswitch_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 12
    :pswitch_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 13
    :pswitch_2
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v11}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 14
    :pswitch_3
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v12}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 15
    :pswitch_4
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x7f0600e4

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 16
    :pswitch_5
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 17
    :pswitch_6
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 18
    :cond_3
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_1

    goto :goto_3

    :sswitch_7
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v5, 0x2

    goto :goto_4

    :sswitch_8
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v5, 0x1

    goto :goto_4

    :sswitch_9
    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v5, 0x5

    goto :goto_4

    :sswitch_a
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v5, 0x0

    goto :goto_4

    :sswitch_b
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v5, 0x4

    goto :goto_4

    :sswitch_c
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v5, 0x3

    goto :goto_4

    :sswitch_d
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v5, 0x6

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v5, -0x1

    :goto_4
    packed-switch v5, :pswitch_data_1

    goto :goto_5

    .line 19
    :pswitch_7
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 20
    :pswitch_8
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 21
    :pswitch_9
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v11}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 22
    :pswitch_a
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 23
    :pswitch_b
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0600e4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 24
    :pswitch_c
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 25
    :pswitch_d
    sget-object v1, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    .line 26
    :goto_5
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const v3, 0x7f120182

    .line 27
    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "E39"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "E46"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x2

    goto :goto_6

    :cond_5
    const/4 v1, 0x3

    :goto_6
    const v3, 0x7f0904b1

    .line 28
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/viewpager/widget/ViewPager;

    sput-object v3, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    .line 29
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v3}, Landroid/widget/HorizontalScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 30
    sget v4, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 31
    sget-object v4, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v4, v3}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->u()Landroidx/fragment/app/n;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/z2;->e0:Landroidx/fragment/app/n;

    .line 33
    sget-object v4, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    new-instance v5, Lcom/e39/ak/e39ibus/app/i2;

    invoke-direct {v5, v3, v1}, Lcom/e39/ak/e39ibus/app/i2;-><init>(Landroidx/fragment/app/n;I)V

    invoke-virtual {v4, v5}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/a;)V

    .line 34
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->c0:Lcom/google/android/material/tabs/TabLayout;

    new-instance v4, Lcom/e39/ak/e39ibus/app/z2$a;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/z2$a;-><init>(Lcom/e39/ak/e39ibus/app/z2;)V

    invoke-virtual {v3, v4}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    .line 35
    sget-object v3, Lcom/e39/ak/e39ibus/app/z2;->d0:Landroidx/viewpager/widget/ViewPager;

    new-instance v4, Lcom/e39/ak/e39ibus/app/z2$b;

    invoke-direct {v4, v0, v1}, Lcom/e39/ak/e39ibus/app/z2$b;-><init>(Lcom/e39/ak/e39ibus/app/z2;I)V

    invoke-virtual {v3, v4}, Landroidx/viewpager/widget/ViewPager;->c(Landroidx/viewpager/widget/ViewPager$j;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-object v2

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
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x625eaf6c -> :sswitch_d
        0x14071 -> :sswitch_c
        0x1fa47a -> :sswitch_b
        0x206396 -> :sswitch_a
        0x41ddee3 -> :sswitch_9
        0x46044f6 -> :sswitch_8
        0x4fadc09 -> :sswitch_7
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

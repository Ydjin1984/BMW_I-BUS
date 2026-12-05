.class public Lcom/e39/ak/e39ibus/app/x2;
.super Landroidx/fragment/app/Fragment;
.source "TabFragment.java"


# static fields
.field public static c0:Lcom/google/android/material/tabs/TabLayout; = null

.field public static d0:I = 0x4

.field public static e0:Landroidx/viewpager/widget/ViewPager; = null

.field public static f0:I = 0x64

.field public static g0:I = 0x2

.field public static h0:Landroidx/fragment/app/n; = null

.field static i0:I = 0x0

.field static j0:I = 0x1

.field static k0:I = 0x3

.field static l0:I


# instance fields
.field m0:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private T1()V
    .locals 9

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 2
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 3
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 4
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_1

    .line 5
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 6
    instance-of v8, v7, Landroid/widget/TextView;

    if-eqz v8, :cond_0

    .line 7
    check-cast v7, Landroid/widget/TextView;

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public I0(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->I0(Z)V

    if-eqz p1, :cond_0

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 3
    sget-object p1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public M0(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->M0(Z)V

    if-eqz p1, :cond_0

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 3
    sget-object p1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public v0(Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->v0(Landroid/os/Bundle;)V

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x2;->m0:Landroid/content/SharedPreferences;

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 17
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "Light"

    .line 1
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/x2;->m0:Landroid/content/SharedPreferences;

    const v3, 0x7f120243

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 2
    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/x2;->m0:Landroid/content/SharedPreferences;

    const v5, 0x7f12023d

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 3
    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/x2;->m0:Landroid/content/SharedPreferences;

    const v6, 0x7f12021a

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    const/4 v6, 0x4

    const/4 v8, 0x3

    const/16 v9, 0xa

    const/4 v10, 0x2

    if-eqz v2, :cond_3

    if-eqz v3, :cond_1

    .line 4
    sput v10, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    .line 5
    sput v4, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    .line 6
    sput v7, Lcom/e39/ak/e39ibus/app/x2;->i0:I

    if-eqz v5, :cond_0

    .line 7
    sput v6, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 8
    sput v8, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    goto :goto_0

    .line 9
    :cond_0
    sput v8, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 10
    sput v9, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    goto :goto_0

    .line 11
    :cond_1
    sput v4, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    .line 12
    sput v9, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    if-eqz v5, :cond_2

    .line 13
    sput v8, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 14
    sput v10, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    goto :goto_0

    .line 15
    :cond_2
    sput v10, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 16
    sput v9, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    goto :goto_0

    .line 17
    :cond_3
    sput v9, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-eqz v3, :cond_5

    .line 18
    sput v4, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    .line 19
    sput v7, Lcom/e39/ak/e39ibus/app/x2;->i0:I

    if-eqz v5, :cond_4

    .line 20
    sput v8, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 21
    sput v10, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    goto :goto_0

    .line 22
    :cond_4
    sput v10, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 23
    sput v9, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    goto :goto_0

    .line 24
    :cond_5
    sput v9, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    if-eqz v5, :cond_6

    .line 25
    sput v10, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 26
    sput v4, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    goto :goto_0

    .line 27
    :cond_6
    sput v4, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    .line 28
    sput v9, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    :goto_0
    const v2, 0x7f0c0067

    const/4 v3, 0x0

    move-object/from16 v5, p1

    .line 29
    invoke-virtual {v5, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090450

    .line 30
    :try_start_0
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/tabs/TabLayout;

    sput-object v3, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    .line 31
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-static {v3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/16 v5, 0x17

    if-eqz v3, :cond_8

    .line 32
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v9, 0x7f060068

    if-lt v3, v5, :cond_7

    .line 33
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v11

    invoke-virtual {v11, v9}, Landroid/app/Activity;->getColor(I)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 34
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v9

    const v11, 0x7f060036

    invoke-virtual {v9, v11}, Landroid/app/Activity;->getColor(I)I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v11

    const v12, 0x7f060022

    invoke-virtual {v11, v12}, Landroid/app/Activity;->getColor(I)I

    move-result v11

    invoke-virtual {v3, v9, v11}, Lcom/google/android/material/tabs/TabLayout;->J(II)V

    goto :goto_1

    .line 35
    :cond_7
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 36
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v9

    const v11, 0x7f060036

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f060022

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getColor(I)I

    move-result v11

    invoke-virtual {v3, v9, v11}, Lcom/google/android/material/tabs/TabLayout;->J(II)V

    .line 37
    :cond_8
    :goto_1
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const v9, 0x7f0600e5

    const v11, 0x1060015

    const v12, 0x7f060023

    const v13, 0x7f0600d0

    const-string v15, "White"

    const-string v4, "Green"

    const-string v6, "Dark"

    const-string v7, "Blue"

    const-string v8, "Red"

    const-string v10, "Yellow"

    const/16 v16, -0x1

    const v14, 0x7f060033

    if-lt v3, v5, :cond_a

    .line 38
    :try_start_1
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto :goto_2

    :sswitch_0
    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v4, 0x2

    goto :goto_3

    :sswitch_1
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v4, 0x1

    goto :goto_3

    :sswitch_2
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v4, 0x5

    goto :goto_3

    :sswitch_3
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v4, 0x0

    goto :goto_3

    :sswitch_4
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v4, 0x4

    goto :goto_3

    :sswitch_5
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v4, 0x3

    goto :goto_3

    :sswitch_6
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v4, 0x6

    goto :goto_3

    :cond_9
    :goto_2
    const/4 v4, -0x1

    :goto_3
    packed-switch v4, :pswitch_data_0

    goto/16 :goto_6

    .line 39
    :pswitch_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_6

    .line 40
    :pswitch_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v11}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_6

    .line 41
    :pswitch_2
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v12}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_6

    .line 42
    :pswitch_3
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_6

    .line 43
    :pswitch_4
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x7f0600e4

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_6

    .line 44
    :pswitch_5
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_6

    .line 45
    :pswitch_6
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_6

    .line 46
    :cond_a
    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_1

    goto :goto_4

    :sswitch_7
    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v4, 0x2

    goto :goto_5

    :sswitch_8
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v4, 0x1

    goto :goto_5

    :sswitch_9
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v4, 0x5

    goto :goto_5

    :sswitch_a
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v4, 0x0

    goto :goto_5

    :sswitch_b
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v4, 0x4

    goto :goto_5

    :sswitch_c
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v4, 0x3

    goto :goto_5

    :sswitch_d
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v4, 0x6

    goto :goto_5

    :cond_b
    :goto_4
    const/4 v4, -0x1

    :goto_5
    packed-switch v4, :pswitch_data_1

    goto :goto_6

    .line 47
    :pswitch_7
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_6

    .line 48
    :pswitch_8
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v11}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_6

    .line 49
    :pswitch_9
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_6

    .line 50
    :pswitch_a
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_6

    .line 51
    :pswitch_b
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0600e4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_6

    .line 52
    :pswitch_c
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_6

    .line 53
    :pswitch_d
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    :goto_6
    const v1, 0x7f0904b1

    .line 54
    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    sput-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    .line 55
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v1}, Landroid/widget/HorizontalScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 56
    sget v3, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 57
    sget-object v3, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v3, v1}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->u()Landroidx/fragment/app/n;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    .line 59
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    new-instance v3, Lcom/e39/ak/e39ibus/app/g2;

    sget-object v4, Lcom/e39/ak/e39ibus/app/x2;->h0:Landroidx/fragment/app/n;

    invoke-direct {v3, v4}, Lcom/e39/ak/e39ibus/app/g2;-><init>(Landroidx/fragment/app/n;)V

    invoke-virtual {v1, v3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/a;)V

    .line 60
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    sget v3, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    invoke-virtual {v1, v3}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 61
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->c0:Lcom/google/android/material/tabs/TabLayout;

    new-instance v3, Lcom/e39/ak/e39ibus/app/x2$a;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/x2$a;-><init>(Lcom/e39/ak/e39ibus/app/x2;)V

    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    .line 62
    sget-object v1, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    new-instance v3, Lcom/e39/ak/e39ibus/app/x2$b;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/x2$b;-><init>(Lcom/e39/ak/e39ibus/app/x2;)V

    invoke-virtual {v1, v3}, Landroidx/viewpager/widget/ViewPager;->c(Landroidx/viewpager/widget/ViewPager$j;)V

    .line 63
    invoke-direct/range {p0 .. p0}, Lcom/e39/ak/e39ibus/app/x2;->T1()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-object v2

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

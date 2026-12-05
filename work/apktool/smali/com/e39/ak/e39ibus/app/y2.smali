.class public Lcom/e39/ak/e39ibus/app/y2;
.super Landroidx/fragment/app/Fragment;
.source "TabFragmentDSP.java"


# static fields
.field public static c0:Lcom/google/android/material/tabs/TabLayout; = null

.field public static d0:Landroidx/viewpager/widget/ViewPager; = null

.field public static e0:Z = false

.field static f0:Landroidx/fragment/app/n;

.field static g0:I


# instance fields
.field h0:Landroid/content/SharedPreferences;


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

.method static synthetic T1(II)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/e39/ak/e39ibus/app/y2;->U1(II)Ljava/lang/String;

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
.method public L0()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/y2;->e0:Z

    return-void
.end method

.method public Q0()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const/4 v0, 0x1

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/y2;->e0:Z

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 19

    move-object/from16 v0, p0

    const v1, 0x7f0c0068

    const/4 v2, 0x0

    move-object/from16 v3, p1

    .line 1
    invoke-virtual {v3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090450

    .line 2
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/tabs/TabLayout;

    sput-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    .line 3
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string v3, "Light"

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/16 v4, 0x17

    if-eqz v2, :cond_1

    .line 4
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v5, 0x7f060022

    const v6, 0x7f060036

    const v7, 0x7f060068

    if-lt v2, v4, :cond_0

    .line 5
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/app/Activity;->getColor(I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 6
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/app/Activity;->getColor(I)I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/app/Activity;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v6, v5}, Lcom/google/android/material/tabs/TabLayout;->J(II)V

    goto :goto_0

    .line 7
    :cond_0
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 8
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v6, v5}, Lcom/google/android/material/tabs/TabLayout;->J(II)V

    .line 9
    :cond_1
    :goto_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v5, 0x7f0600d0

    const v6, 0x7f0600e4

    const-string v8, "White"

    const-string v11, "Green"

    const/4 v12, 0x3

    const-string v13, "Dark"

    const/4 v14, 0x2

    const-string v15, "Blue"

    const/16 v16, 0x1

    const-string v7, "Red"

    const/16 v17, 0x0

    const-string v9, "Yellow"

    const/16 v18, -0x1

    const v10, 0x7f060033

    if-lt v2, v4, :cond_9

    .line 10
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :goto_1
    const/4 v7, -0x1

    goto :goto_2

    :sswitch_0
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v7, 0x6

    goto :goto_2

    :sswitch_1
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v7, 0x5

    goto :goto_2

    :sswitch_2
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v7, 0x4

    goto :goto_2

    :sswitch_3
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    :cond_5
    const/4 v7, 0x3

    goto :goto_2

    :sswitch_4
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_1

    :cond_6
    const/4 v7, 0x2

    goto :goto_2

    :sswitch_5
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_1

    :cond_7
    const/4 v7, 0x1

    goto :goto_2

    :sswitch_6
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_1

    :cond_8
    const/4 v7, 0x0

    :goto_2
    packed-switch v7, :pswitch_data_0

    goto/16 :goto_5

    .line 11
    :pswitch_0
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 12
    :pswitch_1
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 13
    :pswitch_2
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x1060015

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 14
    :pswitch_3
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 15
    :pswitch_4
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x7f060023

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 16
    :pswitch_5
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 17
    :pswitch_6
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x7f0600e5

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto/16 :goto_5

    .line 18
    :cond_9
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_1

    :goto_3
    const/4 v7, -0x1

    goto :goto_4

    :sswitch_7
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_3

    :cond_a
    const/4 v7, 0x6

    goto :goto_4

    :sswitch_8
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_3

    :cond_b
    const/4 v7, 0x5

    goto :goto_4

    :sswitch_9
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_3

    :cond_c
    const/4 v7, 0x4

    goto :goto_4

    :sswitch_a
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    goto :goto_3

    :cond_d
    const/4 v7, 0x3

    goto :goto_4

    :sswitch_b
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_3

    :cond_e
    const/4 v7, 0x2

    goto :goto_4

    :sswitch_c
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    goto :goto_3

    :cond_f
    const/4 v7, 0x1

    goto :goto_4

    :sswitch_d
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    goto :goto_3

    :cond_10
    const/4 v7, 0x0

    :goto_4
    packed-switch v7, :pswitch_data_1

    goto :goto_5

    .line 19
    :pswitch_7
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 20
    :pswitch_8
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 21
    :pswitch_9
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x1060015

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 22
    :pswitch_a
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 23
    :pswitch_b
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060023

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 24
    :pswitch_c
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    goto :goto_5

    .line 25
    :pswitch_d
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0600e5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    :goto_5
    const v2, 0x7f0904b1

    .line 26
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/viewpager/widget/ViewPager;

    sput-object v2, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    .line 27
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/y2;->h0:Landroid/content/SharedPreferences;

    .line 28
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->u()Landroidx/fragment/app/n;

    move-result-object v2

    sput-object v2, Lcom/e39/ak/e39ibus/app/y2;->f0:Landroidx/fragment/app/n;

    .line 29
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    new-instance v3, Lcom/e39/ak/e39ibus/app/h2;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->u()Landroidx/fragment/app/n;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/e39/ak/e39ibus/app/h2;-><init>(Landroidx/fragment/app/n;)V

    invoke-virtual {v2, v3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/a;)V

    .line 30
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 31
    sget v3, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 32
    sget-object v3, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v3, v2}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 33
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->c0:Lcom/google/android/material/tabs/TabLayout;

    new-instance v3, Lcom/e39/ak/e39ibus/app/y2$a;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/y2$a;-><init>(Lcom/e39/ak/e39ibus/app/y2;)V

    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    .line 34
    sget-object v2, Lcom/e39/ak/e39ibus/app/y2;->d0:Landroidx/viewpager/widget/ViewPager;

    new-instance v3, Lcom/e39/ak/e39ibus/app/y2$b;

    invoke-direct {v3, v0}, Lcom/e39/ak/e39ibus/app/y2$b;-><init>(Lcom/e39/ak/e39ibus/app/y2;)V

    invoke-virtual {v2, v3}, Landroidx/viewpager/widget/ViewPager;->c(Landroidx/viewpager/widget/ViewPager$j;)V

    return-object v1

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

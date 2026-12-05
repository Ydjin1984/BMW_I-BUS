.class public Lcom/e39/ak/e39ibus/app/ActivityA;
.super Landroidx/appcompat/app/e;
.source "ActivityA.java"

# interfaces
.implements Lcom/bytehamster/lib/preferencesearch/x;


# static fields
.field public static s:Z = false


# instance fields
.field private t:Landroidx/preference/g;

.field private u:Landroidx/preference/g;

.field private v:Landroidx/preference/g;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/appcompat/app/e;-><init>()V

    return-void
.end method


# virtual methods
.method public U()V
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "White"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_1
    const-string v1, "Light"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const-string v1, "Green"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    const-string v1, "Blue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_4
    const-string v1, "Red"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_5
    const-string v1, "Yellow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    const v0, 0x7f130012

    .line 2
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_1

    :pswitch_0
    const v0, 0x7f13001b

    .line 3
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_1

    :pswitch_1
    const v0, 0x7f130017

    .line 4
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_1

    :pswitch_2
    const v0, 0x7f130016

    .line 5
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_1

    :pswitch_3
    const v0, 0x7f130011

    .line 6
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_1

    :pswitch_4
    const v0, 0x7f13001a

    .line 7
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    goto :goto_1

    :pswitch_5
    const v0, 0x7f13001c

    .line 8
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/e;->setTheme(I)V

    :goto_1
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
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_0

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 3
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const v2, 0x7f1202ad

    .line 4
    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5
    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-static {v2}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 7
    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 8
    invoke-virtual {p1, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1

    .line 9
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/e;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public n(Lcom/bytehamster/lib/preferencesearch/w;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 1
    invoke-virtual {v2, v1}, Lcom/bytehamster/lib/preferencesearch/w;->a(Landroidx/appcompat/app/e;)V

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "resource file: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->e()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " screen "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "SearchResult"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->e()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    .line 4
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->t:Landroidx/preference/g;

    .line 5
    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    .line 6
    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_8

    .line 7
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f150002

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "@"

    const/4 v7, 0x0

    const-string v8, " from pref "

    const-string v9, ", "

    const-string v10, " "

    const-string v11, "main screen"

    const v12, 0x1020002

    const-string v13, "rootKey"

    const-string v14, ""

    if-eqz v5, :cond_2

    .line 8
    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 9
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->t:Landroidx/preference/g;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    if-nez v3, :cond_0

    .line 10
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v6, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 11
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->t:Landroidx/preference/g;

    invoke-virtual {v0, v14}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 13
    :cond_0
    :goto_0
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->t:Landroidx/preference/g;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    const/4 v0, 0x1

    .line 14
    invoke-virtual {v4, v0}, Landroidx/preference/Preference;->u0(Z)V

    .line 15
    new-instance v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/PrefsFragment;-><init>()V

    .line 16
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PrefScreen"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    if-eqz v3, :cond_1

    .line 18
    invoke-virtual {v3}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v13, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 19
    :cond_1
    invoke-virtual {v5, v13, v14}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :goto_1
    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->D1(Landroid/os/Bundle;)V

    .line 21
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v3

    .line 22
    invoke-virtual {v3}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v3

    .line 23
    invoke-virtual {v3, v12, v0}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v3

    .line 24
    invoke-virtual {v3, v7}, Landroidx/fragment/app/x;->g(Ljava/lang/String;)Landroidx/fragment/app/x;

    move-result-object v3

    .line 25
    invoke-virtual {v3}, Landroidx/fragment/app/x;->i()I

    :goto_2
    move-object v3, v0

    goto/16 :goto_7

    .line 26
    :cond_2
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v15, 0x7f150003

    invoke-virtual {v5, v15}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v15, "PrefScreenV7"

    if-eqz v5, :cond_5

    .line 27
    new-instance v3, Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {v3}, Lcom/e39/ak/e39ibus/app/t1/a/a;-><init>()V

    iput-object v3, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    .line 28
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    .line 29
    invoke-virtual {v0, v12, v5}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    .line 31
    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 32
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    if-nez v3, :cond_3

    .line 33
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v6, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 34
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    invoke-virtual {v0, v14}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 35
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 36
    :cond_3
    :goto_3
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    new-instance v0, Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/t1/a/a;-><init>()V

    .line 39
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    if-eqz v3, :cond_4

    .line 40
    invoke-virtual {v3}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v13, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 41
    :cond_4
    invoke-virtual {v5, v13, v14}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :goto_4
    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->D1(Landroid/os/Bundle;)V

    .line 43
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v3

    .line 44
    invoke-virtual {v3}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v3

    .line 45
    invoke-virtual {v3, v12, v0}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v3

    .line 46
    invoke-virtual {v3, v7}, Landroidx/fragment/app/x;->g(Ljava/lang/String;)Landroidx/fragment/app/x;

    move-result-object v3

    .line 47
    invoke-virtual {v3}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_2

    .line 48
    :cond_5
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f150004

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 49
    new-instance v3, Lcom/e39/ak/e39ibus/app/z1;

    invoke-direct {v3}, Lcom/e39/ak/e39ibus/app/z1;-><init>()V

    iput-object v3, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->v:Landroidx/preference/g;

    .line 50
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->v:Landroidx/preference/g;

    .line 51
    invoke-virtual {v0, v12, v5}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v0

    .line 52
    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    .line 53
    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 54
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->v:Landroidx/preference/g;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    if-nez v3, :cond_6

    .line 55
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v6, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 56
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->v:Landroidx/preference/g;

    invoke-virtual {v0, v14}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    move-exception v0

    .line 57
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 58
    :cond_6
    :goto_5
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/ActivityA;->v:Landroidx/preference/g;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v4

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->f()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/bytehamster/lib/preferencesearch/w;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    new-instance v0, Lcom/e39/ak/e39ibus/app/z1;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/z1;-><init>()V

    .line 61
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    if-eqz v3, :cond_7

    .line 62
    invoke-virtual {v3}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v13, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 63
    :cond_7
    invoke-virtual {v5, v13, v14}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    :goto_6
    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->D1(Landroid/os/Bundle;)V

    .line 65
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object v3

    .line 66
    invoke-virtual {v3}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v3

    .line 67
    invoke-virtual {v3, v12, v0}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v3

    const/4 v5, 0x0

    .line 68
    invoke-virtual {v3, v5}, Landroidx/fragment/app/x;->g(Ljava/lang/String;)Landroidx/fragment/app/x;

    move-result-object v3

    .line 69
    invoke-virtual {v3}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_2

    .line 70
    :cond_8
    :goto_7
    invoke-virtual {v2, v3}, Lcom/bytehamster/lib/preferencesearch/w;->g(Landroidx/preference/g;)V

    if-eqz v4, :cond_9

    .line 71
    :try_start_3
    invoke-virtual {v4}, Landroidx/preference/Preference;->A()Landroidx/preference/j;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroidx/preference/j;->u(Landroidx/preference/Preference;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_8

    :catch_3
    move-exception v0

    .line 72
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "SearchPref"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_8
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/e;->onCreate(Landroid/os/Bundle;)V

    .line 2
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 3
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    .line 4
    :cond_0
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/ActivityA;->U()V

    if-nez p1, :cond_6

    .line 5
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "SPORT_MODE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    const v0, 0x1020002

    if-eqz p1, :cond_1

    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/r2;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/r2;-><init>()V

    .line 7
    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    .line 8
    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto/16 :goto_0

    .line 9
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "V7_SETTINGS"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "rootKey"

    if-eqz p1, :cond_3

    .line 10
    :try_start_1
    new-instance p1, Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/t1/a/a;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    .line 11
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "CHLH"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 12
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const v2, 0x7f1201ab

    .line 13
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    invoke-virtual {v1, p1}, Landroidx/fragment/app/Fragment;->D1(Landroid/os/Bundle;)V

    .line 15
    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->u:Landroidx/preference/g;

    .line 16
    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    .line 17
    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto :goto_0

    .line 18
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "MFL_SETTINGS"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 19
    new-instance p1, Lcom/e39/ak/e39ibus/app/z1;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/z1;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->v:Landroidx/preference/g;

    .line 20
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->v:Landroidx/preference/g;

    .line 21
    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    .line 22
    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto :goto_0

    .line 23
    :cond_4
    new-instance p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->t:Landroidx/preference/g;

    .line 24
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "USB"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 25
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const v2, 0x7f12056d

    .line 26
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->t:Landroidx/preference/g;

    invoke-virtual {v1, p1}, Landroidx/fragment/app/Fragment;->D1(Landroid/os/Bundle;)V

    .line 28
    :cond_5
    invoke-virtual {p0}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/ActivityA;->t:Landroidx/preference/g;

    .line 29
    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    .line 30
    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    .line 31
    :cond_6
    :goto_0
    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/a1;->c(Landroid/content/Context;)I

    move-result p1

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/l1;->c(I)Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz p1, :cond_7

    return-void

    :catch_0
    move-exception p1

    .line 32
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_7
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "STATUS_WAS_ACTIVE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    .line 3
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v2}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 4
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/e;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/e;->onPause()V

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/ActivityA;->s:Z

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/e;->onResume()V

    const/4 v0, 0x1

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/ActivityA;->s:Z

    return-void
.end method

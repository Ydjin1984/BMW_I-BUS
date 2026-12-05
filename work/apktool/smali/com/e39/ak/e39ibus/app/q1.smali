.class public Lcom/e39/ak/e39ibus/app/q1;
.super Landroid/content/BroadcastReceiver;
.source "IDriveLauncherReceiver.java"


# instance fields
.field a:Ljava/util/Timer;

.field b:Ljava/util/TimerTask;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/q1;->a:Ljava/util/Timer;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 1
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 2
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ece8b38230125L    # 3.7808379645219577E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_19

    const-wide v5, 0x2d5ecd6c38230125L    # 3.780300508076439E-90

    .line 3
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5ecd5538230125L    # 3.780257436653976E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-static/range {p1 .. p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const/16 v6, 0x8

    new-array v0, v6, [I

    .line 5
    fill-array-data v0, :array_0

    .line 6
    new-instance v7, Landroid/content/Intent;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5ecd4638230125L    # 3.7802293465958477E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 7
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 8
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    const-wide v10, 0x2d5ecd3138230125L    # 3.7801900205144683E-90

    .line 9
    :try_start_0
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/LayoutInflater;

    const v11, 0x7f0c0066

    .line 10
    invoke-virtual {v10, v11, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v10

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v6, :cond_0

    .line 11
    aget v13, v0, v11

    .line 12
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14, v13}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v13

    .line 13
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    const-wide v15, 0x2d5ecd2138230125L    # 3.7801600577857982E-90

    .line 14
    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    const-wide v16, 0x2d5ecd1b38230125L    # 3.780148821762547E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v16, 0x2d5ecd0f38230125L    # 3.7801263497160445E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 15
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v15, 0x2d5ecd0e38230125L    # 3.7801244770455026E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v15, 0x2d5ecd0438230125L    # 3.780105750340084E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v15

    const-wide v16, 0x2d5ecdf838230125L    # 3.7805626819523018E-90

    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v15, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide v15, 0x2d5ecdfb38230125L    # 3.7805682999639274E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v6, v12, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    const-wide v15, 0x2d5ecdf438230125L    # 3.7805551912701343E-90

    .line 16
    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v14, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v15, 0x2d5ecde838230125L    # 3.7805327192236317E-90

    .line 17
    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v15, 0x2d5ecdde38230125L    # 3.780513992518213E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v12, 0x0

    :try_start_1
    invoke-interface {v5, v6, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-virtual {v14, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-wide v15, 0x2d5ecdd038230125L    # 3.7804877751306267E-90

    .line 18
    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v15, 0x2d5ecdc638230125L    # 3.780469048425208E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide v15, 0x2d5ecdc338230125L    # 3.7804634304135823E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v5, v6, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v15, 0x2d5ecdbd38230125L    # 3.780452194390331E-90

    .line 19
    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    invoke-virtual {v14, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v15, 0x2d5ecdb038230125L    # 3.7804278496732866E-90

    .line 20
    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v15, 0x2d5ecdaa38230125L    # 3.7804166136500354E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v12, 0x0

    :try_start_3
    invoke-interface {v5, v6, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v14, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-wide v15, 0x2d5ecd9e38230125L    # 3.780394141603533E-90

    .line 21
    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v15, 0x2d5ecd9038230125L    # 3.7803679242159466E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide v15, 0x2d5ecd8f38230125L    # 3.7803660515454047E-90

    invoke-static/range {v15 .. v16}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v5, v6, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 22
    invoke-virtual {v9, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v11, v11, 0x1

    const/4 v4, 0x0

    const/16 v6, 0x8

    goto/16 :goto_0

    :cond_0
    const/4 v12, 0x0

    const-wide v10, 0x2d5ecd8b38230125L    # 3.780358560863237E-90

    .line 23
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    const/4 v12, 0x0

    .line 24
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    const-wide v9, 0x2d5ecc7f38230125L    # 3.779856685158014E-90

    .line 25
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v8, 0x2d5ecc7238230125L    # 3.7798323404409698E-90

    .line 26
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v8, 0x2d5ecc5e38230125L    # 3.7797948870301322E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    invoke-virtual {v2, v7}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 28
    new-instance v4, Landroid/content/Intent;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5ecc5138230125L    # 3.779770542313088E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v6, 0x2d5ecc3f38230125L    # 3.779736834243334E-90

    .line 29
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x2d5ecc2a38230125L    # 3.7796975081619546E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v0, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5ecc2538230125L    # 3.7796881448092453E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 30
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 31
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 32
    array-length v7, v0

    :goto_3
    if-ge v12, v7, :cond_1

    aget-object v8, v0, v12

    .line 33
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_1
    const-wide v7, 0x2d5ecc2738230125L    # 3.779691890150329E-90

    .line 34
    :try_start_4
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 35
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_4
    const-wide v6, 0x2d5ecc1638230125L    # 3.779660054751117E-90

    .line 36
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v6, 0x2d5ecc0338230125L    # 3.7796244740108214E-90

    .line 37
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    invoke-virtual {v2, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 39
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 40
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 41
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f030005

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 42
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f03000e

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    .line 43
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->T:Z

    if-eqz v7, :cond_6

    .line 44
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v7, :cond_2

    const/4 v7, 0x5

    .line 45
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 46
    :cond_2
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->H:Z

    if-eqz v7, :cond_3

    const/16 v7, 0x9

    .line 47
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 48
    :cond_3
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->I:Z

    if-eqz v7, :cond_4

    const/16 v7, 0xb

    .line 49
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 50
    :cond_4
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->J:Z

    if-eqz v7, :cond_5

    const/16 v7, 0xd

    .line 51
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 52
    :cond_5
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->M:Z

    if-eqz v7, :cond_6

    const/4 v7, 0x1

    .line 53
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 54
    :cond_6
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->S:Z

    if-eqz v7, :cond_b

    .line 55
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v7, :cond_7

    const/4 v7, 0x6

    .line 56
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 57
    :cond_7
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->H:Z

    if-eqz v7, :cond_8

    const/16 v7, 0xa

    .line 58
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 59
    :cond_8
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->I:Z

    if-eqz v7, :cond_9

    const/16 v7, 0xc

    .line 60
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 61
    :cond_9
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->J:Z

    if-eqz v7, :cond_a

    const/16 v7, 0xe

    .line 62
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 63
    :cond_a
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->L:Z

    if-eqz v7, :cond_b

    const/4 v7, 0x2

    .line 64
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 65
    :cond_b
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->U:Z

    if-eqz v7, :cond_f

    .line 66
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v7, :cond_c

    const/4 v7, 0x7

    .line 67
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 68
    :cond_c
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->K:Z

    if-eqz v7, :cond_d

    const/16 v7, 0xf

    .line 69
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 70
    :cond_d
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->P:Z

    if-eqz v7, :cond_e

    const/16 v7, 0x14

    .line 71
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 72
    :cond_e
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->M:Z

    if-eqz v7, :cond_f

    const/4 v7, 0x3

    .line 73
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 74
    :cond_f
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->V:Z

    if-eqz v7, :cond_13

    .line 75
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->G:Z

    if-eqz v7, :cond_10

    const/16 v7, 0x8

    .line 76
    aget-object v8, v6, v7

    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 77
    :cond_10
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->K:Z

    if-eqz v7, :cond_11

    const/16 v7, 0x10

    .line 78
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 79
    :cond_11
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->P:Z

    if-eqz v7, :cond_12

    const/16 v7, 0x15

    .line 80
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 81
    :cond_12
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->L:Z

    if-eqz v7, :cond_13

    const/4 v7, 0x4

    .line 82
    aget-object v7, v6, v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 83
    :cond_13
    sget-boolean v7, Lcom/e39/ak/e39ibus/app/o1$n;->R:Z

    if-eqz v7, :cond_14

    const/16 v7, 0x8

    .line 84
    aget-object v5, v5, v7

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 85
    :cond_14
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1$n;->W:Z

    if-eqz v5, :cond_15

    const/16 v5, 0x11

    .line 86
    aget-object v5, v6, v5

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 87
    :cond_15
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/o1$n;->X:Z

    if-eqz v5, :cond_16

    const/16 v5, 0x12

    .line 88
    aget-object v5, v6, v5

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_16
    const-wide v5, 0x2d5eccf038230125L    # 3.7800682969292463E-90

    .line 89
    :try_start_5
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_5

    :catch_3
    move-exception v0

    .line 90
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 91
    :goto_5
    new-instance v0, Landroid/content/Intent;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5ecce038230125L    # 3.7800383342005762E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v5, 0x2d5ecccf38230125L    # 3.7800064988013643E-90

    .line 92
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 93
    invoke-virtual {v2, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 94
    new-instance v0, Lcom/e39/ak/e39ibus/app/q1$a;

    invoke-direct {v0, v1, v3, v2}, Lcom/e39/ak/e39ibus/app/q1$a;-><init>(Lcom/e39/ak/e39ibus/app/q1;Ljava/lang/String;Landroid/content/Context;)V

    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/q1;->b:Ljava/util/TimerTask;

    .line 95
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/q1;->a:Ljava/util/Timer;

    if-nez v0, :cond_17

    .line 96
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, v1, Lcom/e39/ak/e39ibus/app/q1;->a:Ljava/util/Timer;

    .line 97
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/q1;->b:Ljava/util/TimerTask;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x3e8

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    .line 98
    :cond_17
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->f0()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 99
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->J0:Z

    if-nez v0, :cond_18

    .line 100
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->W2()V

    .line 101
    :cond_18
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->L0:Z

    if-nez v0, :cond_19

    .line 102
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/a;->V2()V

    .line 103
    :cond_19
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5eccbe38230125L    # 3.7799746634021524E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-wide v2, 0x2d5ecca438230125L    # 3.7799259739680636E-90

    .line 104
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5ecc8d38230125L    # 3.7798829025456005E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/q1;->a:Ljava/util/Timer;

    if-eqz v0, :cond_1a

    .line 106
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v2, 0x0

    .line 107
    iput-object v2, v1, Lcom/e39/ak/e39ibus/app/q1;->a:Ljava/util/Timer;

    :cond_1a
    return-void

    nop

    :array_0
    .array-data 4
        0x7f0902e8
        0x7f0902e9
        0x7f0902ea
        0x7f0902eb
        0x7f0902ec
        0x7f0902ee
        0x7f0902ef
        0x7f0902ed
    .end array-data
.end method

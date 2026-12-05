.class public Lcom/e39/ak/e39ibus/app/z0/a;
.super Ljava/lang/Object;
.source "ConsumptionChart.java"


# instance fields
.field a:Landroid/content/Context;

.field b:Lcom/github/mikephil/charting/charts/BarChart;

.field c:Lc/a/a/a/d/a;

.field d:Lc/a/a/a/d/b;

.field e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc/a/a/a/d/c;",
            ">;"
        }
    .end annotation
.end field

.field f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public g:Landroid/widget/ImageView;

.field public h:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    return-void
.end method

.method private c(I)V
    .locals 16

    move-object/from16 v1, p0

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    .line 3
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    const v4, 0x7f1201b4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "HH:mm"

    const-string v5, "."

    const-string v6, ","

    const-string v7, "0.0"

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    const v11, 0x7f1201b5

    .line 7
    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v10, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, ";"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 9
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v12, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "0"

    invoke-interface {v0, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 10
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    add-int/lit8 v9, v9, 0x1

    .line 11
    :try_start_0
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    new-instance v12, Lc/a/a/a/d/c;

    int-to-float v13, v9

    invoke-virtual {v10, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v10

    invoke-direct {v12, v13, v10}, Lc/a/a/a/d/c;-><init>(FF)V

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v9, -0x1

    .line 12
    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 13
    new-instance v12, Ljava/util/Date;

    invoke-direct {v12, v10, v11}, Ljava/util/Date;-><init>(J)V

    .line 14
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    .line 15
    invoke-virtual {v10, v12}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 16
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    .line 17
    new-instance v13, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-direct {v13, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v11, v13}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v13, 0x6

    .line 18
    invoke-virtual {v11, v13}, Ljava/util/Calendar;->get(I)I

    move-result v11

    invoke-virtual {v10, v13}, Ljava/util/Calendar;->get(I)I

    move-result v10

    if-ne v11, v10, :cond_1

    .line 19
    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    invoke-static {v3, v10, v11}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v10

    goto :goto_1

    :cond_1
    const-string v10, "MM-dd"

    .line 20
    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v11

    invoke-static {v10, v11, v12}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v10

    .line 21
    :goto_1
    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 22
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_2

    .line 23
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    sub-int/2addr v11, v8

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 24
    :cond_2
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-le v10, v11, :cond_0

    .line 25
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    sub-int/2addr v11, v8

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_3
    add-int/2addr v9, v8

    move/from16 v2, p1

    if-ne v2, v8, :cond_4

    .line 26
    :try_start_1
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    new-instance v4, Lc/a/a/a/d/c;

    int-to-float v9, v9

    const-string v10, "Latest_Consumption1"

    invoke-interface {v0, v10, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-direct {v4, v9, v0}, Lc/a/a/a/d/c;-><init>(FF)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 27
    :cond_4
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    new-instance v4, Lc/a/a/a/d/c;

    int-to-float v9, v9

    const-string v10, "Latest_Consumption2"

    invoke-interface {v0, v10, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-direct {v4, v9, v0}, Lc/a/a/a/d/c;-><init>(FF)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 28
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 29
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 30
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-static {v3, v4, v5}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v0

    .line 31
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 32
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 33
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_5

    .line 34
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v8

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 35
    :cond_5
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v0, v2, :cond_6

    .line 36
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v8

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 37
    :cond_6
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "barentries"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "labels"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static d(Landroid/content/Context;)I
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const v0, 0x1010435

    goto :goto_0

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "colorAccent"

    const-string v3, "attr"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 3
    :goto_0
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 4
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 5
    iget p0, v1, Landroid/util/TypedValue;->data:I

    return p0
.end method


# virtual methods
.method public a()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/a;->getLowestVisibleX()F

    move-result v0

    float-to-int v0, v0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v1}, Lcom/github/mikephil/charting/charts/a;->getHighestVisibleX()F

    move-result v1

    float-to-int v1, v1

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v2}, Lcom/github/mikephil/charting/charts/b;->getXChartMin()F

    move-result v2

    float-to-int v2, v2

    .line 4
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3}, Lcom/github/mikephil/charting/charts/b;->getXChartMax()F

    move-result v3

    float-to-int v3, v3

    const/4 v4, 0x0

    if-ge v1, v3, :cond_0

    if-le v0, v2, :cond_0

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 v5, 0x4

    if-ne v1, v3, :cond_1

    if-ne v0, v2, :cond_1

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    if-ne v1, v3, :cond_2

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_2
    if-ne v0, v2, :cond_3

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public b(I)Lcom/github/mikephil/charting/charts/BarChart;
    .locals 7

    .line 1
    new-instance v0, Lcom/github/mikephil/charting/charts/BarChart;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/github/mikephil/charting/charts/BarChart;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/z0/a;->c(I)V

    const-string v0, "]"

    const-string v1, " ["

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 3
    new-instance p1, Lc/a/a/a/d/b;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    const v6, 0x7f120097

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/a;->u0:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v3, v0}, Lc/a/a/a/d/b;-><init>(Ljava/util/List;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    goto :goto_0

    .line 4
    :cond_0
    new-instance p1, Lc/a/a/a/d/b;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->e:Ljava/util/ArrayList;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    const v6, 0x7f12009a

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/a;->u0:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v3, v0}, Lc/a/a/a/d/b;-><init>(Ljava/util/List;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    .line 5
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {p1}, Lcom/github/mikephil/charting/charts/b;->getXAxis()Lc/a/a/a/c/h;

    move-result-object p1

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/a;->getAxisLeft()Lc/a/a/a/c/i;

    move-result-object v0

    .line 7
    new-instance v1, Lc/a/a/a/d/a;

    new-array v3, v2, [Lc/a/a/a/g/b/a;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-direct {v1, v3}, Lc/a/a/a/d/a;-><init>([Lc/a/a/a/g/b/a;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->c:Lc/a/a/a/d/a;

    .line 8
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3, v1}, Lcom/github/mikephil/charting/charts/b;->setData(Lc/a/a/a/d/h;)V

    .line 9
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/z0/a;->d(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Lc/a/a/a/d/f;->S(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 10
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f060033

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lc/a/a/a/d/f;->S(I)V

    .line 11
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 12
    :goto_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string v3, "Light"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 13
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060022

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lc/a/a/a/d/f;->T(I)V

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v1}, Lcom/github/mikephil/charting/charts/b;->getLegend()Lc/a/a/a/c/e;

    move-result-object v1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lc/a/a/a/c/b;->g(I)V

    .line 15
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lc/a/a/a/c/b;->g(I)V

    .line 16
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Lc/a/a/a/c/b;->g(I)V

    goto :goto_2

    .line 17
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0600e4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lc/a/a/a/d/f;->T(I)V

    .line 18
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v1}, Lcom/github/mikephil/charting/charts/b;->getLegend()Lc/a/a/a/c/e;

    move-result-object v1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lc/a/a/a/c/b;->g(I)V

    .line 19
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lc/a/a/a/c/b;->g(I)V

    .line 20
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Lc/a/a/a/c/b;->g(I)V

    .line 21
    :goto_2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    new-instance v3, Lcom/e39/ak/e39ibus/app/z0/a$a;

    invoke-direct {v3, p0}, Lcom/e39/ak/e39ibus/app/z0/a$a;-><init>(Lcom/e39/ak/e39ibus/app/z0/a;)V

    invoke-virtual {v1, v3}, Lc/a/a/a/d/f;->x(Lc/a/a/a/e/c;)V

    .line 22
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v1}, Lcom/github/mikephil/charting/charts/b;->getLegend()Lc/a/a/a/c/e;

    move-result-object v1

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v1, v3}, Lc/a/a/a/c/b;->h(F)V

    .line 23
    invoke-virtual {v0, v3}, Lc/a/a/a/c/b;->h(F)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 24
    invoke-virtual {p1, v0}, Lc/a/a/a/c/b;->h(F)V

    .line 25
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/b;->getDescription()Lc/a/a/a/c/c;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lc/a/a/a/c/c;->l(Ljava/lang/String;)V

    .line 26
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/b;->g(I)V

    .line 27
    invoke-virtual {p1, v5}, Lc/a/a/a/c/a;->E(Z)V

    .line 28
    sget-object v0, Lc/a/a/a/c/h$a;->c:Lc/a/a/a/c/h$a;

    invoke-virtual {p1, v0}, Lc/a/a/a/c/h;->L(Lc/a/a/a/c/h$a;)V

    .line 29
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    invoke-virtual {v0}, Lc/a/a/a/d/i;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bardata"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    new-instance v0, Lcom/e39/ak/e39ibus/app/z0/a$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/z0/a$b;-><init>(Lcom/e39/ak/e39ibus/app/z0/a;)V

    invoke-virtual {p1, v0}, Lc/a/a/a/c/a;->H(Lc/a/a/a/e/c;)V

    .line 31
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    new-instance v1, Lcom/e39/ak/e39ibus/app/z0/a$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/z0/a$c;-><init>(Lcom/e39/ak/e39ibus/app/z0/a;)V

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/b;->setOnChartGestureListener(Lc/a/a/a/i/c;)V

    .line 32
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/charts/BarChart;->setDrawValueAboveBar(Z)V

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/charts/BarChart;->setHighlightFullBarEnabled(Z)V

    .line 34
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/a;->setVisibleXRangeMaximum(F)V

    .line 35
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/z0/a;->e()V

    .line 36
    invoke-virtual {p1}, Lc/a/a/a/c/a;->m()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 37
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {p1}, Lc/a/a/a/c/a;->m()F

    move-result p1

    sub-float/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/github/mikephil/charting/charts/a;->Q(F)V

    .line 38
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 39
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 40
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "translation "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getTranslationX()F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", lowest x "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/a;->getLowestVisibleX()F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", highest x "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/a;->getHighestVisibleX()F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", current x "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getX()F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "barchart data"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    return-object p1
.end method

.method public e()V
    .locals 7

    .line 1
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    const v2, 0x1080002

    invoke-static {v1, v2}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 4
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 5
    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v4, 0x14

    .line 6
    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 7
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {v5, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 8
    new-instance v0, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    .line 9
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/z0/a;->a:Landroid/content/Context;

    const v6, 0x1080003

    invoke-static {v5, v6}, Landroidx/core/content/a;->e(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 11
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 12
    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0x15

    .line 13
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    new-instance v1, Lcom/e39/ak/e39ibus/app/z0/a$d;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/z0/a$d;-><init>(Lcom/e39/ak/e39ibus/app/z0/a;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    new-instance v1, Lcom/e39/ak/e39ibus/app/z0/a$e;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/z0/a$e;-><init>(Lcom/e39/ak/e39ibus/app/z0/a;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

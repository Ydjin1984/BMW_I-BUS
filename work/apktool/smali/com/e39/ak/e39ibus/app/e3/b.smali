.class public Lcom/e39/ak/e39ibus/app/e3/b;
.super Ljava/lang/Object;
.source "XMLParserLights.java"


# instance fields
.field a:Landroid/content/SharedPreferences;

.field b:Landroid/content/Context;

.field c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field d:[[Z

.field e:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/e3/b;->a:Landroid/content/SharedPreferences;

    .line 3
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/e3/b;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 1
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/e3/b;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f030040

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/e39/ak/e39ibus/app/e3/b;->c:Ljava/util/ArrayList;

    const/4 v4, 0x0

    .line 3
    :goto_0
    array-length v5, v0

    const/4 v6, 0x1

    if-ge v4, v5, :cond_1

    .line 4
    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/e3/b;->b:Landroid/content/Context;

    new-instance v7, Ljava/util/Locale;

    aget-object v8, v0, v4

    invoke-direct {v7, v8}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v7}, Lcom/e39/ak/e39ibus/app/MainActivity;->p0(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f03000e

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 5
    :goto_1
    array-length v7, v5

    if-ge v6, v7, :cond_0

    .line 6
    aget-object v7, v5, v6

    const-string v8, " "

    const-string v9, "_"

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 7
    :cond_0
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/e3/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x2

    new-array v0, v4, [I

    .line 8
    fill-array-data v0, :array_0

    const-class v5, Z

    invoke-static {v5, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Z

    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/e3/b;->d:[[Z

    const/16 v5, 0x64

    new-array v0, v5, [I

    .line 9
    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/e3/b;->e:[I

    .line 10
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_2
    if-eq v0, v6, :cond_15

    if-eqz v0, :cond_14

    const-string v13, "timer"

    const-string v14, "lightlist"

    if-eq v0, v4, :cond_b

    const/4 v15, 0x3

    if-eq v0, v15, :cond_9

    const/4 v14, 0x4

    if-eq v0, v14, :cond_2

    goto/16 :goto_7

    :cond_2
    if-eqz v8, :cond_8

    :try_start_0
    const-string v0, "lights"

    .line 11
    invoke-static {v7, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz v10, :cond_7

    .line 12
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/e3/b;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [Ljava/lang/String;

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_4
    const/16 v4, 0x17

    if-ge v15, v4, :cond_4

    .line 13
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v17, v15, 0x1

    aget-object v3, v14, v17

    invoke-virtual {v4, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/16 v16, 0x1

    .line 14
    :cond_3
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/e3/b;->d:[[Z

    aget-object v3, v3, v12

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    aget-object v6, v14, v17

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    aput-boolean v4, v3, v15

    .line 15
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v14, v17

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move/from16 v15, v17

    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    if-eqz v16, :cond_5

    goto :goto_5

    :cond_5
    const/4 v4, 0x2

    const/4 v6, 0x1

    goto :goto_3

    :cond_6
    :goto_5
    const/4 v10, 0x0

    .line 16
    :cond_7
    invoke-static {v7, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz v11, :cond_8

    .line 17
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 18
    :try_start_1
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/e3/b;->e:[I

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    div-int/2addr v0, v5

    aput v0, v3, v9
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_0
    move-exception v0

    .line 19
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_6
    const/4 v11, 0x0

    goto :goto_7

    :catch_1
    move-exception v0

    .line 20
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_8
    :goto_7
    const/4 v3, 0x0

    const/4 v4, 0x1

    goto/16 :goto_c

    .line 21
    :cond_9
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 22
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/e3/b;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Timerarray_seq_save"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_size"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    :goto_8
    if-ge v0, v9, :cond_a

    .line 23
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/e3/b;->d:[[Z

    aget-object v3, v3, v0

    invoke-static {v3, v0, v4}, Lcom/e39/ak/e39ibus/app/v1;->o2([ZII)Z

    .line 24
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/e3/b;->d:[[Z

    aget-object v6, v6, v0

    invoke-static {v6}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 25
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/e3/b;->e:[I

    add-int/lit8 v6, v0, 0x1

    aget v3, v3, v6

    invoke-static {v3, v4, v0}, Lcom/e39/ak/e39ibus/app/v1;->p2(III)Z

    .line 26
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/e3/b;->e:[I

    aget v0, v8, v0

    invoke-virtual {v3, v0}, Ljava/io/PrintStream;->println(I)V

    move v0, v6

    goto :goto_8

    .line 27
    :cond_a
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/e3/b;->e:[I

    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 28
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->e0:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    goto/16 :goto_c

    .line 29
    :cond_b
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 30
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "next tag "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v3, -0x1

    .line 31
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v6, 0x6940745

    if-eq v4, v6, :cond_e

    const v6, 0x28e96ab4

    if-eq v4, v6, :cond_d

    const v6, 0x76352d3b

    if-eq v4, v6, :cond_c

    goto :goto_9

    :cond_c
    const-string v4, "sequenz"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/4 v3, 0x1

    goto :goto_9

    :cond_d
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/4 v3, 0x0

    goto :goto_9

    :cond_e
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/4 v3, 0x2

    :cond_f
    :goto_9
    if-eqz v3, :cond_13

    const/4 v4, 0x1

    if-eq v3, v4, :cond_10

    const/4 v3, 0x0

    goto :goto_b

    .line 32
    :cond_10
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v3

    if-lez v3, :cond_11

    const/4 v3, 0x0

    .line 33
    invoke-interface {v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "position"

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_12

    .line 34
    invoke-interface {v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_a

    :cond_11
    const/4 v3, 0x0

    :cond_12
    :goto_a
    add-int/lit8 v9, v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    goto :goto_b

    :cond_13
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v8, 0x1

    .line 35
    :goto_b
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-object v7, v0

    goto :goto_c

    :cond_14
    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 36
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, "Start document"

    invoke-virtual {v0, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 37
    :goto_c
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v4, 0x2

    const/4 v6, 0x1

    goto/16 :goto_2

    :cond_15
    return-void

    :array_0
    .array-data 4
        0x64
        0x17
    .end array-data
.end method

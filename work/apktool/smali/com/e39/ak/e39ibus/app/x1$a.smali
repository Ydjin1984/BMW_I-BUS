.class Lcom/e39/ak/e39ibus/app/x1$a;
.super Ljava/lang/Object;
.source "LocationHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/x1;->d(Landroid/location/Location;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/location/Location;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/x1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/x1;Landroid/location/Location;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 27

    move-object/from16 v1, p0

    .line 1
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    if-eqz v0, :cond_2b

    .line 2
    invoke-virtual {v0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v2

    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getSpeed()F

    move-result v0

    float-to-double v4, v0

    .line 3
    sget v0, Lcom/e39/ak/e39ibus/app/q2;->s:I

    .line 4
    invoke-static {v4, v5, v2, v3}, Lcom/e39/ak/e39ibus/app/q2;->b(DD)I

    move-result v0

    .line 5
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->i1:Z

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v6, :cond_2

    sget-boolean v6, Lcom/e39/ak/e39ibus/app/o1;->u5:Z

    if-nez v6, :cond_2

    .line 6
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getTime()J

    move-result-wide v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    cmp-long v6, v9, v11

    if-lez v6, :cond_0

    .line 7
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getTime()J

    move-result-wide v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    goto :goto_0

    .line 8
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getTime()J

    move-result-wide v11

    :goto_0
    sub-long/2addr v9, v11

    const-wide/32 v11, 0xea60

    cmp-long v6, v9, v11

    if-gez v6, :cond_2

    .line 9
    sget v6, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    if-eqz v6, :cond_1

    const/4 v9, 0x2

    if-eq v6, v9, :cond_1

    const/4 v9, 0x4

    if-ne v6, v9, :cond_2

    :cond_1
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-nez v6, :cond_2

    .line 10
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o1()[I

    move-result-object v6

    invoke-static {v6, v8}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 11
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->m1()[I

    move-result-object v6

    invoke-static {v6, v8}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 12
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/o1;->u5:Z

    .line 13
    :cond_2
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getLatitude()D

    move-result-wide v10

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getLongitude()D

    move-result-wide v12

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getBearing()F

    move-result v6

    float-to-double v14, v6

    .line 14
    invoke-static {}, Landroid/location/Geocoder;->isPresent()Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v9, v6, Lcom/e39/ak/e39ibus/app/x1;->f:Landroid/location/Geocoder;

    if-nez v9, :cond_3

    .line 15
    new-instance v9, Landroid/location/Geocoder;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-direct {v9, v7, v8}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    iput-object v9, v6, Lcom/e39/ak/e39ibus/app/x1;->f:Landroid/location/Geocoder;

    .line 16
    :cond_3
    sget-object v6, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    const-string v7, "km"

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    double-to-int v2, v2

    .line 17
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " m"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->T1:Ljava/lang/String;

    goto :goto_1

    :cond_4
    const-wide v6, 0x400a3f290abb44e5L    # 3.28084

    mul-double v2, v2, v6

    double-to-int v2, v2

    .line 18
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ft"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/e39/ak/e39ibus/app/o1;->T1:Ljava/lang/String;

    .line 19
    :goto_1
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    const-string v6, "km/h"

    invoke-static {v3, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-wide v6, 0x400ccccccccccccdL    # 3.6

    if-eqz v3, :cond_5

    .line 20
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v4

    double-to-int v3, v6

    goto :goto_2

    :cond_5
    const-wide v8, 0x3fe3e28240b78034L    # 0.6214

    .line 21
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v4

    mul-double v8, v8, v6

    double-to-int v3, v8

    .line 22
    :goto_2
    new-instance v6, Landroid/content/Intent;

    const-string v7, "com.e39.ak.e39ibus.app.NEW_OBC_DATA"

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v7, "com.e39.ak.e39ibus.app.NEW_POWER_DATA"

    if-lez v3, :cond_6

    .line 23
    invoke-virtual {v6, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_3

    :cond_6
    const/4 v0, 0x0

    .line 24
    invoke-virtual {v6, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 25
    :goto_3
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    invoke-virtual {v0, v6}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 26
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->V1:Ljava/lang/Double;

    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lcom/e39/ak/e39ibus/app/o1;->W1:J

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->U1:Ljava/lang/String;

    const-wide/16 v7, 0x0

    cmpl-double v0, v14, v7

    if-eqz v0, :cond_7

    .line 29
    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->X1:Ljava/lang/String;

    .line 30
    :cond_7
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    const-string v9, "address"

    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v9, "altitude"

    const-string v7, " | "

    const-string v8, "speed"

    move-wide/from16 v18, v14

    const-string v14, "bearing"

    const-string v15, ""

    if-eqz v0, :cond_10

    move-object/from16 v20, v14

    const v14, 0x7f120332

    .line 31
    :try_start_0
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/x1;->f:Landroid/location/Geocoder;

    if-eqz v0, :cond_d

    .line 32
    invoke-static {}, Lcom/e39/ak/e39ibus/app/x1;->a()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    .line 33
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/x1;->b(Z)Z

    .line 34
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/x1;->f:Landroid/location/Geocoder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v21, 0x1

    move-object/from16 v22, v9

    move-object v9, v0

    move-object/from16 v23, v20

    move/from16 v20, v2

    const v2, 0x7f120332

    move/from16 v14, v21

    :try_start_1
    invoke-virtual/range {v9 .. v14}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 35
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_a

    const/4 v9, 0x0

    .line 36
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Address;

    .line 37
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 38
    invoke-virtual {v0}, Landroid/location/Address;->getMaxAddressLineIndex()I

    move-result v10

    if-nez v10, :cond_8

    const/4 v10, 0x0

    .line 39
    invoke-virtual {v0, v10}, Landroid/location/Address;->getAddressLine(I)Ljava/lang/String;

    move-result-object v0

    const-string v6, ","

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 40
    :goto_4
    array-length v6, v0

    const/4 v11, 0x1

    sub-int/2addr v6, v11

    if-ge v10, v6, :cond_9

    .line 41
    aget-object v6, v0, v10

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_8
    const/4 v10, 0x0

    .line 42
    :goto_5
    invoke-virtual {v0}, Landroid/location/Address;->getMaxAddressLineIndex()I

    move-result v11

    if-ge v10, v11, :cond_9

    .line 43
    invoke-virtual {v0, v10}, Landroid/location/Address;->getAddressLine(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 44
    :cond_9
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->R1:Ljava/lang/String;

    .line 45
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->S1:Ljava/lang/String;

    .line 46
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_7

    :cond_a
    move-object v0, v15

    goto :goto_7

    .line 47
    :cond_b
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v6, 0x7f12058c

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_c
    move-object/from16 v22, v9

    move-object/from16 v23, v20

    move/from16 v20, v2

    const v2, 0x7f120332

    .line 48
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_d
    move-object/from16 v22, v9

    move-object/from16 v23, v20

    move/from16 v20, v2

    const v2, 0x7f120332

    const-string v0, "address not supported with your device"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_7

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v22, v9

    move-object/from16 v23, v20

    move/from16 v20, v2

    const v2, 0x7f120332

    .line 49
    :goto_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Geocoder "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "LocationHandler"

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v6, 0x7f12051c

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 51
    :goto_7
    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    const/4 v2, 0x1

    .line 52
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/x1;->b(Z)Z

    .line 53
    :cond_e
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    move-object/from16 v6, v22

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    move-object/from16 v9, v23

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_8

    :cond_f
    move-object/from16 v9, v23

    .line 54
    :goto_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_10
    move/from16 v20, v2

    move-object v6, v9

    move-object v9, v14

    move-object v0, v15

    .line 55
    :cond_11
    :goto_9
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 56
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->T1:Ljava/lang/String;

    sput-object v2, Lcom/e39/ak/e39ibus/app/o1;->R1:Ljava/lang/String;

    .line 57
    invoke-static {v0, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->T1:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 59
    :cond_12
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->T1:Ljava/lang/String;

    .line 60
    :goto_a
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_13

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 61
    :cond_13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 62
    :cond_14
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 63
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->U1:Ljava/lang/String;

    sput-object v2, Lcom/e39/ak/e39ibus/app/o1;->R1:Ljava/lang/String;

    .line 64
    invoke-static {v0, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->U1:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 66
    :cond_15
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->U1:Ljava/lang/String;

    .line 67
    :goto_b
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 69
    :cond_16
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->w:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 70
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-string v6, "de"

    invoke-static {v2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v6, "N"

    const-wide v7, 0x4072480000000000L    # 292.5

    const-wide v9, 0x406ef00000000000L    # 247.5

    const-wide v11, 0x4069500000000000L    # 202.5

    const-wide v13, 0x4063b00000000000L    # 157.5

    const-wide v16, 0x405c200000000000L    # 112.5

    const-wide v21, 0x4050e00000000000L    # 67.5

    const-wide v23, 0x4036800000000000L    # 22.5

    const-wide v25, 0x4075180000000000L    # 337.5

    if-eqz v2, :cond_1f

    cmpl-double v2, v18, v25

    if-lez v2, :cond_17

    cmpg-double v2, v18, v23

    if-gez v2, :cond_17

    goto :goto_c

    :cond_17
    move-object v6, v15

    :goto_c
    cmpl-double v2, v18, v23

    if-lez v2, :cond_18

    cmpg-double v2, v18, v21

    if-gez v2, :cond_18

    const-string v6, "NO"

    :cond_18
    cmpl-double v2, v18, v21

    if-lez v2, :cond_19

    cmpg-double v2, v18, v16

    if-gez v2, :cond_19

    const-string v6, "O"

    :cond_19
    cmpl-double v2, v18, v16

    if-lez v2, :cond_1a

    cmpg-double v2, v18, v13

    if-gez v2, :cond_1a

    const-string v6, "SO"

    :cond_1a
    cmpl-double v2, v18, v13

    if-lez v2, :cond_1b

    cmpg-double v2, v18, v11

    if-gez v2, :cond_1b

    const-string v6, "S"

    :cond_1b
    cmpl-double v2, v18, v11

    if-lez v2, :cond_1c

    cmpg-double v2, v18, v9

    if-gez v2, :cond_1c

    const-string v6, "SW"

    :cond_1c
    cmpl-double v2, v18, v9

    if-lez v2, :cond_1d

    cmpg-double v2, v18, v7

    if-gez v2, :cond_1d

    const-string v6, "W"

    :cond_1d
    cmpl-double v2, v18, v7

    if-lez v2, :cond_1e

    cmpg-double v2, v18, v25

    if-gez v2, :cond_1e

    const-string v6, "NW"

    :cond_1e
    const-wide/16 v7, 0x0

    cmpl-double v2, v18, v7

    if-nez v2, :cond_28

    cmpl-double v2, v4, v7

    if-nez v2, :cond_28

    goto :goto_e

    :cond_1f
    cmpl-double v2, v18, v25

    if-lez v2, :cond_20

    cmpg-double v2, v18, v23

    if-gez v2, :cond_20

    goto :goto_d

    :cond_20
    move-object v6, v15

    :goto_d
    cmpl-double v2, v18, v23

    if-lez v2, :cond_21

    cmpg-double v2, v18, v21

    if-gez v2, :cond_21

    const-string v6, "NE"

    :cond_21
    cmpl-double v2, v18, v21

    if-lez v2, :cond_22

    cmpg-double v2, v18, v16

    if-gez v2, :cond_22

    const-string v6, "E"

    :cond_22
    cmpl-double v2, v18, v16

    if-lez v2, :cond_23

    cmpg-double v2, v18, v13

    if-gez v2, :cond_23

    const-string v6, "SE"

    :cond_23
    cmpl-double v2, v18, v13

    if-lez v2, :cond_24

    cmpg-double v2, v18, v11

    if-gez v2, :cond_24

    const-string v6, "S"

    :cond_24
    cmpl-double v2, v18, v11

    if-lez v2, :cond_25

    cmpg-double v2, v18, v9

    if-gez v2, :cond_25

    const-string v6, "SW"

    :cond_25
    cmpl-double v2, v18, v9

    if-lez v2, :cond_26

    cmpg-double v2, v18, v7

    if-gez v2, :cond_26

    const-string v6, "W"

    :cond_26
    cmpl-double v2, v18, v7

    if-lez v2, :cond_27

    cmpg-double v2, v18, v25

    if-gez v2, :cond_27

    const-string v2, "NW"

    move-object v6, v2

    :cond_27
    const-wide/16 v7, 0x0

    cmpl-double v2, v18, v7

    if-nez v2, :cond_28

    cmpl-double v2, v4, v7

    if-nez v2, :cond_28

    :goto_e
    move-object v6, v15

    .line 71
    :cond_28
    sput-object v6, Lcom/e39/ak/e39ibus/app/o1;->R1:Ljava/lang/String;

    .line 72
    sput-object v6, Lcom/e39/ak/e39ibus/app/o1;->X1:Ljava/lang/String;

    .line 73
    invoke-static {v0, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_29
    move-object v0, v6

    .line 75
    :cond_2a
    :goto_f
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/x1;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v4}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    const-string v5, "GPSLongitude"

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/x1;->d:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/x1$a;->b:Landroid/location/Location;

    invoke-virtual {v4}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v4

    const-string v5, "GPSLatitude"

    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 77
    new-instance v2, Landroid/content/Intent;

    const-string v4, "com.e39.ak.e39ibus.app.NEW_LOCATION_DATA"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v5, "SPEED"

    .line 78
    invoke-virtual {v2, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v3, "ALTITUDE"

    move/from16 v5, v20

    .line 79
    invoke-virtual {v2, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 80
    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/x1$a;->c:Lcom/e39/ak/e39ibus/app/x1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/x1;->c:Landroid/content/Context;

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    invoke-virtual {v0, v2}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_2b
    return-void
.end method

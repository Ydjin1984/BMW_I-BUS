.class public Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;
.super Landroid/service/notification/NotificationListenerService;
.source "NotificationService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$b;
    }
.end annotation


# static fields
.field public static b:Z = false

.field public static c:Ljava/lang/String;

.field static d:I


# instance fields
.field e:Landroid/content/Context;

.field f:Landroid/graphics/Bitmap;

.field g:Ljava/lang/Float;

.field h:Ljava/lang/String;

.field i:Landroid/graphics/drawable/Icon;

.field j:[B

.field k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field l:J

.field m:Landroid/media/session/MediaSessionManager;

.field n:Landroid/media/session/MediaController;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e046e38230125L    # 3.683944118014706E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->c:Ljava/lang/String;

    const/4 v0, 0x0

    .line 2
    sput v0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->d:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->f:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    .line 3
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->g:Ljava/lang/Float;

    const-wide v1, 0x2d5e068e38230125L    # 3.684962850789487E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->h:Ljava/lang/String;

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->i:Landroid/graphics/drawable/Icon;

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 6
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->j:[B

    .line 7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->k:Ljava/util/ArrayList;

    const-wide/16 v0, 0x0

    .line 8
    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->l:J

    return-void
.end method

.method static a(Ljava/lang/String;)V
    .locals 4

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->d:I

    const/4 v1, 0x0

    .line 2
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x13

    if-ge v1, v2, :cond_2

    .line 3
    sget v2, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->d:I

    if-eq v2, v0, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v1, 0x14

    .line 4
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->b(Ljava/lang/String;)V

    if-nez v1, :cond_1

    .line 5
    :try_start_0
    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T:I

    add-int/lit16 v2, v2, 0x1f4

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 6
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 7
    :cond_1
    :try_start_1
    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 8
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private c(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    const-wide v0, 0x2d5e05fc38230125L    # 3.684689440890373E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e05fe38230125L    # 3.684693186231457E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e05fb38230125L    # 3.684687568219831E-90

    .line 3
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 4
    :goto_0
    array-length v6, v0

    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v8, 0x45a50000    # 5280.0f

    const/high16 v9, 0x447a0000    # 1000.0f

    if-ge v5, v6, :cond_6

    .line 5
    aget-object v6, v0, v5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    .line 6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v0, v5

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v10, 0x2d5e05fa38230125L    # 3.6846856955492893E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_0
    if-nez v5, :cond_5

    .line 7
    aget-object v6, v0, v5

    const-wide v10, 0x2d5e05f438230125L    # 3.684674459526038E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x2d5e05ec38230125L    # 3.684659478161703E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v10, 0x2d5e05ef38230125L    # 3.6846650961733286E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x2d5e05e938230125L    # 3.6846538601500774E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 8
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_5

    .line 9
    :try_start_0
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v6

    .line 10
    invoke-virtual {v6}, Ljava/lang/Exception;->printStackTrace()V

    .line 11
    :goto_1
    aget-object v6, v0, v5

    const-wide v10, 0x2d5e05eb38230125L    # 3.684657605491161E-90

    .line 12
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_1

    const-wide v10, 0x2d5e05e538230125L    # 3.68464636946791E-90

    .line 13
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    move v4, v3

    :cond_1
    const-wide v10, 0x2d5e05e738230125L    # 3.6846501148089936E-90

    .line 14
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    const-wide v10, 0x2d5e05e038230125L    # 3.6846370061152005E-90

    .line 15
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    mul-float v4, v3, v9

    :cond_2
    const-wide v9, 0x2d5e05dd38230125L    # 3.684631388103575E-90

    .line 16
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    const-wide v9, 0x2d5e05de38230125L    # 3.6846332607741167E-90

    .line 17
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    move v4, v3

    :cond_3
    const-wide v9, 0x2d5e05db38230125L    # 3.684627642762491E-90

    .line 18
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_4

    const-wide v9, 0x2d5e05d438230125L    # 3.684614534068698E-90

    .line 19
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    mul-float v4, v3, v8

    :cond_4
    const-wide v8, 0x2d5e05d138230125L    # 3.6846089160570723E-90

    .line 20
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    mul-float v7, v7, v3

    const-wide v8, 0x2d5e05d238230125L    # 3.6846107887276142E-90

    .line 21
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    move v4, v7

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_6
    const-wide v5, 0x2d5e05cf38230125L    # 3.6846051707159886E-90

    .line 22
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-wide v5, 0x2d5e05c938230125L    # 3.6845939346927373E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto/16 :goto_2

    .line 23
    :cond_7
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->S:I

    const/16 v5, 0x28

    if-ge v0, v5, :cond_b

    const-wide v5, 0x2d5e05be38230125L    # 3.6845733353167767E-90

    .line 24
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    cmpg-float v0, v3, v9

    if-lez v0, :cond_15

    :cond_8
    const-wide v5, 0x2d5e05bb38230125L    # 3.684567717305151E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    float-to-double v5, v3

    const-wide v7, 0x3fc999999999999aL    # 0.2

    cmpg-double v0, v5, v7

    if-lez v0, :cond_15

    :cond_9
    const-wide v5, 0x2d5e05b438230125L    # 3.684554608611358E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/high16 v0, 0x43960000    # 300.0f

    cmpg-float v0, v3, v0

    if-lez v0, :cond_15

    :cond_a
    const-wide v0, 0x2d5e05b138230125L    # 3.6845489905997323E-90

    .line 25
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_3

    :cond_b
    mul-int v0, v0, v0

    int-to-float v0, v0

    const/high16 v5, 0x45fa0000    # 8000.0f

    div-float/2addr v0, v5

    const-wide v5, 0x2d5e05b038230125L    # 3.6845471179291904E-90

    .line 26
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    mul-float v8, v8, v0

    cmpg-float v5, v3, v8

    if-lez v5, :cond_15

    :cond_c
    const-wide v5, 0x2d5e05ad38230125L    # 3.6845414999175648E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    cmpg-float v5, v3, v0

    if-lez v5, :cond_15

    :cond_d
    const-wide v5, 0x2d5e05ae38230125L    # 3.6845433725881067E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    mul-float v0, v0, v7

    cmpg-float v0, v3, v0

    if-lez v0, :cond_15

    :cond_e
    const-wide v0, 0x2d5e05ab38230125L    # 3.684537754576481E-90

    .line 27
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 28
    :cond_f
    :goto_2
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->S:I

    const/16 v5, 0x32

    if-ge v0, v5, :cond_12

    const-wide v5, 0x2d5e05ca38230125L    # 3.684595807363279E-90

    .line 29
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/high16 v0, 0x437a0000    # 250.0f

    cmpg-float v0, v3, v0

    if-lez v0, :cond_15

    :cond_10
    const-wide v5, 0x2d5e05c438230125L    # 3.684584571340028E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    float-to-double v0, v3

    const-wide/high16 v5, 0x3fd0000000000000L    # 0.25

    cmpg-double v3, v0, v5

    if-lez v3, :cond_15

    :cond_11
    const-wide v0, 0x2d5e05c138230125L    # 3.6845789533284023E-90

    .line 30
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_12
    mul-int v0, v0, v0

    int-to-float v0, v0

    const/high16 v5, 0x41500000    # 13.0f

    div-float/2addr v0, v5

    const-wide v5, 0x2d5e05c038230125L    # 3.6845770806578604E-90

    .line 31
    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    cmpg-float v5, v3, v0

    if-lez v5, :cond_15

    :cond_13
    const-wide v5, 0x2d5e05c238230125L    # 3.684580825998944E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    div-float/2addr v0, v9

    cmpg-float v0, v3, v0

    if-lez v0, :cond_15

    :cond_14
    const-wide v0, 0x2d5e05bf38230125L    # 3.6845752079873186E-90

    .line 32
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    :cond_15
    :goto_3
    const-wide v0, 0x2d5e05aa38230125L    # 3.684535881905939E-90

    .line 33
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0x2d5e05a238230125L    # 3.684520900541604E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e059b38230125L    # 3.684507791847811E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e059038230125L    # 3.6844871924718503E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->g:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v4, v0

    if-nez v0, :cond_16

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v5, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->l:J

    const-wide/16 v7, 0x7d0

    add-long/2addr v5, v7

    cmp-long v3, v0, v5

    if-lez v3, :cond_16

    const-wide v0, 0x2d5e058838230125L    # 3.6844722111075153E-90

    .line 35
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 36
    :cond_16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->l:J

    .line 37
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->g:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_18

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 38
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->g:Ljava/lang/Float;

    .line 39
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5e058b38230125L    # 3.684477829119141E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    float-to-int p1, v4

    .line 40
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->i(I)V

    const-wide v0, 0x2d5e058738230125L    # 3.6844703384369735E-90

    .line 41
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    :cond_17
    return-object p1

    .line 42
    :cond_18
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_19

    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v0, 0x2d5e058638230125L    # 3.6844684657664316E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 43
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->g:Ljava/lang/Float;

    float-to-int p1, v4

    .line 44
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->i(I)V

    const-wide v0, 0x2d5e058238230125L    # 3.684460975084264E-90

    .line 45
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 46
    :cond_19
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->g:Ljava/lang/Float;

    return-object v2
.end method

.method private synthetic f(Landroid/content/ComponentName;Ljava/util/List;)V
    .locals 0

    .line 1
    :try_start_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->m:Landroid/media/session/MediaSessionManager;

    invoke-virtual {p2, p1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->h(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->n:Landroid/media/session/MediaController;

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->n:Landroid/media/session/MediaController;

    new-instance p2, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$b;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$b;-><init>(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;)V

    invoke-virtual {p1, p2}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method


# virtual methods
.method public d(Landroid/service/notification/StatusBarNotification;)Ljava/lang/String;
    .locals 4

    .line 1
    :try_start_0
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    :cond_0
    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x3

    invoke-virtual {p0, p1, v1}, Landroid/service/notification/NotificationListenerService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p1

    .line 4
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    .line 5
    invoke-virtual {v0}, Landroid/widget/RemoteViews;->getLayoutId()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 6
    invoke-virtual {p0}, Landroid/service/notification/NotificationListenerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/RemoteViews;->reapply(Landroid/content/Context;Landroid/view/View;)V

    .line 7
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->e(Landroid/view/ViewGroup;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 8
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    const-wide v0, 0x2d5e047d38230125L    # 3.683972208072834E-90

    .line 9
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public e(Landroid/view/ViewGroup;)Ljava/lang/String;
    .locals 6

    const-wide v0, 0x2d5e047c38230125L    # 3.6839703354022923E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 3
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 4
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    .line 5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->e(Landroid/view/ViewGroup;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 6
    :cond_0
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 7
    invoke-virtual {v2}, Landroid/view/View;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e047f38230125L    # 3.683975953413918E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    .line 8
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e046c38230125L    # 3.6839403726736223E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-object v0
.end method

.method public synthetic g(Landroid/content/ComponentName;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->f(Landroid/content/ComponentName;Ljava/util/List;)V

    return-void
.end method

.method public h(Ljava/util/List;)Landroid/media/session/MediaController;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)",
            "Landroid/media/session/MediaController;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    if-eqz v2, :cond_0

    .line 3
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 5
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/session/MediaController;

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public i(I)V
    .locals 5

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 1
    fill-array-data v0, :array_0

    const/16 v1, 0x3e8

    if-ge p1, v1, :cond_1

    const/16 v1, 0x64

    const/16 v2, 0x10

    const/4 v3, 0x5

    const/4 v4, 0x4

    if-ge p1, v1, :cond_0

    const/4 v1, 0x1

    aput v1, v0, v4

    .line 2
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    aput p1, v0, v3

    goto :goto_0

    :cond_0
    const/16 v1, 0x9

    aput v1, v0, v4

    .line 3
    div-int/lit8 p1, p1, 0xa

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    aput p1, v0, v3

    .line 4
    :goto_0
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :cond_1
    return-void

    nop

    :array_0
    .array-data 4
        0x3b
        0x5
        0x80
        0x44
        0x0
        0x0
        0x0
    .end array-data
.end method

.method j()V
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->e:Landroid/content/Context;

    const-wide v1, 0x2d5e068938230125L    # 3.6849534874367777E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->m:Landroid/media/session/MediaSessionManager;

    .line 3
    new-instance v0, Landroid/content/ComponentName;

    const-wide v1, 0x2d5e057f38230125L    # 3.6844553570726384E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e056438230125L    # 3.6844047949680078E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->m:Landroid/media/session/MediaSessionManager;

    new-instance v2, Lcom/e39/ak/e39ibus/app/NotificationListener/a;

    invoke-direct {v2, p0, v0}, Lcom/e39/ak/e39ibus/app/NotificationListener/a;-><init>(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Landroid/content/ComponentName;)V

    invoke-virtual {v1, v2, v0}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;)V

    :cond_0
    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onCreate()V

    .line 2
    invoke-virtual {p0}, Landroid/service/notification/NotificationListenerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->e:Landroid/content/Context;

    .line 3
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->e:Landroid/content/Context;

    const v2, 0x7f120205

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5
    :try_start_0
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->j()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService$a;-><init>(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Landroid/service/notification/StatusBarNotification;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 0

    return-void
.end method

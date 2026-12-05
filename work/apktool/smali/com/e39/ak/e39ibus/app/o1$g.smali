.class Lcom/e39/ak/e39ibus/app/o1$g;
.super Ljava/lang/Object;
.source "IBUS.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/o1;->x(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/e39/ak/e39ibus/app/o1$g;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1
    fill-array-data v1, :array_0

    const-class v2, Z

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Z

    sput-object v1, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    const/16 v1, 0x64

    new-array v2, v1, [I

    .line 2
    sput-object v2, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    .line 3
    iget v2, v0, Lcom/e39/ak/e39ibus/app/o1$g;->b:I

    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/v1;->l2(ILandroid/content/SharedPreferences;)V

    .line 4
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5ea6b938230125L    # 3.7617479610180648E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/e39/ak/e39ibus/app/o1$g;->b:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5ea6a538230125L    # 3.7617105076072272E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lcom/e39/ak/e39ibus/app/o1$g;->b:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/e39/ak/e39ibus/app/o1;->Z2:I

    const-wide v2, 0x2d5ea6a338230125L    # 3.7617067622661435E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/o1;->Z2:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 6
    :goto_0
    sget v4, Lcom/e39/ak/e39ibus/app/o1;->Z2:I

    if-ge v3, v4, :cond_0

    .line 7
    iget v4, v0, Lcom/e39/ak/e39ibus/app/o1$g;->b:I

    sget-object v5, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-static {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/v1;->k2(IILandroid/content/SharedPreferences;)V

    .line 8
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/v1;->q2(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    .line 9
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    const/4 v4, 0x0

    .line 10
    :goto_1
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-eqz v5, :cond_5

    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    move-wide v11, v9

    const/4 v13, 0x1

    .line 13
    :goto_2
    sget-object v14, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    aget v14, v14, v4

    mul-int/lit8 v14, v14, 0x64

    int-to-long v14, v14

    cmp-long v16, v11, v14

    if-ltz v16, :cond_2

    .line 14
    sget v5, Lcom/e39/ak/e39ibus/app/o1;->Z2:I

    if-ne v4, v5, :cond_1

    .line 15
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->C2:[I

    invoke-static {v1, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_3

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    cmp-long v14, v11, v9

    if-nez v14, :cond_3

    if-eqz v13, :cond_3

    .line 16
    sget-object v11, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v11, v11, v4

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/o1;->y([Z)V

    const/4 v13, 0x0

    .line 17
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v5

    const-wide/16 v14, 0x7d0

    cmp-long v16, v11, v14

    if-nez v16, :cond_4

    .line 18
    sget-object v5, Lcom/e39/ak/e39ibus/app/v1;->F0:[[Z

    aget-object v5, v5, v4

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->y([Z)V

    .line 19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 20
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v7

    goto :goto_2

    .line 21
    :cond_5
    :goto_3
    invoke-static {}, Lcom/e39/ak/e39ibus/app/v1;->f2()V

    .line 22
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    return-void

    :array_0
    .array-data 4
        0x64
        0x17
    .end array-data
.end method

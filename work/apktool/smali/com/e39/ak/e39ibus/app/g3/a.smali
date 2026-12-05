.class public Lcom/e39/ak/e39ibus/app/g3/a;
.super Ljava/lang/Object;
.source "VolumeLevelManager.java"


# instance fields
.field private final a:Lcom/e39/ak/e39ibus/app/f3/b;

.field private final b:Landroid/content/Context;

.field public c:I

.field public d:I

.field private e:I


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    .line 3
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/g3/a;->a:Lcom/e39/ak/e39ibus/app/f3/b;

    .line 4
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/g3/a;->b:Landroid/content/Context;

    .line 5
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v1, "av_volume="

    invoke-static {p2, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/e39/ak/e39ibus/app/g3/a;->c:I

    :try_start_0
    const-string p2, "cfg_maxvolume"

    .line 6
    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/f3/b;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/g3/a;->e:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/16 p1, 0x1e

    .line 7
    iput p1, p0, Lcom/e39/ak/e39ibus/app/g3/a;->e:I

    :goto_0
    return-void
.end method

.method private a(I)I
    .locals 2

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->e:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    const/high16 v0, 0x40400000    # 3.0f

    mul-float p1, p1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    goto :goto_1

    :cond_0
    const/high16 v1, 0x42480000    # 50.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_1

    const/high16 v0, 0x41200000    # 10.0f

    goto :goto_0

    :cond_1
    const/high16 v1, 0x40800000    # 4.0f

    mul-float p1, p1, v1

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr p1, v1

    :goto_0
    add-float/2addr p1, v0

    :goto_1
    float-to-int p1, p1

    return p1
.end method


# virtual methods
.method public b()I
    .locals 3

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/g3/a;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "av_volume="

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 2
    iget v2, p0, Lcom/e39/ak/e39ibus/app/g3/a;->c:I

    if-eq v2, v1, :cond_0

    .line 3
    iput v1, p0, Lcom/e39/ak/e39ibus/app/g3/a;->c:I

    .line 4
    iput v1, p0, Lcom/e39/ak/e39ibus/app/g3/a;->d:I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return v1

    :catch_0
    return v0
.end method

.method public c()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v0

    iput v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    .line 3
    :cond_0
    iget v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    return v0
.end method

.method public d()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->c:I

    return v0
.end method

.method public e()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/g3/a$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/g3/a$a;-><init>(Lcom/e39/ak/e39ibus/app/g3/a;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public f(I)V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->a:Lcom/e39/ak/e39ibus/app/f3/b;

    const-string v1, "av_mute="

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/f3/b;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "false"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iput p1, p0, Lcom/e39/ak/e39ibus/app/g3/a;->d:I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/g3/a;->a:Lcom/e39/ak/e39ibus/app/f3/b;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "av_volume="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/g3/a;->a(I)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/f3/b;->h(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

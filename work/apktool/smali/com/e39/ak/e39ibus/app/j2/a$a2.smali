.class Lcom/e39/ak/e39ibus/app/j2/a$a2;
.super Ljava/util/TimerTask;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->U2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/c/a/a;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j2/c/a/a;-><init>()V

    .line 3
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->a()I

    move-result v0

    int-to-float v0, v0

    const-wide v1, 0x2d5e1b5d38230125L    # 3.694938566766065E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e1b5c38230125L    # 3.6949366940955233E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-lez v3, :cond_1

    const/high16 v3, 0x43160000    # 150.0f

    cmpg-float v3, v0, v3

    if-gez v3, :cond_1

    .line 6
    sget-object v2, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v3, 0x2d5e1b5f38230125L    # 3.694942312107149E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, 0x3fe66666    # 1.8f

    mul-float v0, v0, v2

    const/high16 v2, 0x42000000    # 32.0f

    add-float/2addr v0, v2

    .line 7
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e1b5838230125L    # 3.694929203413356E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 8
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/j2/a;->U4:Lcom/e39/ak/e39ibus/app/j2/c/a/b;

    if-nez v3, :cond_2

    .line 9
    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/c/a/b;

    invoke-direct {v3}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;-><init>()V

    iput-object v3, v0, Lcom/e39/ak/e39ibus/app/j2/a;->U4:Lcom/e39/ak/e39ibus/app/j2/c/a/b;

    .line 10
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->U4:Lcom/e39/ak/e39ibus/app/j2/c/a/b;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/j2/c/a/b;->d()I

    move-result v0

    if-lez v0, :cond_3

    .line 11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e1b5a38230125L    # 3.6949329487544396E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 12
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e1b5738230125L    # 3.694927330742814E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e1b5138230125L    # 3.6949160947195627E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 13
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->x3:Landroid/widget/TextClock;

    if-eqz v2, :cond_5

    .line 14
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 15
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v4, 0x7f1201d9

    invoke-virtual {v2, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5e1b5238230125L    # 3.6949179673901046E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int v2, v2, v3

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    div-int/2addr v2, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-double v1, v2

    const-wide/high16 v3, 0x4004000000000000L    # 2.5

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    double-to-int v1, v1

    .line 16
    :try_start_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 17
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;

    invoke-direct {v3, p0, v1, v0}, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$a2;ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 18
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/a;->i2(Lcom/e39/ak/e39ibus/app/j2/a;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 19
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_0
    return-void
.end method

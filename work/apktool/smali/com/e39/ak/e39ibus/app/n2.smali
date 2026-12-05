.class public Lcom/e39/ak/e39ibus/app/n2;
.super Landroid/content/BroadcastReceiver;
.source "PDCReceiver.java"


# static fields
.field static final a:Ljava/lang/String;

.field static final b:Ljava/lang/String;

.field static c:Z


# instance fields
.field d:Lcom/e39/ak/e39ibus/app/o2;

.field e:Landroid/view/WindowManager;

.field f:Z

.field g:Ljava/lang/String;

.field h:Ljava/lang/String;

.field i:Ljava/lang/String;

.field j:J

.field k:Landroid/content/SharedPreferences;

.field l:Landroid/view/WindowManager$LayoutParams;

.field m:Z

.field n:Landroid/os/CountDownTimer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e3e1d38230125L    # 3.711597843906602E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/n2;->a:Ljava/lang/String;

    const-wide v0, 0x2d5e3ef938230125L    # 3.712009831425815E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/n2;->b:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/n2;->c:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 8

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n2;->f:Z

    const-wide v1, 0x2d5e388338230125L    # 3.7089124343495505E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->g:Ljava/lang/String;

    const-wide v1, 0x2d5e3f7638230125L    # 3.7122439152435495E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->h:Ljava/lang/String;

    const-wide v1, 0x2d5e3f6538230125L    # 3.7122120798443375E-90

    .line 5
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->i:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 6
    iput-wide v1, p0, Lcom/e39/ak/e39ibus/app/n2;->j:J

    const/4 v1, 0x0

    .line 7
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n2;->m:Z

    .line 9
    new-instance v0, Lcom/e39/ak/e39ibus/app/n2$a;

    const-wide/16 v4, 0x7d0

    const-wide/16 v6, 0x3e8

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/e39/ak/e39ibus/app/n2$a;-><init>(Lcom/e39/ak/e39ibus/app/n2;JJ)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->n:Landroid/os/CountDownTimer;

    return-void
.end method

.method public static b(Landroid/content/Context;)[I
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/4 v0, 0x3

    sparse-switch p0, :sswitch_data_0

    new-array p0, v0, [I

    .line 2
    fill-array-data p0, :array_0

    return-object p0

    :sswitch_0
    new-array p0, v0, [I

    .line 3
    fill-array-data p0, :array_1

    return-object p0

    :sswitch_1
    new-array p0, v0, [I

    .line 4
    fill-array-data p0, :array_2

    return-object p0

    :sswitch_2
    new-array p0, v0, [I

    .line 5
    fill-array-data p0, :array_3

    return-object p0

    :sswitch_3
    new-array p0, v0, [I

    .line 6
    fill-array-data p0, :array_4

    return-object p0

    :sswitch_4
    new-array p0, v0, [I

    .line 7
    fill-array-data p0, :array_5

    return-object p0

    :sswitch_5
    new-array p0, v0, [I

    .line 8
    fill-array-data p0, :array_6

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x78 -> :sswitch_5
        0xa0 -> :sswitch_4
        0xd5 -> :sswitch_3
        0xf0 -> :sswitch_3
        0x104 -> :sswitch_2
        0x118 -> :sswitch_2
        0x12c -> :sswitch_2
        0x140 -> :sswitch_2
        0x154 -> :sswitch_1
        0x168 -> :sswitch_1
        0x190 -> :sswitch_1
        0x1a4 -> :sswitch_1
        0x1e0 -> :sswitch_1
        0x230 -> :sswitch_0
        0x280 -> :sswitch_0
    .end sparse-switch

    :array_0
    .array-data 4
        0x190
        0x64
        0x3e8
    .end array-data

    :array_1
    .array-data 4
        0x320
        0x190
        0x640
    .end array-data

    :array_2
    .array-data 4
        0x258
        0x12c
        0x578
    .end array-data

    :array_3
    .array-data 4
        0x1f4
        0xc8
        0x4b0
    .end array-data

    :array_4
    .array-data 4
        0x190
        0x64
        0x3e8
    .end array-data

    :array_5
    .array-data 4
        0x12c
        0x50
        0x384
    .end array-data

    :array_6
    .array-data 4
        0xc8
        0x32
        0x320
    .end array-data
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-wide v0, 0x2d5e3e3138230125L    # 3.7116352973174395E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e3e2d38230125L    # 3.711627806635272E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 5
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/o1;->y1:Z

    return-void
.end method

.method c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 2
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/o2;->c()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/o2;->f:Landroid/view/View;

    .line 4
    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/n2;->f:Z

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/n2;->c:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public d([ILandroid/content/Context;)V
    .locals 10

    const-wide v0, 0x2d5e3e5438230125L    # 3.711700840786405E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 3
    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    .line 4
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    const/16 v0, 0x7f6

    const/16 v4, 0x7f6

    goto :goto_0

    :cond_1
    const/16 v0, 0x7d7

    const/16 v4, 0x7d7

    .line 5
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 6
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 7
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 8
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/n2;->b(Landroid/content/Context;)[I

    move-result-object v0

    const-wide v1, 0x2d5e3e4d38230125L    # 3.711687732092612E-90

    .line 9
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    .line 10
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    if-nez v1, :cond_2

    .line 11
    new-instance v1, Lcom/e39/ak/e39ibus/app/o2;

    invoke-direct {v1, p2}, Lcom/e39/ak/e39ibus/app/o2;-><init>(Landroid/view/LayoutInflater;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    .line 12
    :cond_2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/o2;->c()Landroid/view/View;

    move-result-object p2

    .line 13
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n2;->i:Ljava/lang/String;

    const/4 v7, 0x0

    aget v3, v0, v7

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 14
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    const/4 v8, 0x1

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/n2;->f:Z

    if-nez v1, :cond_4

    .line 15
    :cond_3
    new-instance v9, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x228

    const/4 v6, -0x3

    move-object v1, v9

    move v2, v3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v9, p0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x11

    .line 16
    iput v1, v9, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 17
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n2;->g:Ljava/lang/String;

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v9, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 18
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/n2;->h:Ljava/lang/String;

    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 19
    new-instance v1, Lcom/e39/ak/e39ibus/app/n2$b;

    invoke-direct {v1, p0, v0}, Lcom/e39/ak/e39ibus/app/n2$b;-><init>(Lcom/e39/ak/e39ibus/app/n2;[I)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 20
    iput-boolean v8, p0, Lcom/e39/ak/e39ibus/app/n2;->f:Z

    .line 21
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    invoke-virtual {v0, p2}, Lcom/e39/ak/e39ibus/app/o2;->b(Landroid/view/View;)V

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/o2;->e([I)Z

    move-result p1

    .line 23
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    if-eqz v0, :cond_6

    if-eqz p1, :cond_6

    .line 24
    :try_start_0
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/n2;->c:Z

    if-nez p1, :cond_5

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p2, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide v0, 0x2d5e3e3d38230125L    # 3.711657769363942E-90

    .line 26
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e3e3538230125L    # 3.711642787999607E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    sput-boolean v8, Lcom/e39/ak/e39ibus/app/n2;->c:Z

    goto :goto_1

    .line 28
    :cond_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p2, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    :goto_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2;->n:Landroid/os/CountDownTimer;

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 30
    :catch_0
    :try_start_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 31
    :catch_1
    :goto_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2;->n:Landroid/os/CountDownTimer;

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    :cond_6
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    if-eqz p2, :cond_2

    .line 1
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e3f5538230125L    # 3.7121821171156675E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide v0, 0x2d5e3f3138230125L    # 3.71211470097616E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/ActivityA;->s:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/ActivityE;->b:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->b:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide v0, 0x2d5e3f2c38230125L    # 3.7121053376234506E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/e39/ak/e39ibus/app/n2;->d([ILandroid/content/Context;)V

    goto :goto_1

    .line 4
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/n2;->c()V

    goto :goto_1

    :catch_0
    move-exception p1

    goto/16 :goto_3

    :cond_2
    :goto_1
    if-eqz p2, :cond_3

    .line 5
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e3f2b38230125L    # 3.7121034649529087E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/n2;->c()V

    :cond_3
    const v0, 0x7f120220

    const/4 v1, 0x0

    if-eqz p2, :cond_6

    .line 7
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e3f0538230125L    # 3.7120323034723174E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 8
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 9
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-wide v3, 0x2d5e3fe338230125L    # 3.712448036332614E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_4

    const/4 v3, 0x1

    .line 10
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/p1;->I:Z

    const/high16 v3, 0x10000000

    .line 11
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 12
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-wide v2, 0x2d5e3fcb38230125L    # 3.712403092239609E-90

    .line 13
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e3fc738230125L    # 3.7123956015574415E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcom/e39/ak/e39ibus/app/p1;->I:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_4
    const-wide v2, 0x2d5e3fad38230125L    # 3.7123469121233527E-90

    .line 14
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e3fa938230125L    # 3.712339421441185E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 15
    :cond_5
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->s:Z

    if-eqz v2, :cond_6

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/ActivityA;->s:Z

    if-nez v2, :cond_6

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/ActivityE;->b:Z

    if-nez v2, :cond_6

    sget-boolean v2, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->b:Z

    if-nez v2, :cond_6

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const v3, 0x7f120229

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 16
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/n2;->a(Landroid/content/Context;)V

    :cond_6
    :goto_2
    if-eqz p2, :cond_7

    .line 17
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0x2d5e3f8238230125L    # 3.712266387290052E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 18
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 19
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/p1;->I:Z

    if-eqz p2, :cond_7

    .line 20
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/n2;->a(Landroid/content/Context;)V

    .line 21
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/p1;->I:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 22
    :goto_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_7
    :goto_4
    return-void
.end method

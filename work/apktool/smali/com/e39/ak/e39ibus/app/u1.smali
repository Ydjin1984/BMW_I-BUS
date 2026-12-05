.class public Lcom/e39/ak/e39ibus/app/u1;
.super Landroid/os/Handler;
.source "KeyHandler.java"


# static fields
.field private static final a:Ljava/lang/String;

.field private static final b:Ljava/lang/String;

.field private static final c:Ljava/lang/String;

.field private static final d:Ljava/lang/String;

.field public static e:Z

.field public static f:Z


# instance fields
.field g:Lcom/e39/ak/e39ibus/app/y1;

.field h:Lcom/e39/ak/e39ibus/app/e1;

.field i:Lcom/e39/ak/e39ibus/app/x0;

.field j:Landroid/content/Context;

.field k:Z

.field l:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5edd5738230125L    # 3.7879316405345873E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/u1;->a:Ljava/lang/String;

    const-wide v0, 0x2d5edd4f38230125L    # 3.7879166591702523E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/u1;->b:Ljava/lang/String;

    const-wide v0, 0x2d5edd4b38230125L    # 3.7879091684880848E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/u1;->c:Ljava/lang/String;

    const-wide v0, 0x2d5edd4638230125L    # 3.7878998051353754E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/u1;->d:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/u1;->e:Z

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/u1;->f:Z

    return-void
.end method

.method public constructor <init>(Lcom/e39/ak/e39ibus/app/x0;Lcom/e39/ak/e39ibus/app/f3/b;Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/u1;->k:Z

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/u1;->l:I

    .line 4
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    .line 5
    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/u1;->j:Landroid/content/Context;

    const-wide v0, 0x2d5ede9938230125L    # 3.7885346404490716E-90

    .line 6
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lcom/e39/ak/e39ibus/app/f3/b;->c(Landroid/os/Handler;Ljava/lang/String;)V

    const-wide v0, 0x2d5ede9138230125L    # 3.7885196590847366E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lcom/e39/ak/e39ibus/app/f3/b;->c(Landroid/os/Handler;Ljava/lang/String;)V

    .line 8
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    invoke-direct {p1, p3}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->h:Lcom/e39/ak/e39ibus/app/e1;

    .line 9
    new-instance p1, Lcom/e39/ak/e39ibus/app/y1;

    invoke-direct {p1, p3}, Lcom/e39/ak/e39ibus/app/y1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->g:Lcom/e39/ak/e39ibus/app/y1;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 9

    .line 1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    const-wide v0, 0x2d5ede8f38230125L    # 3.788515913743653E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-wide v0, 0x2d5ede8738230125L    # 3.788500932379318E-90

    .line 4
    :try_start_0
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ede8338230125L    # 3.7884934416971503E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-wide v0, 0x2d5edd7e38230125L    # 3.7880046746857205E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-wide v1, 0x2d5edd7438230125L    # 3.7879859479803017E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5edd6938230125L    # 3.787965348604341E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5edd6038230125L    # 3.787948494569464E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5edd5f38230125L    # 3.7879466218989223E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5edd5938230125L    # 3.787935385875671E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->j:Landroid/content/Context;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    .line 8
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v1, :cond_1

    sget-boolean v8, Lcom/e39/ak/e39ibus/app/u1;->f:Z

    if-eqz v8, :cond_0

    goto :goto_0

    .line 9
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u1;->j:Landroid/content/Context;

    const v8, 0x7f12016f

    invoke-virtual {v1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 10
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    .line 11
    :pswitch_0
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    goto/16 :goto_2

    .line 12
    :pswitch_1
    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    goto/16 :goto_2

    .line 13
    :pswitch_2
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    goto/16 :goto_2

    .line 14
    :pswitch_3
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    goto/16 :goto_2

    .line 15
    :pswitch_4
    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    goto/16 :goto_2

    .line 16
    :pswitch_5
    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    goto/16 :goto_2

    :cond_1
    :goto_0
    const/16 p1, 0x101

    if-eq v0, p1, :cond_2

    packed-switch v0, :pswitch_data_1

    packed-switch v0, :pswitch_data_2

    goto :goto_2

    .line 17
    :pswitch_6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->e()V

    goto :goto_2

    .line 18
    :pswitch_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->f()V

    goto :goto_2

    .line 19
    :pswitch_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->h()V

    goto :goto_2

    .line 20
    :pswitch_9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->j()V

    goto :goto_2

    .line 21
    :pswitch_a
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    goto :goto_2

    .line 22
    :pswitch_b
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1, v2}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    goto :goto_2

    .line 23
    :pswitch_c
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1, v3}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    goto :goto_2

    .line 24
    :pswitch_d
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1, v4}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    goto :goto_2

    .line 25
    :pswitch_e
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1, v5}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    goto :goto_2

    .line 26
    :pswitch_f
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1, v6}, Lcom/e39/ak/e39ibus/app/x0;->a(I)Ljava/lang/String;

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    .line 27
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/u1;->f:Z

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->i()V

    goto :goto_2

    .line 29
    :cond_3
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/u1;->f:Z

    .line 30
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/u1;->i:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/x0;->m()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 31
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x11b
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x11b
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x12b
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch
.end method
